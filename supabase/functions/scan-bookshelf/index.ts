// supabase/functions/scan-bookshelf/index.ts
//
// Reconnaissance d'une étagère : le client envoie la photo d'UNE étagère
// (tranches visibles), un modèle vision en extrait la liste des livres
// {title, author}. Le client résout ensuite chaque entrée via Google Books et
// fait valider le résultat par l'utilisateur avant tout ajout.
//
// Quota : MAX_FREE_MONTHLY_SCANS par mois en gratuit, MAX_PREMIUM_MONTHLY_SCANS
// en premium (garde-fou de coût). Un scan qui ne trouve aucun livre ne consomme
// pas de crédit.

import { serve } from "https://deno.land/std@0.224.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.44.4";

const SUPABASE_URL = Deno.env.get("SUPABASE_URL");
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY");
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
const OPENAI_API_KEY = Deno.env.get("OPENAI_API_KEY");

if (!SUPABASE_URL || !SUPABASE_ANON_KEY || !SUPABASE_SERVICE_ROLE_KEY) {
  throw new Error(
    "Missing SUPABASE_URL, SUPABASE_ANON_KEY or SUPABASE_SERVICE_ROLE_KEY",
  );
}

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
};

const USAGE_FEATURE = "shelf_scan";
const MAX_FREE_MONTHLY_SCANS = 2;
const MAX_PREMIUM_MONTHLY_SCANS = 60;
const MAX_BOOKS_PER_SCAN = 60;

// Timeout par tentative OpenAI (2 tentatives max, sous la limite d'exécution
// des Edge Functions).
const OPENAI_TIMEOUT_MS = 45_000;

// Modèle vision : les tranches (petits caractères, texte vertical) sont bien
// mieux lues par gpt-4o que par gpt-4o-mini. Coût ≈ 1 cent par photo.
const VISION_MODEL = "gpt-4o";

// ~8 Mo de base64 (le client réduit la photo à ~2200 px avant envoi).
const MAX_IMAGE_BASE64_LENGTH = 8_000_000;

const SYSTEM_PROMPT =
  `Tu lis la photo d'UNE étagère de bibliothèque et tu listes les livres dont la tranche (ou la couverture) est lisible.

Règles strictes :
- Réponds UNIQUEMENT avec un objet JSON : {"books": [{"title": "...", "author": "...", "confidence": 0.0}]}.
- Un élément par livre, dans l'ordre de gauche à droite.
- "title" : le titre tel qu'il est imprimé, sans nom d'éditeur ni de collection.
- "author" : le nom de l'auteur si lisible, sinon "".
- "confidence" : ta certitude entre 0 et 1 que titre (et auteur) sont bien lus.
- N'INVENTE JAMAIS un livre. Si une tranche est illisible, floue, coupée ou cachée, ignore-la.
- Ne complète pas un titre à partir de ce que tu "crois" connaître : si tu ne lis que la moitié d'un titre, mets une confidence basse.
- Ignore les objets qui ne sont pas des livres (bibelots, DVD, cadres) et les doubles identiques d'un même volume (une seule entrée).
- Si aucune tranche n'est lisible : {"books": []}.`;

function jsonResponse(body: Record<string, unknown>, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

type DetectedBook = { title: string; author: string; confidence: number };

async function readShelf(imageBase64: string): Promise<DetectedBook[] | null> {
  const MAX_ATTEMPTS = 2;

  for (let attempt = 1; attempt <= MAX_ATTEMPTS; attempt++) {
    try {
      const response = await fetch(
        "https://api.openai.com/v1/chat/completions",
        {
          method: "POST",
          signal: AbortSignal.timeout(OPENAI_TIMEOUT_MS),
          headers: {
            Authorization: `Bearer ${OPENAI_API_KEY}`,
            "Content-Type": "application/json",
          },
          body: JSON.stringify({
            model: VISION_MODEL,
            temperature: 0,
            max_tokens: 3000,
            response_format: { type: "json_object" },
            messages: [
              { role: "system", content: SYSTEM_PROMPT },
              {
                role: "user",
                content: [
                  {
                    type: "text",
                    text: "Voici la photo de l'étagère. Liste les livres lisibles.",
                  },
                  {
                    type: "image_url",
                    image_url: {
                      url: `data:image/jpeg;base64,${imageBase64}`,
                      detail: "high",
                    },
                  },
                ],
              },
            ],
          }),
        },
      );

      if (!response.ok) {
        const errorText = await response.text();
        console.error(
          `scan-bookshelf attempt ${attempt} failed (${response.status}):`,
          errorText,
        );
        if (
          (response.status === 429 || response.status >= 500) &&
          attempt < MAX_ATTEMPTS
        ) {
          await new Promise((r) => setTimeout(r, 1000 * attempt));
          continue;
        }
        return null;
      }

      const data = await response.json();
      const content: string = data.choices?.[0]?.message?.content ?? "{}";

      let parsed: { books?: unknown } = {};
      try {
        parsed = JSON.parse(content);
      } catch {
        console.error("scan-bookshelf: JSON illisible:", content);
        return [];
      }

      const raw = Array.isArray(parsed.books) ? parsed.books : [];
      const seen = new Set<string>();
      const books: DetectedBook[] = [];
      for (const item of raw) {
        if (!item || typeof item !== "object") continue;
        const rec = item as Record<string, unknown>;
        const title = typeof rec.title === "string" ? rec.title.trim() : "";
        if (title.length < 2) continue;
        const author = typeof rec.author === "string" ? rec.author.trim() : "";
        const c = typeof rec.confidence === "number" ? rec.confidence : 0.5;
        const key = `${title.toLowerCase()}|${author.toLowerCase()}`;
        if (seen.has(key)) continue;
        seen.add(key);
        books.push({
          title: title.slice(0, 200),
          author: author.slice(0, 120),
          confidence: Math.max(0, Math.min(1, c)),
        });
        if (books.length >= MAX_BOOKS_PER_SCAN) break;
      }
      return books;
    } catch (error) {
      console.error(`scan-bookshelf attempt ${attempt} error:`, error);
      if (attempt < MAX_ATTEMPTS) {
        await new Promise((r) => setTimeout(r, 1000 * attempt));
      }
    }
  }
  return null;
}

serve(async (req) => {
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

  const supabase = createClient(SUPABASE_URL!, SUPABASE_SERVICE_ROLE_KEY!, {
    global: { fetch },
  });

  try {
    const body = await req.json();
    const imageBase64 = body?.image_base64;
    if (typeof imageBase64 !== "string" || imageBase64.length < 100) {
      return jsonResponse({ error: "image_base64 requis" }, 400);
    }
    if (imageBase64.length > MAX_IMAGE_BASE64_LENGTH) {
      return jsonResponse({ error: "Image trop lourde" }, 413);
    }

    // --- Premium + quota mensuel ---
    const { data: profile } = await supabase
      .from("profiles")
      .select("is_premium")
      .eq("id", user.id)
      .single();
    const isPremium = profile?.is_premium === true;
    const monthlyCap = isPremium
      ? MAX_PREMIUM_MONTHLY_SCANS
      : MAX_FREE_MONTHLY_SCANS;

    const startOfMonth = new Date();
    startOfMonth.setDate(1);
    startOfMonth.setHours(0, 0, 0, 0);

    // Réservation AVANT l'appel : on insère la ligne d'usage puis on compte
    // (la nôtre incluse). Des requêtes parallèles ne peuvent plus passer
    // toutes sous le plafond ; si on dépasse, on libère notre réservation.
    const { data: reservation, error: reserveError } = await supabase
      .from("ai_usage")
      .insert({ user_id: user.id, feature: USAGE_FEATURE })
      .select("id")
      .single();
    if (reserveError || !reservation) {
      console.error("scan-bookshelf reserve error:", reserveError);
      return jsonResponse({ error: "Erreur interne" }, 500);
    }
    const reservationId = reservation.id;
    const releaseReservation = async () => {
      const { error } = await supabase
        .from("ai_usage")
        .delete()
        .eq("id", reservationId);
      if (error) console.error("scan-bookshelf release error:", error);
    };

    const { count: usageCount } = await supabase
      .from("ai_usage")
      .select("id", { count: "exact", head: true })
      .eq("user_id", user.id)
      .eq("feature", USAGE_FEATURE)
      .gte("used_at", startOfMonth.toISOString());
    const usedIncludingThis = usageCount ?? 1;

    if (usedIncludingThis > monthlyCap) {
      await releaseReservation();
      return jsonResponse(
        {
          error: "limit_reached",
          message: "Limite mensuelle de scans d'étagère atteinte.",
          remaining: 0,
        },
        429,
      );
    }
    const remainingAfter = Math.max(0, monthlyCap - usedIncludingThis);

    // --- Lecture par le modèle vision ---
    let books: DetectedBook[] | null;
    try {
      books = await readShelf(imageBase64);
    } catch (e) {
      await releaseReservation();
      throw e;
    }
    if (books === null) {
      await releaseReservation();
      return jsonResponse(
        { error: "read_failed", message: "La lecture a échoué. Réessaie." },
        502,
      );
    }
    if (books.length === 0) {
      // Pas de crédit consommé : rien n'a été reconnu.
      await releaseReservation();
      return jsonResponse({ books: [], remaining: remainingAfter + 1 });
    }

    return jsonResponse({
      books,
      remaining: remainingAfter,
      is_premium: isPremium,
    });
  } catch (error) {
    console.error("scan-bookshelf error:", error);
    return jsonResponse({ error: "Erreur interne" }, 500);
  }
});
