// enrich-book-genres — rattrapage des genres (et descriptions) manquants dans `books`.
//
// 49 % des livres n'avaient pas de genre → Muse et le feed raisonnaient sur la
// moitié du catalogue. Cette fonction :
//   1. interroge Google Books (volume par google_id, sinon recherche titre+auteur),
//   2. mappe les catégories vers les genres de l'app (port de mapGoogleBooksCategory),
//   3. à défaut, déduit du titre (port de inferGenreFromTitle),
//   4. à défaut, classe via gpt-4o-mini dans la liste fermée des genres,
//   5. remplit aussi `description` / `page_count` quand ils sont vides.
// Ne remplace JAMAIS une valeur existante. Réservée au service_role.
//
// Mode `refine_roman:true` : ne traite QUE les livres classés « Roman » (fourre-tout) et ne les
// remplace que par un sous-genre exploitable par les badges (Thriller, Policier, Horreur, Fantasy,
// Science-Fiction, Romance) ; sinon le livre reste « Roman ».
//
// Appel : POST {"limit":40,"after_id":0,"dry_run":true}  → renvoie next_after_id.
// Voir tool/backfill_genres.sh pour boucler jusqu'au bout.

import { serve } from "https://deno.land/std@0.224.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.44.4";

const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const SERVICE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const OPENAI_API_KEY = Deno.env.get("OPENAI_API_KEY");
const GOOGLE_BOOKS_API_KEY = Deno.env.get("GOOGLE_BOOKS_API_KEY");

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { "Content-Type": "application/json" } });

// ---- Port de lib/services/google_books_service.dart : mapGoogleBooksCategory ----
// (mots courts testés avec \b pour éviter "heart"→art, "glove"→love, etc.)
export function mapGoogleBooksCategory(raw: string): string | null {
  const l = raw.toLowerCase();
  const has = (...k: string[]) => k.some((x) => l.includes(x));
  const word = (re: RegExp) => re.test(l);

  if (has("science fiction", "science-fiction", "space opera", "cyberpunk", "steampunk", "post-apocalyptic", "postapocalyptic")) return "Science-Fiction";
  if (has("fantasy")) return "Fantasy";
  if (has("dystopi")) return "Science-Fiction";

  if (has("thriller", "suspense", "espionage", "espionnage")) return "Thriller";
  if (has("mystery", "mystère", "detective", "détective", "crime", "polar", "policier", "enquête", "whodunit")) return "Policier";

  if (has("horror", "horreur", "ghost", "fantôme", "occult", "épouvante", "vampire", "zombie", "werewolf", "loup-garou")) return "Horreur";

  if (has("romance", "erotica", "érotique", "amour", "sentimental", "chick lit") || word(/\blove\b/)) return "Romance";

  if (has("biograph", "autobiograph", "memoir", "mémoire", "témoignage", "récit personnel", "récit de vie", "portrait")) return "Biographie";

  if (has("history", "histoire")) return "Histoire";
  if (has("historical", "historique")) return "Historique";

  if (has("philosoph")) return "Philosophie";

  if (has("self-help", "self help", "développement personnel", "personal growth", "croissance personnelle", "motivation", "coaching")) return "Développement personnel";
  if (has("psycholog")) return "Psychologie";

  if (has("mathématique", "mathematics", "physics", "physique", "chemistry", "chimie", "biology", "biologie", "evolution", "évolution")) return "Sciences";
  if (has("science") && !has("fiction", "political", "politique", "social science")) return "Sciences";

  if (has("computer", "informatique", "ordinateur", "programming", "programmation", "software", "logiciel")) return "Informatique";
  if (has("technology", "technologie")) return "Technologie";

  if (has("business", "affaires", "finance", "entrepreneur", "management", "gestion")) return "Business";
  if (has("economics", "économie")) return "Économie";

  if (has("politic", "politique")) return "Politique";
  if (has("social science", "sciences sociales", "sociolog", "société")) return "Société";

  if (has("religion")) return "Religion";
  if (has("spiritual", "spiritualité")) return "Spiritualité";
  if (has("body, mind", "mind & body", "bien-être")) return "Bien-être";

  if (has("musique", "music")) return "Musique";
  if (has("film", "cinéma")) return "Cinéma";
  if (has("photography", "photographie", "architecture", "beaux-arts") || word(/\bart\b/)) return "Art";

  if (has("cooking", "cuisine", "gastronomie", "food", "recette")) return "Cuisine";
  if (has("health", "santé", "fitness")) return "Santé";
  if (has("travel", "voyage")) return "Voyage";
  if (has("nature", "garden", "jardin")) return "Nature";
  if (has("sport")) return "Sport";

  if (has("education", "éducation", "enseignement", "study", "étude")) return "Éducation";
  if (has("reference", "référence")) return "Référence";
  if (has("language", "langue")) return "Langues";

  if (has("juvenile", "jeunesse")) return "Jeunesse";
  if (has("young adult")) return "Young Adult";
  if (has("children", "enfant")) return "Jeunesse";

  if (has("comic", "bande dessinée", "graphic novel", "roman graphique") || word(/\bbd\b/)) return "BD / Comics";
  if (has("manga")) return "Manga";

  if (has("poetry", "poésie")) return "Poésie";
  if (has("drama", "théâtre")) return "Théâtre";

  if (has("humor", "humour", "comedy", "comédie")) return "Humour";

  if (has("essai")) return "Non-fiction";

  if (has("literary fiction", "fiction littéraire")) return "Roman littéraire";
  if (has("roman", "fiction", "novel", "nouvelle", "récit") || word(/\bcontes?\b/)) return "Roman";

  if (has("nonfiction", "non-fiction")) return "Non-fiction";
  return null;
}

// ---- Port de inferGenreFromTitle ----
export function inferGenreFromTitle(title: string): string | null {
  const l = title.toLowerCase();
  const has = (...k: string[]) => k.some((x) => l.includes(x));
  if (has("biographie", "autobiography", "autobiographie", "vie de ", "journal de ", "journal d'", "correspondance", "lettres de ", "lettres à ", "portrait de ", "portrait d'", "témoignage", "confessions", "souvenirs") || /\bmémoires?\b/.test(l)) return "Biographie";
  if (/\bhistoire (de |du |des |d')/.test(l)) return "Histoire";
  if (has("philosophie", "philosopher")) return "Philosophie";
  if (/\bessai sur\b/.test(l)) return "Non-fiction";
  if (has("développement personnel", "comment réussir", "les clés de")) return "Développement personnel";
  if (has("recettes", "cuisine", "gastronomie")) return "Cuisine";
  if (/\bguide (de |du |des |d')/.test(l) || /\bmanuel (de |du |des |d')/.test(l)) return "Non-fiction";
  if (has("poèmes", "poésie", "poésies")) return "Poésie";
  if (/\bcontes?\b/.test(l)) return "Roman";
  return null;
}

// Liste fermée des genres de l'app (valeurs existantes en base + celles du mapper).
const ALLOWED_GENRES = [
  "Roman", "Roman littéraire", "Jeunesse", "Young Adult", "Sciences", "Biographie", "Histoire",
  "Historique", "Politique", "Romance", "BD / Comics", "Manga", "Business", "Économie",
  "Psychologie", "Informatique", "Technologie", "Thriller", "Policier", "Horreur", "Fantasy",
  "Science-Fiction", "Poésie", "Théâtre", "Développement personnel", "Philosophie", "Éducation",
  "Art", "Musique", "Cinéma", "Référence", "Religion", "Spiritualité", "Bien-être", "Santé",
  "Voyage", "Nature", "Cuisine", "Sport", "Langues", "Société", "Humour", "Non-fiction",
];

// Sous-genres de fiction qui remplacent « Roman » en mode refine_roman.
const FICTION_SUBGENRES = ["Thriller", "Policier", "Horreur", "Fantasy", "Science-Fiction", "Romance"];

type BookRow = {
  id: number; title: string; author: string | null; google_id: string | null;
  genre: string | null; description: string | null; page_count: number | null;
};

async function fetchJson(url: string, timeoutMs = 6000): Promise<any | null> {
  const c = new AbortController();
  const t = setTimeout(() => c.abort(), timeoutMs);
  try {
    const r = await fetch(url, { signal: c.signal });
    return r.ok ? await r.json() : null;
  } catch (_) {
    return null;
  } finally {
    clearTimeout(t);
  }
}

const keyParam = () => (GOOGLE_BOOKS_API_KEY ? `&key=${GOOGLE_BOOKS_API_KEY}` : "");

// Volume Google Books : par google_id, sinon recherche titre+auteur (nom de famille).
async function lookupVolume(b: BookRow): Promise<any | null> {
  if (b.google_id) {
    const v = await fetchJson(`https://www.googleapis.com/books/v1/volumes/${encodeURIComponent(b.google_id)}?${keyParam().slice(1)}`);
    if (v?.volumeInfo) return v.volumeInfo;
  }
  const last = (b.author ?? "").trim().split(/\s+/).pop() ?? "";
  const q = `intitle:"${b.title}"${last ? ` inauthor:"${last}"` : ""}`;
  const data = await fetchJson(`https://www.googleapis.com/books/v1/volumes?q=${encodeURIComponent(q)}&maxResults=3&printType=books${keyParam()}`);
  return data?.items?.[0]?.volumeInfo ?? null;
}

async function classifyWithLLM(
  items: { id: number; title: string; author: string | null }[],
  allowed: string[] = ALLOWED_GENRES,
): Promise<Record<number, string>> {
  if (!OPENAI_API_KEY || !items.length) return {};
  try {
    const res = await fetch("https://api.openai.com/v1/chat/completions", {
      method: "POST",
      headers: { "Content-Type": "application/json", Authorization: `Bearer ${OPENAI_API_KEY}` },
      body: JSON.stringify({
        model: "gpt-4o-mini",
        temperature: 0,
        messages: [
          {
            role: "system",
            content:
              "Tu classes des livres dans UN genre de la liste fournie, d'après ce que tu sais de l'œuvre. Si tu ne connais pas le livre avec certitude, réponds \"Inconnu\" : ne devine pas.",
          },
          { role: "user", content: JSON.stringify(items) },
        ],
        response_format: {
          type: "json_schema",
          json_schema: {
            name: "genres",
            strict: true,
            schema: {
              type: "object",
              additionalProperties: false,
              required: ["items"],
              properties: {
                items: {
                  type: "array",
                  items: {
                    type: "object",
                    additionalProperties: false,
                    required: ["id", "genre"],
                    properties: { id: { type: "integer" }, genre: { type: "string", enum: [...allowed, "Inconnu"] } },
                  },
                },
              },
            },
          },
        },
      }),
    });
    if (!res.ok) return {};
    const data = await res.json();
    const parsed = JSON.parse(data.choices?.[0]?.message?.content ?? "{}");
    const out: Record<number, string> = {};
    for (const it of parsed.items ?? []) if (it.genre && it.genre !== "Inconnu") out[it.id] = it.genre;
    return out;
  } catch (e) {
    console.error("classifyWithLLM:", e);
    return {};
  }
}

serve(async (req) => {
  if (req.method !== "POST") return json({ error: "Method not allowed" }, 405);
  // Réservé au service_role (en plus de verify_jwt).
  if (req.headers.get("authorization") !== `Bearer ${SERVICE_KEY}`) return json({ error: "Forbidden" }, 403);

  const body = await req.json().catch(() => ({}));
  const limit = Math.min(Math.max(Number(body.limit) || 40, 1), 100);
  const afterId = Number(body.after_id) || 0;
  const dryRun = body.dry_run === true;
  const refineRoman = body.refine_roman === true;

  const supabase = createClient(SUPABASE_URL, SERVICE_KEY);
  const { data: rows, error } = await supabase
    .from("books")
    .select("id, title, author, google_id, genre, description, page_count")
    .or(refineRoman ? "genre.eq.Roman" : "genre.is.null,genre.eq.,description.is.null,description.eq.")
    .gt("id", afterId)
    .order("id", { ascending: true })
    .limit(limit);
  if (error) return json({ error: error.message }, 500);
  const books = (rows ?? []) as BookRow[];

  // 1) Google Books, 5 en parallèle
  type Found = { genre?: string; source?: string; description?: string; page_count?: number };
  const found: Record<number, Found> = {};
  for (let i = 0; i < books.length; i += 5) {
    await Promise.all(
      books.slice(i, i + 5).map(async (b) => {
        const f: Found = {};
        const needGenre = !b.genre || refineRoman;
        const needDesc = !b.description;
        const needPages = !b.page_count;
        if (needGenre || needDesc || needPages) {
          const v = await lookupVolume(b);
          if (v) {
            if (needGenre && Array.isArray(v.categories) && v.categories.length) {
              const g = mapGoogleBooksCategory(v.categories.join(" / "));
              if (g && (!refineRoman || FICTION_SUBGENRES.includes(g))) { f.genre = g; f.source = "google"; }
            }
            if (needDesc && typeof v.description === "string" && v.description.trim().length > 30) {
              f.description = v.description.replace(/<[^>]+>/g, " ").replace(/\s+/g, " ").trim().slice(0, 4000);
            }
            if (needPages && typeof v.pageCount === "number" && v.pageCount > 0) f.page_count = v.pageCount;
          }
        }
        // 2) déduction par le titre
        if (needGenre && !f.genre && !refineRoman) {
          const g = inferGenreFromTitle(b.title);
          if (g) { f.genre = g; f.source = "title"; }
        }
        found[b.id] = f;
      })
    );
  }

  // 3) repli LLM pour les genres restants
  const stillNoGenre = books.filter((b) => (refineRoman || !b.genre) && !found[b.id]?.genre);
  const llm = await classifyWithLLM(
    stillNoGenre.map((b) => ({ id: b.id, title: b.title, author: b.author })),
    refineRoman ? [...FICTION_SUBGENRES, "Roman"] : ALLOWED_GENRES,
  );
  for (const [id, g] of Object.entries(llm)) {
    if (refineRoman && g === "Roman") continue; // pas de changement
    found[Number(id)] = { ...found[Number(id)], genre: g, source: "llm" };
  }

  // 4) écriture (jamais d'écrasement : on ne touche que les champs vides)
  const stats = { scanned: books.length, genre_google: 0, genre_title: 0, genre_llm: 0, genre_none: 0, descriptions: 0, page_counts: 0 };
  for (const b of books) {
    const f = found[b.id] ?? {};
    const patch: Record<string, unknown> = {};
    if (!b.genre || refineRoman) {
      if (f.genre) {
        patch.genre = f.genre;
        if (f.source === "google") stats.genre_google++;
        else if (f.source === "title") stats.genre_title++;
        else stats.genre_llm++;
      } else stats.genre_none++;
    }
    if (!b.description && f.description) { patch.description = f.description; stats.descriptions++; }
    if (!b.page_count && f.page_count) { patch.page_count = f.page_count; stats.page_counts++; }
    if (Object.keys(patch).length && !dryRun) {
      const { error: upErr } = await supabase.from("books").update(patch).eq("id", b.id);
      if (upErr) console.error(`update book ${b.id}:`, upErr.message);
    }
  }

  const lastId = books.length ? books[books.length - 1].id : afterId;
  console.log(JSON.stringify({ evt: "enrich_book_genres", dry_run: dryRun, ...stats }));
  return json({
    dry_run: dryRun,
    ...stats,
    next_after_id: lastId,
    done: books.length < limit,
    sample: dryRun ? books.slice(0, 15).map((b) => ({ id: b.id, title: b.title, ...found[b.id] })) : undefined,
  });
});
