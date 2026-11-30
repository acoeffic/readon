import { serve } from "https://deno.land/std@0.224.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.44.4";

const SUPABASE_URL = Deno.env.get("SUPABASE_URL");
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY");
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
const OPENAI_API_KEY = Deno.env.get("OPENAI_API_KEY");

if (!SUPABASE_URL || !SUPABASE_ANON_KEY || !SUPABASE_SERVICE_ROLE_KEY) {
  throw new Error(
    "Missing SUPABASE_URL, SUPABASE_ANON_KEY or SUPABASE_SERVICE_ROLE_KEY"
  );
}

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
};

const MIN_ANNOTATIONS = 3;

function jsonResponse(body: Record<string, unknown>, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

function buildSystemPrompt(
  title: string,
  author: string | null,
  genre: string | null,
  counts: { passages: number; notes: number }
): string {
  const authorPart = author ? ` de ${author}` : "";
  const genrePart = genre ? ` (genre : ${genre})` : "";
  return `Tu es un lecteur exigeant et un excellent rédacteur de fiches de lecture. L'utilisateur a lu "${title}"${authorPart}${genrePart}. Tu reçois ce qu'il a capturé pendant sa lecture, en deux familles :

- PASSAGES : extraits du livre lui-même (photo, surlignage Kindle). C'est le texte de l'auteur. Une « note perso » peut y être rattachée : c'est la réaction du lecteur.
- NOTES PERSONNELLES : pensées du lecteur (écrites ou dictées). Ce n'est PAS du texte de l'auteur.
(${counts.passages} passage(s), ${counts.notes} note(s) personnelle(s))

Produis une fiche de lecture qui aide vraiment à se souvenir du livre et de ce que le lecteur en a pensé. Réponds avec un objet JSON contenant exactement ces clés :

1. "summary" : 2-3 phrases qui disent de quoi parle ce que le lecteur a retenu et dans quel esprit il lit (pas un résumé du livre entier, uniquement ce que ses captures permettent d'affirmer).

2. "themes" : 3-5 thèmes. Chaque thème : "title" (2-4 mots), "description" (1-2 phrases qui s'appuient sur des éléments précis des captures, pas de généralités).

3. "quotes" : 3-5 citations marquantes, choisies UNIQUEMENT parmi les PASSAGES, recopiées mot pour mot (jamais reformulées, jamais tirées d'une note personnelle). Chaque citation : "text", "page" (nombre ou null), "comment" (1 phrase : pourquoi ce passage compte, en t'appuyant sur la note du lecteur si elle existe). S'il y a moins de 3 passages exploitables, renvoie moins de citations plutôt que d'en inventer.

4. "takeaways" : 3-5 idées à retenir, formulées comme des phrases complètes et autonomes (ce que le lecteur emporte du livre).

5. "reader_questions" : 0-3 questions ou désaccords que les notes du lecteur laissent ouverts. Tableau vide si rien n'en ressort.

6. "progression" : 2 paragraphes maximum sur l'évolution de l'attention et de la pensée du lecteur, du début à la fin de ses captures (utilise l'ordre chronologique et les pages).

7. "synthesis" : 2 paragraphes maximum, à la première personne du lecteur ("j'ai…", "ce livre m'a…") ou neutre si c'est plus naturel, strictement fondés sur ses captures.

Règles : n'invente aucun fait sur le livre qui ne figure pas dans les captures ; pas de remplissage ni de formules creuses ("ce livre est une réflexion profonde sur…") ; style simple et précis. Réponds dans la langue dominante des captures du lecteur. Réponds UNIQUEMENT avec le JSON valide.`;
}

serve(async (req) => {
  // CORS preflight
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  if (req.method !== "POST") {
    return jsonResponse({ error: "Method not allowed" }, 405);
  }

  if (!OPENAI_API_KEY) {
    return jsonResponse({ error: "OPENAI_API_KEY non configurée" }, 500);
  }

  // --- Auth ---
  const authHeader = req.headers.get("authorization");
  if (!authHeader) {
    return jsonResponse({ error: "Non autorisé" }, 401);
  }

  const supabaseUser = createClient(SUPABASE_URL!, SUPABASE_ANON_KEY!, {
    global: { headers: { Authorization: authHeader } },
  });

  const {
    data: { user },
    error: authError,
  } = await supabaseUser.auth.getUser();
  if (authError || !user) {
    return jsonResponse({ error: "Non autorisé" }, 401);
  }

  // Service-role client for data queries
  const supabase = createClient(SUPABASE_URL!, SUPABASE_SERVICE_ROLE_KEY!, {
    global: { fetch },
  });

  try {
    const body = await req.json();
    const { book_id, force } = body;

    if (!book_id) {
      return jsonResponse({ error: "book_id requis" }, 400);
    }

    const bookIdInt = parseInt(book_id, 10);
    if (isNaN(bookIdInt)) {
      return jsonResponse({ error: "book_id invalide" }, 400);
    }

    // --- Premium check (100% premium feature) ---
    const { data: profile } = await supabase
      .from("profiles")
      .select("is_premium")
      .eq("id", user.id)
      .single();

    const isPremium = profile?.is_premium === true;

    if (!isPremium) {
      return jsonResponse({ error: "premium_required", message: "Cette fonctionnalité est réservée aux utilisateurs Premium." }, 403);
    }

    // --- Check cached reading sheet ---
    const { data: userBook } = await supabase
      .from("user_books")
      .select("reading_sheet, reading_sheet_generated_at")
      .eq("user_id", user.id)
      .eq("book_id", bookIdInt)
      .maybeSingle();

    if (!userBook) {
      return jsonResponse({ error: "Livre non trouvé dans votre bibliothèque" }, 404);
    }

    if (userBook.reading_sheet && !force) {
      return jsonResponse({ reading_sheet: userBook.reading_sheet });
    }

    // --- Fetch book info ---
    const { data: book } = await supabase
      .from("books")
      .select("title, author, genre")
      .eq("id", bookIdInt)
      .single();

    if (!book) {
      return jsonResponse({ error: "Livre non trouvé" }, 404);
    }

    // --- Fetch all annotations ---
    const { data: annotations, error: annotationsError } = await supabase
      .from("annotations")
      .select("content, page_number, ai_summary, created_at, type, note")
      .eq("user_id", user.id)
      .eq("book_id", book_id)
      .order("page_number", { ascending: true, nullsFirst: false })
      .order("created_at", { ascending: true });

    if (annotationsError) {
      console.error("Annotations fetch error:", annotationsError);
      return jsonResponse({ error: "Erreur lors de la récupération des annotations" }, 500);
    }

    if (!annotations || annotations.length < MIN_ANNOTATIONS) {
      return jsonResponse({
        error: "not_enough_annotations",
        message: `Il faut au moins ${MIN_ANNOTATIONS} annotations pour générer une fiche de lecture.`,
        min_required: MIN_ANNOTATIONS,
        current_count: annotations?.length ?? 0,
      }, 400);
    }

    // --- Build user message: passages (book text) vs personal notes ---
    type Annotation = {
      content: string | null;
      page_number: number | null;
      ai_summary: string | null;
      created_at: string | null;
      type: string | null;
      note: string | null;
    };

    const MAX_ITEM_CHARS = 700;
    const MAX_TOTAL_CHARS = 24000;
    const clip = (t: string) =>
      t.length > MAX_ITEM_CHARS ? t.slice(0, MAX_ITEM_CHARS) + "…" : t;
    const dateOf = (a: Annotation) =>
      a.created_at ? a.created_at.slice(0, 10) : "";

    const all = (annotations as Annotation[]).filter(
      (a) => (a.content ?? "").trim().length > 0
    );
    // Passages = texte du livre (photo OCR, Kindle) ; le reste = pensées du lecteur.
    const passages = all.filter((a) => a.type === "photo" || a.type === "kindle");
    const notes = all.filter((a) => !(a.type === "photo" || a.type === "kindle"));

    if (all.length < MIN_ANNOTATIONS) {
      return jsonResponse({
        error: "not_enough_annotations",
        message: `Il faut au moins ${MIN_ANNOTATIONS} annotations pour générer une fiche de lecture.`,
        min_required: MIN_ANNOTATIONS,
        current_count: all.length,
      }, 400);
    }

    const fmtPassage = (a: Annotation, i: number) => {
      const meta = [a.page_number ? `page ${a.page_number}` : "", dateOf(a)]
        .filter(Boolean)
        .join(", ");
      const reaction = a.note?.trim() ? `\nNote perso : ${clip(a.note.trim())}` : "";
      return `[Passage ${i + 1}${meta ? ` — ${meta}` : ""}]\n${clip(a.content!.trim())}${reaction}`;
    };
    const fmtNote = (a: Annotation, i: number) => {
      const meta = [a.page_number ? `page ${a.page_number}` : "", dateOf(a)]
        .filter(Boolean)
        .join(", ");
      const kind = a.type === "voice" ? "dictée" : "écrite";
      return `[Note ${i + 1} (${kind})${meta ? ` — ${meta}` : ""}]\n${clip(a.content!.trim())}`;
    };

    let passagesBlock = passages.map(fmtPassage).join("\n\n");
    let notesBlock = notes.map(fmtNote).join("\n\n");
    // Garde-fou de taille : on répartit le budget entre les deux familles.
    const half = Math.floor(MAX_TOTAL_CHARS / 2);
    if (passagesBlock.length + notesBlock.length > MAX_TOTAL_CHARS) {
      const pBudget = notesBlock.length < half ? MAX_TOTAL_CHARS - notesBlock.length : half;
      const nBudget = passagesBlock.length < half ? MAX_TOTAL_CHARS - passagesBlock.length : half;
      passagesBlock = passagesBlock.slice(0, pBudget);
      notesBlock = notesBlock.slice(0, nBudget);
    }

    const userMessage =
      `=== PASSAGES DU LIVRE ===\n${passagesBlock || "(aucun)"}\n\n=== NOTES PERSONNELLES DU LECTEUR ===\n${notesBlock || "(aucune)"}`;

    // --- Call OpenAI API ---
    const systemPrompt = buildSystemPrompt(book.title, book.author, book.genre, {
      passages: passages.length,
      notes: notes.length,
    });

    const openaiResponse = await fetch(
      "https://api.openai.com/v1/chat/completions",
      {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          Authorization: `Bearer ${OPENAI_API_KEY}`,
        },
        body: JSON.stringify({
          model: "gpt-4o-mini",
          max_tokens: 3000,
          temperature: 0.3,
          response_format: { type: "json_object" },
          messages: [
            { role: "system", content: systemPrompt },
            { role: "user", content: userMessage },
          ],
        }),
      }
    );

    if (!openaiResponse.ok) {
      const error = await openaiResponse.text();
      console.error("OpenAI error:", error);
      return jsonResponse({ error: "Erreur du service IA" }, 502);
    }

    const openaiData = await openaiResponse.json();
    const rawContent = openaiData.choices?.[0]?.message?.content ?? "";

    if (!rawContent) {
      return jsonResponse({ error: "Réponse IA vide" }, 502);
    }

    // --- Parse JSON response ---
    let readingSheet: Record<string, unknown>;
    try {
      readingSheet = JSON.parse(rawContent);
    } catch {
      console.error("Failed to parse OpenAI JSON:", rawContent);
      return jsonResponse({ error: "Réponse IA invalide" }, 502);
    }

    // Add metadata
    readingSheet.annotation_count = all.length;

    // --- Store in user_books ---
    await supabase
      .from("user_books")
      .update({
        reading_sheet: readingSheet,
        reading_sheet_generated_at: new Date().toISOString(),
      })
      .eq("user_id", user.id)
      .eq("book_id", bookIdInt);

    // --- Record AI usage ---
    await supabase.from("ai_usage").insert({
      user_id: user.id,
      feature: "reading_sheet",
    });

    return jsonResponse({ reading_sheet: readingSheet });
  } catch (error) {
    console.error("Reading sheet error:", error);
    return jsonResponse({ error: "Erreur interne" }, 500);
  }
});
