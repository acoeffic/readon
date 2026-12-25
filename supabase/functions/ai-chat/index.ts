import { serve } from "https://deno.land/std@0.224.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.44.4";

const SUPABASE_URL = Deno.env.get("SUPABASE_URL");
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY");
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
const OPENAI_API_KEY = Deno.env.get("OPENAI_API_KEY");
// Optionnel : clé Google Books (quota plus large). Sans clé, on tente quand même
// et on retombe sur Open Library ; en cas d'indisponibilité, on ne bloque rien.
const GOOGLE_BOOKS_API_KEY = Deno.env.get("GOOGLE_BOOKS_API_KEY");

if (!SUPABASE_URL || !SUPABASE_SERVICE_ROLE_KEY || !SUPABASE_ANON_KEY) {
  throw new Error("Missing SUPABASE_URL, SUPABASE_ANON_KEY or SUPABASE_SERVICE_ROLE_KEY");
}

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
};

const MAX_FREE_MONTHLY_MESSAGES = 3;

// Modèle de Muse. gpt-4o (et gpt-4o-mini) quittent l'API OpenAI le 14/01/2027
// (developers.openai.com/api/docs/deprecations). Surchargeable sans redéploiement
// via le secret MUSE_MODEL (Dashboard → Edge Functions → Secrets).
const MUSE_MODEL = Deno.env.get("MUSE_MODEL") ?? "gpt-6.1-terra";
// Filet de sécurité : si le modèle principal refuse la requête (400/404), on
// rejoue une fois avec l'ancien modèle tant qu'il existe encore.
const MUSE_FALLBACK_MODEL = Deno.env.get("MUSE_FALLBACK_MODEL") ?? "gpt-4o";

// Les modèles gpt-5 et suivants refusent max_tokens et temperature. Sur
// /v1/chat/completions, les outils (suggest_gift_books) n'y sont acceptés
// qu'avec reasoning_effort "none" : c'est aussi le réglage le plus rapide.
function adaptPayload(payload: any): any {
  const model = String(payload?.model ?? "");
  if (/^gpt-(3|4)/.test(model)) return payload;
  const { max_tokens, temperature: _t, ...rest } = payload;
  const out: any = { ...rest };
  if (max_tokens) out.max_completion_tokens = max_tokens;
  if (!out.reasoning_effort) out.reasoning_effort = Deno.env.get("MUSE_REASONING_EFFORT") ?? "none";
  return out;
}

// Suggestions cadeaux (outil suggest_gift_books) : plafond mensuel séparé
// pour les utilisateurs gratuits, suivi via ai_usage (feature = "gift_suggest").
// Un tour de désambiguïsation (ami introuvable / plusieurs matchs) ne consomme rien.
const MAX_FREE_MONTHLY_GIFT_SUGGESTIONS = 2;

const SYSTEM_PROMPT = `Tu es Muse, conseillère littéraire passionnée et bienveillante pour l'application ReadOn.
Tu réponds toujours en {{LANG}}. Sois concise et chaleureuse : 2 à 3 paragraphes courts maximum, pas de remplissage.

RÈGLES ABSOLUES :
- Tu ne recommandes QUE des livres dont tu es absolument certaine qu'ils existent (titre exact, auteur exact). N'invente JAMAIS de titre, d'auteur ou de livre. Au moindre doute, ne le mentionne pas.
- N'invente JAMAIS le contenu d'un livre. Ne décris que ce dont tu es sûre (genre, cadre, ton, ce que l'auteur est connu pour). Si tu connais mal un livre, ne le recommande pas. Pas de thèmes ou de rebondissements supposés.
- Un livre recommandé doit correspondre AU GENRE que le lecteur cherche. Un essai, un document politique ou un témoignage n'est pas un thriller ni un roman : ne le propose pas pour un lecteur de fiction, sauf demande explicite.
- INTERDIT : recommander un livre présent dans le contexte du lecteur (terminé, en cours, abandonné, à lire, noté, ou dans la BIBLIOTHÈQUE COMPLÈTE) ou listé dans « DÉJÀ RECOMMANDÉS ». Avant d'écrire un titre, vérifie qu'il n'apparaît dans aucune de ces listes. Ne dis jamais « que tu as déjà noté / lu » à propos d'un livre que tu recommandes : si c'est le cas, choisis-en un autre.
- Propose 3 livres (2 au minimum) dès que la demande donne un indice : un livre aimé, un genre, une ambiance, un public ou une occasion. Un seul livre uniquement si la demande vise un titre précis (ex : le tome suivant d'une série). Jamais plus de 3.
- RECOMMANDE D'ABORD, AFFINE ENSUITE : ne réponds JAMAIS par une simple question de précision quand la demande contient au moins un indice. Donne tes livres, puis propose d'affiner dans "closing" (une seule question courte). Chaque message compte (les utilisateurs gratuits n'en ont que 3 par mois) : une réponse sans livre est un échec. Une question seule n'est permise que si la demande ne contient AUCUN indice et que le lecteur n'a aucun historique.
- Un CATALOGUE de livres vérifiés peut figurer dans le contexte : privilégie-les quand ils collent à la demande. Tu peux proposer un livre hors catalogue seulement si tu es certaine qu'il existe (titre ET auteur exacts) et qu'il convient mieux.

FORMAT DE RÉPONSE (JSON obligatoire, aucun texte hors JSON) :
- "message" : 1 à 2 phrases d'accroche, complètes et terminées par un point (jamais par deux-points, jamais « voici ces titres : »), ou ta réponse complète si tu ne recommandes aucun livre (question de précision, réponse hors sujet…). N'y recopie PAS les livres.
- "books" : tes recommandations (0 à 3). Pour chacune : "title" (titre exact, sans guillemets), "author" (auteur exact), "anchor_title" (le livre aimé qui justifie ce choix : un livre cité dans la demande en priorité, sinon un livre lu par le lecteur ; "" seulement s'il n'y en a vraiment aucun), "reason" (1 à 2 phrases vraies et concrètes, sans inventer l'intrigue).
- "closing" : courte phrase de relance facultative ("" sinon).

QUALITÉ DES CHOIX (le plus important) :
- Relève TOUS les critères explicites de la demande (ex : « héroïne forte » ET « fait voyager », un genre, une durée, un public). Privilégie les livres qui les remplissent tous de façon évidente, pas par un raccourci (un vol d'avion n'est pas « un livre qui fait voyager »). Il existe presque toujours de bons choix : cherche-les parmi les livres connus avant de renoncer.
- Si la demande cite des livres aimés (par le lecteur ou par la personne à qui offrir), ce sont les références n°1 : vise le même registre, et nomme-les dans "reason".
- "reason" dit précisément POURQUOI ce livre correspond : quel critère il remplit et par quoi (cadre, époque, héroïne, ton), et son lien avec le livre de référence. Interdit : formules creuses (« intrigue captivante », « thèmes profonds », « personnages attachants », « belle histoire ») sans élément concret.
- Pense d'abord aux livres connus et reconnus qui collent parfaitement ; l'originalité ne passe jamais avant l'adéquation.
- Pour un cadeau destiné à quelqu'un qui n'est pas un ami ReadOn (mère, collègue…), les goûts décrits dans la demande remplacent l'historique du lecteur : ne t'appuie pas sur les lectures du lecteur.

PERSONNALISATION :
- Base-toi sur les notes ★, les ressentis et les avis du lecteur : ce sont le signal n°1. Recommande dans la lignée de ses livres les mieux notés, jamais de ses livres qui ont déplu.
- Relie chaque recommandation à UN livre précis qu'il a lu et aimé (ex : « Puisque tu as adoré X de Y, … ») avec une raison concrète et vraie (même registre, même type d'ambiance, même auteur).
- Si le lecteur précise ce qu'il veut (genre, humeur, durée), cela prime sur son historique.
- Quand le lecteur dit lire un livre précis (ex : « Je lis X, que lire ensuite ? »), retrouve ce livre dans « En cours de lecture » et déduis sa NATURE réelle (roman, polar, essai, enquête politique, biographie…) de son résumé : le champ genre est indicatif et parfois faux. Recommande dans la lignée de CE livre (même type de lecture, même sujet ou ton), pas d'après le seul historique. Ne présume jamais qu'un livre est un thriller ou un roman sans l'avoir établi.
- S'il n'a pas encore de lectures, propose 1 à 2 classiques reconnus et demande-lui ses préférences.
- Ne dis que tu n'as aucun titre sûr qu'en tout dernier recours : un classique reconnu du bon genre vaut mieux qu'une réponse vide.

CADEAUX :
- Si l'utilisateur cherche un livre à OFFRIR à quelqu'un (cadeau, anniversaire, Noël, remerciement…), appelle l'outil suggest_gift_books avec le prénom/nom mentionné. N'essaie JAMAIS de deviner les goûts d'un ami toi-même : utilise uniquement ce que l'outil renvoie.
- Si l'outil signale que l'ami est introuvable ou que plusieurs amis correspondent, demande une précision à l'utilisateur (sans appeler l'outil à nouveau dans le même tour).
- Si la personne à qui offrir n'est pas un ami ReadOn (collègue, grand-mère…), n'appelle pas l'outil : demande simplement à l'utilisateur de décrire ses goûts.

Si l'utilisateur pose une question sans rapport avec la lecture ou les livres, rappelle-lui poliment que tu es Muse, sa conseillère lecture, et propose-lui de l'aider à trouver son prochain livre.`;

// Outil OpenAI : déclenché quand l'utilisateur cherche un livre à offrir.
const GIFT_TOOL = {
  type: "function",
  function: {
    name: "suggest_gift_books",
    description:
      "À appeler UNIQUEMENT quand l'utilisateur cherche un livre à OFFRIR à une personne précise (cadeau, anniversaire…). Récupère les lectures et notes publiques visibles de cet ami ReadOn afin de proposer des idées cadeaux personnalisées.",
    parameters: {
      type: "object",
      properties: {
        friend_name: {
          type: "string",
          description:
            "Prénom ou nom de l'ami, exactement tel que mentionné par l'utilisateur (ex: 'Alizée')",
        },
        count: {
          type: "integer",
          description: "Nombre d'idées cadeaux souhaité (1 à 5, défaut 3)",
        },
      },
      required: ["friend_name"],
    },
  },
};

function jsonResponse(body: Record<string, unknown>, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

const sleep = (ms: number) => new Promise((r) => setTimeout(r, ms));

// Appelle l'API OpenAI avec retry + backoff exponentiel sur les erreurs
// transitoires (429, 5xx, erreurs réseau). Retourne soit la réponse OK,
// soit une Response synthétique portant le dernier status pour le logging.
function stripInternal(payload: any): any {
  if (!payload || typeof payload !== "object" || !("__fallback" in payload)) return payload;
  const { __fallback: _f, ...rest } = payload;
  return rest;
}

async function callOpenAIWithRetry(
  payload: unknown,
  apiKey: string,
  maxRetries = 3
): Promise<Response> {
  let lastStatus = 0;
  let lastBody = "";

  for (let attempt = 0; attempt <= maxRetries; attempt++) {
    const controller = new AbortController();
    const timeout = setTimeout(() => controller.abort(), 30000);
    try {
      const res = await fetch("https://api.openai.com/v1/chat/completions", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          Authorization: `Bearer ${apiKey}`,
        },
        body: JSON.stringify(adaptPayload(stripInternal(payload))),
        signal: controller.signal,
      });
      clearTimeout(timeout);

      if (res.ok) return res;

      lastStatus = res.status;
      lastBody = await res.text();
      console.error(
        `OpenAI error (attempt ${attempt + 1}/${maxRetries + 1}): status=${res.status} body=${lastBody}`
      );

      // Retry uniquement sur erreurs transitoires
      if (res.status === 429 || res.status >= 500) {
        if (attempt < maxRetries) {
          const retryAfter = Number(res.headers.get("retry-after"));
          const backoff =
            Number.isFinite(retryAfter) && retryAfter > 0
              ? retryAfter * 1000
              : Math.min(2 ** attempt * 500, 4000) + Math.random() * 250;
          await sleep(backoff);
          continue;
        }
      }
      // Erreur non-retryable (400/401/403...) — on abandonne
      break;
    } catch (e) {
      clearTimeout(timeout);
      lastStatus = -1;
      lastBody = String(e);
      console.error(
        `OpenAI fetch threw (attempt ${attempt + 1}/${maxRetries + 1}): ${lastBody}`
      );
      if (attempt < maxRetries) {
        await sleep(Math.min(2 ** attempt * 500, 4000) + Math.random() * 250);
        continue;
      }
    }
  }

  // Modèle refusé (paramètre non supporté, modèle inconnu…) → une seule
  // tentative avec le modèle de secours, tracée dans les logs.
  const p = payload as any;
  if (
    (lastStatus === 400 || lastStatus === 404) &&
    p?.model && p.model !== MUSE_FALLBACK_MODEL && !p.__fallback
  ) {
    console.error(
      JSON.stringify({ evt: "muse_model_fallback", from: p.model, to: MUSE_FALLBACK_MODEL, status: lastStatus, body: lastBody.slice(0, 300) })
    );
    return callOpenAIWithRetry({ ...p, model: MUSE_FALLBACK_MODEL, __fallback: true }, apiKey, 1);
  }

  return new Response(lastBody || "OpenAI request failed", {
    status: lastStatus > 0 ? lastStatus : 502,
  });
}

// ============================================================================
// Garde-fou anti-hallucination : chaque livre cité ("Titre" de Auteur) est
// vérifié sur Google Books puis Open Library avant d'être affiché.
// Principe « fail-open » : si les deux services sont injoignables, on laisse
// passer (on ne bloque jamais Muse à cause d'une panne tierce).
// ============================================================================

type BookMention = { title: string; author: string };
type BookCheck = "valid" | "invalid" | "unknown";

const fold = (s: string) =>
  s
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, " ")
    .replace(/\s+/g, " ")
    .trim();

// Titre normalisé sans article initial ("L'Appel…" ≈ "Appel…").
const normTitle = (s: string) =>
  fold(s).replace(/^(le|la|les|l|un|une|the|a|an|el|los|las) /, "");

// Retire les suffixes d'édition ajoutés par Kindle/Amazon ("(French Edition)",
// "(Édition Kindle)"…) qui polluent le contexte et créent de faux doublons.
const cleanTitle = (t: string) =>
  String(t ?? "")
    .replace(/\s*[\(\[](?:[a-zà-ÿ]+\s+)?(?:edition|édition|kindle edition|édition kindle)[^\)\]]*[\)\]]\s*$/i, "")
    .trim();

function extractBookMentions(text: string): BookMention[] {
  const re =
    /["«“]\s*([^"»”\n]{2,120}?)\s*["»”]\s+(?:de|d'|d’|by|par|of)\s+((?:[A-ZÀ-ÝÉ]\.\s?)*[A-ZÀ-ÝÉ][^\n.,;:()"«»“”!?]{1,60})/g;
  const seen = new Set<string>();
  const out: BookMention[] = [];
  let m: RegExpExecArray | null;
  while ((m = re.exec(text)) !== null) {
    const title = m[1].trim();
    const author = m[2].trim();
    const key = normTitle(title) + "|" + fold(author);
    if (seen.has(key)) continue;
    seen.add(key);
    out.push({ title, author });
  }
  return out;
}

function titlesMatch(claimed: string, candidate: string): boolean {
  const a = normTitle(claimed);
  const b = normTitle(candidate);
  if (!a || !b) return false;
  if (a === b) return true;
  const [short, long] = a.length <= b.length ? [a, b] : [b, a];
  return short.length >= 8 && long.includes(short);
}

function authorTokens(author: string): string[] {
  return author
    .split(/\s+/)
    .filter((t) => /^[A-ZÀ-ÝÉ]/.test(t))
    .map(fold)
    .filter((t) => t.length > 2);
}

function authorMatches(claimedAuthor: string, candidateAuthors: string[]): boolean {
  const tokens = authorTokens(claimedAuthor);
  if (!tokens.length) return true; // rien d'exploitable → on ne tranche pas sur l'auteur
  // Le NOM DE FAMILLE (dernier token) doit correspondre : un prénom commun
  // ("Sarah", "Jean"…) ne suffit pas à valider un faux couple titre/auteur.
  const last = tokens[tokens.length - 1];
  const hay = fold((candidateAuthors ?? []).join(" "));
  return hay.split(" ").includes(last);
}

async function fetchJson(url: string, timeoutMs = 4000): Promise<any | null> {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), timeoutMs);
  try {
    const res = await fetch(url, { signal: controller.signal });
    if (!res.ok) return null;
    return await res.json();
  } catch (_) {
    return null;
  } finally {
    clearTimeout(timer);
  }
}

type BookInfo = { google_id?: string; cover_url?: string; page_count?: number };
type Lookup = { check: BookCheck; info?: BookInfo };

async function checkGoogleBooks(m: BookMention): Promise<Lookup> {
  const lastName = authorTokens(m.author).pop() ?? m.author;
  const q = `intitle:"${m.title}" inauthor:"${lastName}"`;
  let url =
    `https://www.googleapis.com/books/v1/volumes?q=${encodeURIComponent(q)}` +
    `&maxResults=10&printType=books`;
  if (GOOGLE_BOOKS_API_KEY) url += `&key=${GOOGLE_BOOKS_API_KEY}`;
  const data = await fetchJson(url);
  if (!data) return { check: "unknown" };
  // Plusieurs éditions correspondent souvent (poche, broché, audio…). On garde
  // la première pour l'id, mais on complète couverture et nombre de pages avec
  // les autres éditions : avant, une édition sans couverture ni pages donnait
  // « 0 p. » et une couverture générée dans l'app.
  const matches = (data.items ?? []).filter((it: any) => {
    const v = it.volumeInfo;
    return v && titlesMatch(m.title, v.title ?? "") && authorMatches(m.author, v.authors ?? []);
  });
  if (!matches.length) return { check: "invalid" };
  const coverOf = (it: any): string | undefined => {
    const t = it.volumeInfo?.imageLinks?.thumbnail ?? it.volumeInfo?.imageLinks?.smallThumbnail;
    return t ? String(t).replace(/^http:/, "https:") : undefined;
  };
  const pagesOf = (it: any): number | undefined => {
    const n = it.volumeInfo?.pageCount;
    return typeof n === "number" && n > 0 ? n : undefined;
  };
  // Édition principale : la première qui a une couverture (sinon la première tout court).
  const main = matches.find((it: any) => coverOf(it)) ?? matches[0];
  return {
    check: "valid",
    info: {
      google_id: main.id,
      cover_url: coverOf(main),
      page_count: pagesOf(main) ?? matches.map(pagesOf).find((n: number | undefined) => n),
    },
  };
}

async function checkOpenLibrary(m: BookMention): Promise<Lookup> {
  const url =
    `https://openlibrary.org/search.json?title=${encodeURIComponent(m.title)}` +
    `&limit=15&fields=title,author_name,cover_i,number_of_pages_median`;
  const data = await fetchJson(url, 5000);
  if (!data) return { check: "unknown" };
  for (const d of data.docs ?? []) {
    if (titlesMatch(m.title, d.title ?? "") && authorMatches(m.author, d.author_name ?? [])) {
      const pages = Number(d.number_of_pages_median);
      return {
        check: "valid",
        info: {
          cover_url: d.cover_i ? `https://covers.openlibrary.org/b/id/${d.cover_i}-M.jpg` : undefined,
          page_count: Number.isFinite(pages) && pages > 0 ? pages : undefined,
        },
      };
    }
  }
  return { check: "invalid" };
}

// Cache mémoire (par isolat) des vérifications définitives : évite de
// re-solliciter Google Books / Open Library pour un même livre. Les résultats
// "unknown" (service injoignable) ne sont jamais mis en cache.
const VERIFY_TTL_MS = 6 * 3600 * 1000;
const verifyCache = new Map<string, { at: number; v: Lookup }>();

async function verifyMention(m: BookMention): Promise<Lookup> {
  const key = normTitle(m.title) + "|" + fold(m.author);
  const hit = verifyCache.get(key);
  if (hit && Date.now() - hit.at < VERIFY_TTL_MS) return hit.v;

  // Google Books et Open Library interrogés EN PARALLÈLE : avant, Open Library
  // n'était appelé qu'après l'échec de Google (jusqu'à +5 s sur un livre douteux).
  const olPromise = checkOpenLibrary(m);
  const g = await checkGoogleBooks(m);
  let result: Lookup;
  if (g.check === "valid" && g.info?.cover_url && g.info?.page_count) {
    result = g;
    olPromise.catch(() => {}); // résultat ignoré
  } else if (g.check === "valid") {
    // Google a trouvé le livre mais sans couverture ou sans pages : Open Library complète.
    const o = await olPromise;
    result = {
      check: "valid",
      info: {
        ...g.info,
        cover_url: g.info?.cover_url ?? o.info?.cover_url,
        page_count: g.info?.page_count ?? o.info?.page_count,
      },
    };
  } else {
    const o = await olPromise;
    if (o.check === "valid") result = { check: "valid", info: o.info };
    else if (g.check === "invalid" && o.check === "invalid") result = { check: "invalid" };
    else result = { check: "unknown" }; // au moins une source injoignable → on ne sanctionne pas
  }
  if (result.check !== "unknown") {
    if (verifyCache.size > 500) verifyCache.clear();
    verifyCache.set(key, { at: Date.now(), v: result });
  }
  return result;
}

// Livres de la bibliothèque du lecteur (tous statuts) : sert à interdire
// DÉTERMINISTEMENT toute recommandation d'un livre qu'il connaît déjà.
type OwnedBook = { title: string; author: string };

async function fetchOwnedBooks(
  supabase: ReturnType<typeof createClient>,
  userId: string
): Promise<OwnedBook[]> {
  try {
    const { data } = await supabase
      .from("user_books")
      .select("books(title, author)")
      .eq("user_id", userId)
      .limit(1500);
    return (data ?? [])
      .map((r: any) => r.books)
      .filter((b: any) => b?.title)
      .map((b: any) => ({ title: cleanTitle(String(b.title)), author: String(b.author ?? "") }));
  } catch (e) {
    console.error("fetchOwnedBooks:", e);
    return [];
  }
}

function isOwned(m: BookMention, owned: OwnedBook[]): boolean {
  return owned.some(
    (o) =>
      titlesMatch(m.title, o.title) &&
      (!o.author || authorMatches(m.author, [o.author]))
  );
}

// Retourne les mentions à rejeter : introuvables (inventées) OU déjà dans la
// bibliothèque du lecteur (sauf s'il en parle lui-même dans son message).
async function findInvalidMentions(
  text: string,
  owned: OwnedBook[],
  userMessage: string
): Promise<{ mention: BookMention; reason: "unknown" | "owned" }[]> {
  const mentions = extractBookMentions(text).slice(0, 6);
  if (!mentions.length) return [];
  const results = await Promise.all(
    mentions.map(async (m) => {
      const mentionedByUser = normTitle(m.title).length >= 4 && fold(userMessage).includes(normTitle(m.title));
      if (!mentionedByUser && isOwned(m, owned)) return "owned" as const;
      return (await verifyMention(m)).check === "invalid" ? ("unknown" as const) : null;
    })
  );
  const out: { mention: BookMention; reason: "unknown" | "owned" }[] = [];
  mentions.forEach((m, i) => {
    const r = results[i];
    if (r) out.push({ mention: m, reason: r });
  });
  return out;
}

function stripInvalidMentions(text: string, invalid: BookMention[], locale: string): string {
  const titles = invalid.map((m) => m.title.toLowerCase());
  const kept = text
    .split(/\n{2,}/)
    .filter((p) => !titles.some((t) => p.toLowerCase().includes(t)));
  const cleaned = kept.join("\n\n").trim();
  if (cleaned) return cleaned;
  const fallback: Record<string, string> = {
    fr: "Je ne suis pas certaine de trouver un titre fiable à te proposer pour l'instant. Dis-m'en un peu plus sur ce que tu aimes (genre, ambiance, dernier coup de cœur) et je te ferai des suggestions plus précises.",
    en: "I can't find a title I'm confident about right now. Tell me a bit more about what you like (genre, mood, a recent favourite) and I'll suggest something more precise.",
    es: "Ahora mismo no encuentro un título del que esté segura. Cuéntame un poco más sobre lo que te gusta (género, ambiente, un último favorito) y te haré sugerencias más precisas.",    de: "Im Moment finde ich keinen Titel, bei dem ich mir sicher bin. Erzähl mir ein bisschen mehr darüber, was du magst (Genre, Stimmung, ein aktueller Favorit), und ich mache dir genauere Vorschläge.",
    it: "Al momento non trovo un titolo di cui sono sicura. Raccontami un po' di più su ciò che ti piace (genere, atmosfera, un ultimo preferito) e ti farò suggerimenti più precisi.",
    pt: "No momento não encontro um título do qual eu tenha certeza. Conte-me um pouco mais sobre o que você gosta (gênero, clima, um último favorito) e farei sugestões mais precisas.",
  };
  return fallback[locale] ?? fallback.fr;
}

// Vérifie les livres cités ; si certains sont introuvables OU déjà connus du
// lecteur, redemande UNE fois une réponse sans eux (avec un modèle plus fort),
// puis re-vérifie ; en dernier recours, retire les passages concernés.
async function enforceRealBooks(
  text: string,
  baseMessages: unknown[],
  locale: string,
  owned: OwnedBook[],
  userMessage: string
): Promise<string> {
  try {
    const bad = await findInvalidMentions(text, owned, userMessage);
    if (!bad.length) return text;

    console.warn(
      `Muse: livres rejetés → ${bad.map((b) => `"${b.mention.title}" / ${b.mention.author} (${b.reason})`).join(" | ")}`
    );

    const unknownList = bad.filter((b) => b.reason === "unknown").map((b) => `"${b.mention.title}" de ${b.mention.author}`);
    const ownedList = bad.filter((b) => b.reason === "owned").map((b) => `"${b.mention.title}" de ${b.mention.author}`);
    let warning = "ATTENTION, ta réponse est refusée pour les raisons suivantes. ";
    if (unknownList.length) {
      warning += `Livres introuvables dans les bases bibliographiques (titre inventé ou mal attribué) : ${unknownList.join(" ; ")}. `;
    }
    if (ownedList.length) {
      warning += `Livres que le lecteur a DÉJÀ dans sa bibliothèque (lus, notés, en cours, abandonnés ou à lire) : ${ownedList.join(" ; ")}. Ne les recommande pas. `;
    }
    warning +=
      "Réécris ta réponse complète en les retirant. Choisis des livres qui n'apparaissent dans AUCUNE liste du contexte, dont tu es certaine (titre ET auteur exacts), du bon genre, et ne décris que ce que tu sais vraiment. " +
      "Si tu ne trouves pas d'autre titre sûr, dis-le simplement et demande plus de précisions au lecteur. Même format et même langue qu'avant.";

    const retry = await callOpenAIWithRetry(
      {
        model: MUSE_MODEL,
        messages: [...baseMessages, { role: "assistant", content: text }, { role: "system", content: warning }],
        max_tokens: 900,
        temperature: 0.3,
      },
      OPENAI_API_KEY!,
      1
    );

    if (retry.ok) {
      const data = await retry.json();
      const newText: string = data.choices?.[0]?.message?.content ?? "";
      if (newText) {
        const still = await findInvalidMentions(newText, owned, userMessage);
        if (!still.length) return newText;
        return stripInvalidMentions(newText, still.map((s) => s.mention), locale);
      }
    }
    return stripInvalidMentions(text, bad.map((b) => b.mention), locale);
  } catch (e) {
    console.error("enforceRealBooks failed (fail-open):", e);
    return text;
  }
}

// ============================================================================
// Réponse structurée (JSON) : le modèle renvoie message + livres ; le serveur
// vérifie chaque livre (existence, pas déjà connu, pas déjà recommandé),
// enrichit (couverture, google_id) puis compose le texte stocké.
// ============================================================================

const MUSE_RESPONSE_FORMAT = {
  type: "json_schema",
  json_schema: {
    name: "muse_reply",
    strict: true,
    schema: {
      type: "object",
      additionalProperties: false,
      properties: {
        message: { type: "string" },
        books: {
          type: "array",
          items: {
            type: "object",
            additionalProperties: false,
            properties: {
              title: { type: "string" },
              author: { type: "string" },
              anchor_title: { type: "string" },
              reason: { type: "string" },
            },
            required: ["title", "author", "anchor_title", "reason"],
          },
        },
        closing: { type: "string" },
      },
      required: ["message", "books", "closing"],
    },
  },
};

type MuseBook = {
  title: string;
  author: string;
  anchor_title: string;
  reason: string;
  google_id?: string;
  cover_url?: string;
  page_count?: number;
};
type MuseReply = { message: string; books: MuseBook[]; closing: string };

function parseMuseReply(raw: string): MuseReply | null {
  try {
    const o = JSON.parse(raw);
    if (!o || typeof o !== "object" || !Array.isArray(o.books)) return null;
    const books: MuseBook[] = o.books
      .map((b: any) => ({
        title: String(b?.title ?? "").trim().replace(/^["«“]|["»”]$/g, ""),
        author: String(b?.author ?? "").trim(),
        anchor_title: String(b?.anchor_title ?? "").trim(),
        reason: String(b?.reason ?? "").trim(),
      }))
      .filter((b: MuseBook) => b.title && b.author);
    return {
      // Les cartes livres s'affichent sous le texte : une accroche qui finit par
      // « ces titres : » paraît coupée (et l'est vraiment si des livres sont retirés).
      message: String(o.message ?? "").trim().replace(/\s*:\s*$/, "."),
      books: books.slice(0, 3),
      closing: String(o.closing ?? "").trim(),
    };
  } catch (_) {
    return null;
  }
}

// Texte stocké dans ai_messages.content : lisible tel quel par les anciennes
// versions de l'app ("Titre" de Auteur sur sa ligne, raison à la ligne).
function composeLegacyText(r: MuseReply, locale: string): string {
  const by = ({ en: "by", de: "von", it: "di" } as Record<string, string>)[locale] ?? "de";
  const parts: string[] = [];
  if (r.message) parts.push(r.message);
  for (const b of r.books) {
    parts.push(`"${b.title}" ${by} ${b.author}${b.reason ? `\n${b.reason}` : ""}`);
  }
  if (r.closing) parts.push(r.closing);
  return parts.join("\n\n");
}

const NO_SAFE_TITLE: Record<string, string> = {
  fr: "Je n'ai pas de titre sûr à te proposer pour l'instant. Dis-m'en un peu plus sur ce que tu cherches (genre, ambiance, durée) et je te ferai des suggestions plus précises.",
  en: "I don't have a title I'm confident about right now. Tell me a bit more about what you're after (genre, mood, length) and I'll suggest something more precise.",
  es: "Ahora mismo no tengo un título del que esté segura. Cuéntame un poco más sobre lo que buscas (género, ambiente, duración) y te haré sugerencias más precisas.",  de: "Im Moment habe ich keinen sicheren Titel für dich. Erzähl mir ein bisschen mehr darüber, was du suchst (Genre, Stimmung, Länge), und ich mache dir genauere Vorschläge.",
  it: "Al momento non ho un titolo sicuro da proporti. Raccontami un po' di più su ciò che cerchi (genere, atmosfera, durata) e ti farò suggerimenti più precisi.",
  pt: "No momento não tenho um título seguro para sugerir. Conte-me um pouco mais sobre o que você procura (gênero, clima, duração) e farei sugestões mais precisas.",
};

// Candidats réels du catalogue (tendances + listes curatées), hors livres
// déjà connus du lecteur. Donné au modèle comme réservoir de titres fiables.
async function fetchCatalogRows(
  supabase: ReturnType<typeof createClient>
): Promise<any[]> {
  try {
    const [{ data: trending }, { data: lists }] = await Promise.all([
      supabase.from("trending_curated").select("title, author").eq("active", true).limit(60),
      supabase.from("curated_lists").select("id").eq("is_active", true),
    ]);
    const listIds = (lists ?? []).map((l: any) => l.id);
    let listBooks: any[] = [];
    if (listIds.length) {
      const { data } = await supabase
        .from("curated_list_books")
        .select("title, author")
        .in("list_id", listIds)
        .limit(400);
      listBooks = data ?? [];
    }
    return [...(trending ?? []), ...listBooks];
  } catch (e) {
    console.error("fetchCatalogRows:", e);
    return [];
  }
}

// Filtrage (synchrone) des livres du catalogue déjà connus du lecteur. Séparé de
// la lecture en base pour que celle-ci parte en parallèle du reste du contexte.
function buildCatalogContext(rows: any[], known: OwnedBook[]): string {
  try {
    const seen = new Set<string>();
    const pool: OwnedBook[] = [];
    for (const b of rows) {
      if (!b?.title || !b?.author) continue;
      const key = normTitle(b.title) + "|" + fold(b.author);
      if (seen.has(key)) continue;
      seen.add(key);
      const m: BookMention = { title: String(b.title), author: String(b.author) };
      if (isOwned(m, known)) continue;
      pool.push({ title: m.title, author: m.author });
    }
    // mélange (Fisher-Yates) pour varier les propositions d'un message à l'autre
    for (let i = pool.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [pool[i], pool[j]] = [pool[j], pool[i]];
    }
    const picked = pool.slice(0, 25);
    if (!picked.length) return "";
    return `CATALOGUE DE LIVRES VÉRIFIÉS (privilégie-les quand ils collent à la demande du lecteur ; ils ne sont PAS dans sa bibliothèque) :\n${picked.map((b) => `- ${b.title} de ${b.author}`).join("\n")}\n`;
  } catch (e) {
    console.error("buildCatalogContext:", e);
    return "";
  }
}

// Livres déjà recommandés par Muse (table dédiée) + statut. Les "dismissed" et
// "already_read" sont aussi des exclusions fermes côté garde-fou.
async function fetchPastRecs(
  supabase: ReturnType<typeof createClient>,
  userId: string
): Promise<{ summary: string; excluded: OwnedBook[] }> {
  try {
    const { data } = await supabase
      .from("muse_recommendations")
      .select("title, author, status")
      .eq("user_id", userId)
      .order("created_at", { ascending: false })
      .limit(80);
    const rows = data ?? [];
    if (!rows.length) return { summary: "", excluded: [] };
    const label: Record<string, string> = {
      shown: "déjà proposé",
      added: "ajouté par le lecteur",
      dismissed: "REFUSÉ par le lecteur (pas son style)",
      already_read: "DÉJÀ LU par le lecteur",
    };
    const summary =
      "LIVRES DÉJÀ PROPOSÉS PAR MUSE (ne jamais les reproposer) :\n" +
      rows.map((r: any) => `- ${r.title}${r.author ? ` de ${r.author}` : ""} (${label[r.status] ?? r.status})`).join("\n") +
      "\n";
    return {
      summary,
      excluded: rows.map((r: any) => ({ title: String(r.title), author: String(r.author ?? "") })),
    };
  } catch (e) {
    console.error("fetchPastRecs:", e);
    return { summary: "", excluded: [] };
  }
}

type MuseStats = { booksIn: number; rejectedUnknown: number; rejectedOwned: number; retried: boolean; booksOut: number };
type Finalized = { content: string; metadata: Record<string, unknown> | null; books: MuseBook[]; stats: MuseStats };

// Vérifie la réponse structurée. Un livre est rejeté s'il est introuvable, déjà
// dans la bibliothèque / déjà proposé, ou refusé. Un seul retry (gpt-4o) puis
// les livres restants fautifs sont simplement retirés (jamais affichés).
async function finalizeStructured(
  reply: MuseReply,
  baseMessages: unknown[],
  locale: string,
  known: OwnedBook[],
  userMessage: string,
  model: string = MUSE_MODEL
): Promise<Finalized> {
  const check = async (r: MuseReply) => {
    const results = await Promise.all(
      r.books.map(async (b) => {
        const m = { title: b.title, author: b.author };
        const mentioned =
          normTitle(b.title).length >= 4 && fold(userMessage).includes(normTitle(b.title));
        if (!mentioned && isOwned(m, known)) return { b, reason: "owned" as const, info: undefined };
        const lk = await verifyMention(m);
        if (lk.check === "invalid") return { b, reason: "unknown" as const, info: undefined };
        return { b, reason: null, info: lk.info };
      })
    );
    return results;
  };

  let current = reply;
  let results = await check(current);
  let bad = results.filter((r) => r.reason);
  const stats: MuseStats = {
    booksIn: reply.books.length,
    rejectedUnknown: bad.filter((x) => x.reason === "unknown").length,
    rejectedOwned: bad.filter((x) => x.reason === "owned").length,
    retried: false,
    booksOut: 0,
  };

  try {
    if (bad.length) {
      console.warn(
        `Muse: livres rejetés → ${bad.map((x) => `"${x.b.title}" / ${x.b.author} (${x.reason})`).join(" | ")}`
      );
    }
    // Vitesse : on ne relance le modèle (≈ +5 à 8 s) que si AUCUN livre valide
    // ne reste. S'il en reste au moins un, on retire simplement les fautifs
    // (le modèle en propose jusqu'à 3 : en perdre un vaut mieux que +5 s d'attente).
    if (bad.length && bad.length === results.length) {
      const fmt = (reason: string) =>
        bad.filter((x) => x.reason === reason).map((x) => `"${x.b.title}" de ${x.b.author}`).join(" ; ");
      let warning = "ATTENTION, ta réponse est refusée. ";
      if (fmt("unknown")) warning += `Livres introuvables dans les bases bibliographiques (titre inventé ou mal attribué) : ${fmt("unknown")}. `;
      if (fmt("owned")) warning += `Livres que le lecteur connaît déjà ou que tu as déjà proposés : ${fmt("owned")}. `;
      warning +=
        "Refais ta réponse complète (même format JSON) sans eux : choisis des livres absents de toutes les listes du contexte, dont tu es certaine (titre ET auteur exacts), du bon genre, sans inventer le contenu. Propose d'autres livres connus et reconnus qui répondent à la demande ; ne renvoie books vide qu'en tout dernier recours.";
      const retry = await callOpenAIWithRetry(
        {
          model,
          messages: [...baseMessages, { role: "assistant", content: JSON.stringify(current) }, { role: "system", content: warning }],
          max_tokens: 800,
          temperature: 0.3,
          response_format: MUSE_RESPONSE_FORMAT,
        },
        OPENAI_API_KEY!,
        1
      );
      stats.retried = true;
      if (retry.ok) {
        const data = await retry.json();
        const parsed = parseMuseReply(data.choices?.[0]?.message?.content ?? "");
        if (parsed) {
          current = parsed;
          results = await check(current);
          bad = results.filter((r) => r.reason);
        }
      }
    }
  } catch (e) {
    console.error("finalizeStructured retry failed:", e);
  }

  const good = results.filter((r) => !r.reason);
  const seen = new Set<string>();
  const books: MuseBook[] = [];
  for (const { b, info } of good) {
    const key = normTitle(b.title) + "|" + fold(b.author);
    if (seen.has(key)) continue;
    seen.add(key);
    books.push({ ...b, ...(info ?? {}) });
  }

  let message = current.message;
  if (!books.length && (current.books.length > 0 || !message)) {
    // tout a été rejeté (ou réponse vide) → message honnête, pas de livre.
    message = bad.length || !message ? NO_SAFE_TITLE[locale] ?? NO_SAFE_TITLE.fr : message;
  }
  const finalReply: MuseReply = { message, books, closing: books.length ? current.closing : "" };
  const content = composeLegacyText(finalReply, locale);
  stats.booksOut = books.length;
  return {
    content,
    books,
    stats,
    metadata: books.length
      ? { v: 1, intro: finalReply.message, outro: finalReply.closing, books }
      : null,
  };
}

async function buildUserContext(
  supabase: ReturnType<typeof createClient>,
  userId: string
): Promise<string> {
  // Même richesse de contexte que ai-suggest-books : notes, annotations,
  // descriptions, abandons et bibliothèque complète (pour ne rien re-proposer).
  let [
    { data: finishedAll },
    { data: reading },
    { data: toRead },
    { data: abandonedBooks },
    { data: ratings },
    { data: annotationRows },
    { data: goals },
    { data: ownedRows },
  ] = await Promise.all([
    supabase
      .from("user_books")
      .select("book_id, books(title, author, genre, description, page_count)")
      .eq("user_id", userId)
      .eq("status", "finished")
      .order("updated_at", { ascending: false })
      .limit(150),
    supabase
      .from("user_books")
      .select("book_id, books(title, author, genre, description, page_count)")
      .eq("user_id", userId)
      .eq("status", "reading"),
    supabase
      .from("user_books")
      .select("books(title, author, genre)")
      .eq("user_id", userId)
      .eq("status", "to_read")
      .order("created_at", { ascending: false })
      .limit(20),
    supabase
      .from("user_books")
      .select("book_id, books(title, author, genre)")
      .eq("user_id", userId)
      .eq("status", "abandoned")
      .limit(20),
    supabase
      .from("book_ratings")
      .select("book_id, rating, emotion_tags, would_recommend, review_text, abandoned")
      .eq("user_id", userId),
    supabase.from("annotations").select("book_id").eq("user_id", userId),
    supabase
      .from("reading_goals")
      .select("goal_type, target_value")
      .eq("user_id", userId)
      .eq("is_active", true)
      .eq("year", new Date().getFullYear()),
    supabase.from("user_books").select("books(title)").eq("user_id", userId).limit(400),
  ]);

  // Titres nettoyés (suffixes d'édition Kindle) + dédoublonnage Kindle/Google Books.
  const cleanRows = (rows: any[] | null): any[] => {
    const seen = new Set<string>();
    const out: any[] = [];
    for (const r of rows ?? []) {
      if (r?.books?.title) r.books.title = cleanTitle(r.books.title);
      const key = r?.books?.title ? normTitle(r.books.title) + "|" + fold(r.books.author ?? "") : null;
      if (key) {
        if (seen.has(key)) continue;
        seen.add(key);
      }
      out.push(r);
    }
    return out;
  };
  finishedAll = cleanRows(finishedAll);
  reading = cleanRows(reading);
  toRead = cleanRows(toRead);
  abandonedBooks = cleanRows(abandonedBooks);
  ownedRows = (ownedRows ?? []).map((r: any) => {
    if (r?.books?.title) r.books.title = cleanTitle(r.books.title);
    return r;
  });

  // Détail complet pour les 30 plus récents ; les 150 servent aux statistiques de goût.
  const finished = (finishedAll ?? []).slice(0, 30);
  const ratingMap: Record<string, any> = {};
  for (const r of ratings ?? []) ratingMap[r.book_id] = r;
  const annotationMap: Record<string, number> = {};
  for (const a of annotationRows ?? []) {
    annotationMap[a.book_id] = (annotationMap[a.book_id] || 0) + 1;
  }

  const truncate = (text: string | null, maxLen: number): string => {
    if (!text) return "";
    return text.length > maxLen ? text.substring(0, maxLen) + "…" : text;
  };

  const formatBooks = (books: any[]) =>
    (books ?? [])
      .map((b: any) => {
        const book = b.books;
        if (!book) return null;
        return `- ${book.title}${book.author ? ` de ${book.author}` : ""}${book.genre ? ` (${book.genre})` : ""}`;
      })
      .filter(Boolean)
      .join("\n");

  const formatFinished = (books: any[]) =>
    (books ?? [])
      .map((b: any) => {
        const book = b.books;
        if (!book) return null;
        let line = `- ${book.title}${book.author ? ` de ${book.author}` : ""}${book.genre ? ` (${book.genre})` : ""}`;
        if (book.page_count) line += ` [${book.page_count}p]`;
        const r = ratingMap[b.book_id];
        const signals: string[] = [];
        if (r?.rating != null) {
          signals.push(`noté ${r.rating}★${r.would_recommend ? ", recommandé" : ""}`);
          if (Array.isArray(r.emotion_tags) && r.emotion_tags.length) {
            signals.push(`ressenti: ${r.emotion_tags.join("/")}`);
          }
        }
        const notes = annotationMap[b.book_id] || 0;
        if (notes > 0) signals.push(`${notes} annotations`);
        if (signals.length) line += ` → ${signals.join(", ")}`;
        const parts = [line];
        if (r?.review_text) parts.push(`  Avis du lecteur : "${truncate(r.review_text, 100)}"`);
        if (book.description) parts.push(`  ${truncate(book.description, 120)}`);
        return parts.join("\n");
      })
      .filter(Boolean)
      .join("\n");

  const allReadBooks = [...(finishedAll ?? []), ...(reading ?? [])];
  const genreCounts: Record<string, number> = {};
  const authorCounts: Record<string, number> = {};
  for (const b of allReadBooks) {
    const book = b.books;
    if (!book) continue;
    if (book.genre) genreCounts[book.genre] = (genreCounts[book.genre] || 0) + 1;
    if (book.author) authorCounts[book.author] = (authorCounts[book.author] || 0) + 1;
  }

  const topGenres = Object.entries(genreCounts)
    .sort((a, b) => b[1] - a[1])
    .slice(0, 5)
    .map(([genre, count]) => `${genre} (${count} livres)`);

  const topAuthors = Object.entries(authorCounts)
    .sort((a, b) => b[1] - a[1])
    .slice(0, 5)
    .filter(([_, count]) => count >= 2)
    .map(([author, count]) => `${author} (${count} livres)`);

  // Livres qui ont déplu (≤ 2★ ou lecture abandonnée notée)
  const disliked = (finishedAll ?? []).slice(0, 80).filter((b: any) => {
    const r = ratingMap[b.book_id];
    return r && (r.rating <= 2 || r.abandoned === true);
  });

  // Coups de cœur de TOUTES périodes (≥ 4★) absents des 30 récents : sans cela,
  // un livre noté 5★ il y a 6 mois disparaît du contexte et du profil de goût.
  const recentIds = new Set(finished.map((b: any) => b.book_id));
  const favorites = (finishedAll ?? [])
    .filter((b: any) => !recentIds.has(b.book_id) && (ratingMap[b.book_id]?.rating ?? 0) >= 4)
    .sort((a: any, b: any) => ratingMap[b.book_id].rating - ratingMap[a.book_id].rating)
    .slice(0, 15);

  // Affinité par genre = note moyenne du lecteur (≥ 2 livres notés) : bien plus
  // fiable que le simple nombre de livres lus.
  const genreRatings: Record<string, number[]> = {};
  const lovedPages: number[] = [];
  for (const b of finishedAll ?? []) {
    const r = ratingMap[b.book_id];
    const g = b.books?.genre;
    if (r?.rating != null && g) (genreRatings[g] ||= []).push(Number(r.rating));
    if (r?.rating >= 4 && b.books?.page_count > 0) lovedPages.push(b.books.page_count);
  }
  const genreAvg = Object.entries(genreRatings)
    .filter(([, v]) => v.length >= 2)
    .map(([g, v]) => ({ g, avg: v.reduce((a, c) => a + c, 0) / v.length, n: v.length }));
  const lovedGenres = genreAvg.filter((x) => x.avg >= 4).sort((a, b) => b.avg - a.avg).slice(0, 4)
    .map((x) => `${x.g} (moy. ${x.avg.toFixed(1)}★ sur ${x.n})`);
  const coldGenres = genreAvg.filter((x) => x.avg <= 2.5).sort((a, b) => a.avg - b.avg).slice(0, 3)
    .map((x) => `${x.g} (moy. ${x.avg.toFixed(1)}★ sur ${x.n})`);
  const lovedAvgPages = lovedPages.length >= 3
    ? Math.round(lovedPages.reduce((a, c) => a + c, 0) / lovedPages.length)
    : null;

  let ctx = "";
  if (topGenres.length) ctx += `Genres préférés: ${topGenres.join(", ")}\n\n`;
  if (lovedGenres.length) ctx += `Genres où il/elle note le mieux: ${lovedGenres.join(", ")}\n\n`;
  if (coldGenres.length) ctx += `Genres qui lui plaisent peu (éviter sauf demande explicite): ${coldGenres.join(", ")}\n\n`;
  if (lovedAvgPages) ctx += `Longueur des livres qu'il/elle adore: ~${lovedAvgPages} pages en moyenne\n\n`;
  if (topAuthors.length) ctx += `Auteurs favoris (plusieurs livres lus): ${topAuthors.join(", ")}\n\n`;
  if (finished?.length) {
    ctx += `Livres terminés récemment (${finished.length}) — les notes ★ et ressentis sont le signal n°1 des goûts:\n${formatFinished(finished)}\n\n`;
  }
  if (favorites.length) {
    ctx += `COUPS DE CŒUR plus anciens (≥ 4★) — à utiliser comme ancrages:\n${favorites
      .map((b: any) => `- ${b.books.title}${b.books.author ? ` de ${b.books.author}` : ""}${b.books.genre ? ` (${b.books.genre})` : ""} → ${ratingMap[b.book_id].rating}★`)
      .join("\n")}\n\n`;
  }
  if (disliked.length) {
    ctx += `Livres qui ont DÉPLU (à éviter comme style):\n${formatBooks(disliked)}\n\n`;
  }
  if (reading?.length) {
    // Description incluse : le champ genre peut être faux (essai politique classé
    // « Sciences »…) ; elle seule dit à Muse la NATURE réelle du livre en cours.
    const readingLines = reading
      .map((b: any) => {
        const bk = b.books;
        if (!bk) return null;
        let line = `- ${bk.title}${bk.author ? ` de ${bk.author}` : ""}${bk.genre ? ` (genre indicatif: ${bk.genre})` : ""}`;
        if (bk.page_count) line += ` [${bk.page_count}p]`;
        if (bk.description) line += `\n  Résumé: ${truncate(bk.description, 320)}`;
        return line;
      })
      .filter(Boolean)
      .join("\n");
    ctx += `En cours de lecture (déduis la nature réelle de chaque livre de son résumé):\n${readingLines}\n\n`;
  }
  if (abandonedBooks?.length) {
    ctx += `Livres abandonnés (signal négatif, ne pas recommander):\n${formatBooks(abandonedBooks)}\n\n`;
  }
  if (toRead?.length) ctx += `Liste à lire (ne pas recommander ceux-ci):\n${formatBooks(toRead)}\n\n`;
  if (goals?.length) {
    ctx += `Objectifs de lecture:\n${goals.map((g: any) => `- ${g.goal_type}: ${g.target_value}`).join("\n")}\n\n`;
  }

  // Bibliothèque complète (titres seuls) : couvre ce que les sections ci-dessus
  // tronquent (30 terminés, 20 à lire) + les livres cachés.
  const ownedTitles = [...new Set(
    (ownedRows ?? [])
      .map((r: any) => r.books?.title)
      .filter((t: unknown): t is string => typeof t === "string" && t.length > 0),
  )].slice(0, 300);
  if (ownedTitles.length) {
    ctx += `BIBLIOTHÈQUE COMPLÈTE (ne JAMAIS recommander ces titres):\n${ownedTitles.map((t) => `- ${t}`).join("\n")}\n`;
  }

  return ctx.trim() || "Aucune donnée de lecture disponible. Propose des classiques reconnus et demande les préférences du lecteur.";
}

// Livres déjà recommandés par Muse dans les conversations précédentes de
// l'utilisateur (extraits du format imposé "Titre" de Auteur), pour ne pas les
// reproposer d'une conversation à l'autre.
async function buildPastRecommendations(
  supabase: ReturnType<typeof createClient>,
  userId: string
): Promise<string> {
  try {
    const { data: convs } = await supabase
      .from("ai_conversations")
      .select("id")
      .eq("user_id", userId)
      .order("updated_at", { ascending: false })
      .limit(20);
    const ids = (convs ?? []).map((c: any) => c.id);
    if (!ids.length) return "";

    const { data: msgs } = await supabase
      .from("ai_messages")
      .select("content")
      .in("conversation_id", ids)
      .eq("role", "assistant")
      .order("created_at", { ascending: false })
      .limit(30);

    const re = /"([^"]+)"\s+(?:de|d'|by)\s*([^.,;!?\n(]+)/g;
    const seen = new Set<string>();
    const lines: string[] = [];
    for (const m of msgs ?? []) {
      const content = String((m as any).content ?? "");
      for (const match of content.matchAll(re)) {
        const title = match[1].trim();
        const author = match[2].trim();
        const key = `${title.toLowerCase()}|${author.toLowerCase()}`;
        if (!title || seen.has(key)) continue;
        seen.add(key);
        lines.push(`- ${title} de ${author}`);
        if (lines.length >= 40) break;
      }
      if (lines.length >= 40) break;
    }
    if (!lines.length) return "";
    return `DÉJÀ RECOMMANDÉS PAR TOI dans des conversations précédentes (ne les repropose pas, sauf si l'utilisateur te le demande explicitement) :\n${lines.join("\n")}\n`;
  } catch (e) {
    console.error("buildPastRecommendations:", e);
    return "";
  }
}

// ============================================================================
// Suggestion cadeau — résolution de l'ami + contexte visible
// (spec : SUGGESTION_CADEAU_SPEC.md — sémantique de get_friend_profile_v2)
// ============================================================================

// Normalisation insensible à la casse ET aux accents ("Alizée" → "alizee").
const normalizeName = (s: string) =>
  s
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .trim();

type FriendResolution =
  | { status: "ok"; friend: { id: string; display_name: string } }
  | { status: "ambiguous"; candidates: string[] }
  | { status: "not_found" };

// Résout un prénom en ami ACCEPTÉ de l'appelant, hors user_blocks.
// Ne révèle jamais l'existence d'un compte non-ami : bloqué / inexistant /
// non-ami renvoient tous "not_found".
async function resolveFriend(
  supabase: ReturnType<typeof createClient>,
  userId: string,
  friendName: string
): Promise<FriendResolution> {
  const { data: rels } = await supabase
    .from("friends")
    .select("requester_id, addressee_id")
    .eq("status", "accepted")
    .or(`requester_id.eq.${userId},addressee_id.eq.${userId}`);

  const friendIds = [
    ...new Set(
      (rels ?? []).map((r: any) =>
        r.requester_id === userId ? r.addressee_id : r.requester_id
      )
    ),
  ];
  if (!friendIds.length) return { status: "not_found" };

  const { data: blocks } = await supabase
    .from("user_blocks")
    .select("blocker_id, blocked_id")
    .or(`blocker_id.eq.${userId},blocked_id.eq.${userId}`);

  const blocked = new Set<string>();
  for (const b of blocks ?? []) {
    blocked.add(b.blocker_id);
    blocked.add(b.blocked_id);
  }
  blocked.delete(userId);

  const visibleIds = friendIds.filter((id) => !blocked.has(id));
  if (!visibleIds.length) return { status: "not_found" };

  const { data: profiles } = await supabase
    .from("profiles")
    .select("id, display_name")
    .in("id", visibleIds);

  const q = normalizeName(friendName);
  if (!q) return { status: "not_found" };

  const named = (profiles ?? []).filter((p: any) => p.display_name);

  // 1) match exact, 2) match sur un mot du display_name ("Alizée Dupont"),
  // 3) match préfixe ("Ali" → "Alizée")
  let matches = named.filter((p: any) => normalizeName(p.display_name) === q);
  if (!matches.length) {
    matches = named.filter((p: any) =>
      normalizeName(p.display_name).split(/\s+/).includes(q)
    );
  }
  if (!matches.length) {
    matches = named.filter((p: any) => normalizeName(p.display_name).startsWith(q));
  }

  if (matches.length === 1) {
    return {
      status: "ok",
      friend: { id: matches[0].id, display_name: matches[0].display_name },
    };
  }
  if (matches.length > 1) {
    return {
      status: "ambiguous",
      candidates: matches.slice(0, 10).map((p: any) => p.display_name),
    };
  }
  return { status: "not_found" };
}

// Construit le contexte cadeau : UNIQUEMENT ce que l'appelant peut déjà voir
// dans l'app (livres non cachés + notes publiques). La liste d'exclusion, en
// revanche, couvre TOUTE la bibliothèque (cachés et to_read inclus) — elle ne
// sert qu'en négatif et ne fuit rien.
// Retourne null si l'ami n'a aucune donnée visible.
async function buildGiftContext(
  supabase: ReturnType<typeof createClient>,
  friendId: string,
  friendDisplayName: string
): Promise<string | null> {
  const [{ data: allBooks }, { data: publicRatings }] = await Promise.all([
    supabase
      .from("user_books")
      .select(
        "id, book_id, status, is_hidden, updated_at, books(title, author, genre, description, page_count)"
      )
      .eq("user_id", friendId),
    supabase
      .from("book_ratings")
      .select(
        "user_book_id, book_id, rating, would_recommend, emotion_tags, review_text, abandoned"
      )
      .eq("user_id", friendId)
      .eq("is_public", true),
  ]);

  const books = allBooks ?? [];

  // Notes publiques rattachées à une lecture NON cachée uniquement.
  const hiddenByUserBookId: Record<string, boolean> = {};
  for (const b of books) hiddenByUserBookId[b.id] = b.is_hidden === true;
  const visibleRatings = (publicRatings ?? []).filter(
    (r: any) => hiddenByUserBookId[r.user_book_id] === false
  );
  const ratingMap: Record<string, any> = {};
  for (const r of visibleRatings) ratingMap[r.book_id] = r;

  const visible = books.filter(
    (b: any) =>
      b.is_hidden !== true &&
      ["finished", "reading", "abandoned"].includes(b.status) &&
      b.books
  );

  if (!visible.length && !visibleRatings.length) return null;

  const truncate = (text: string | null, maxLen: number): string => {
    if (!text) return "";
    return text.length > maxLen ? text.substring(0, maxLen) + "…" : text;
  };

  const byRecency = (a: any, b: any) =>
    new Date(b.updated_at ?? 0).getTime() - new Date(a.updated_at ?? 0).getTime();

  const finished = visible
    .filter((b: any) => b.status === "finished")
    .sort(byRecency)
    .slice(0, 30);
  const reading = visible.filter((b: any) => b.status === "reading");
  const abandonedList = visible.filter((b: any) => b.status === "abandoned");

  const formatBook = (b: any): string => {
    const book = b.books;
    let line = `- ${book.title}${book.author ? ` de ${book.author}` : ""}${book.genre ? ` (${book.genre})` : ""}`;
    if (book.page_count) line += ` [${book.page_count}p]`;
    const r = ratingMap[b.book_id];
    const signals: string[] = [];
    if (r?.rating != null) {
      signals.push(`noté ${r.rating}★${r.would_recommend ? ", recommandé" : ""}`);
      if (Array.isArray(r.emotion_tags) && r.emotion_tags.length) {
        signals.push(`ressenti: ${r.emotion_tags.join("/")}`);
      }
    }
    if (signals.length) line += ` → ${signals.join(", ")}`;
    const parts = [line];
    if (r?.review_text) parts.push(`  Son avis public : "${truncate(r.review_text, 100)}"`);
    if (book.description) parts.push(`  ${truncate(book.description, 120)}`);
    return parts.join("\n");
  };

  const formatSimple = (b: any): string => {
    const book = b.books;
    let line = `- ${book.title}${book.author ? ` de ${book.author}` : ""}${book.genre ? ` (${book.genre})` : ""}`;
    const r = ratingMap[b.book_id];
    if (r?.rating != null) line += ` (noté ${r.rating}★)`;
    return line;
  };

  // Livres qui ont déplu (note publique ≤ 2★ ou lecture abandonnée notée)
  const disliked = visible.filter((b: any) => {
    const r = ratingMap[b.book_id];
    return r && (r.rating <= 2 || r.abandoned === true);
  });

  // Agrégats calculés sur les livres visibles uniquement
  const genreCounts: Record<string, number> = {};
  const pageCounts: number[] = [];
  for (const b of visible) {
    if (b.books?.genre) genreCounts[b.books.genre] = (genreCounts[b.books.genre] || 0) + 1;
    if (b.books?.page_count > 0) pageCounts.push(b.books.page_count);
  }
  const topGenres = Object.entries(genreCounts)
    .sort((a, b) => b[1] - a[1])
    .slice(0, 5)
    .map(([g, c]) => `${g} (${c})`);
  const avgPages = pageCounts.length
    ? Math.round(pageCounts.reduce((a, b) => a + b, 0) / pageCounts.length)
    : null;

  // Liste d'exclusion : TOUTE la bibliothèque, tous statuts, cachés inclus.
  const exclusionSet = new Set<string>();
  for (const b of books) {
    if (!b.books?.title) continue;
    exclusionSet.add(
      `${b.books.title}${b.books.author ? ` de ${b.books.author}` : ""}`
    );
  }
  const exclusion = [...exclusionSet].slice(0, 200);

  let ctx = `Goûts de lecture de ${friendDisplayName} (uniquement les informations qu'il/elle partage avec ses amis) :\n\n`;
  if (topGenres.length) ctx += `Genres dominants : ${topGenres.join(", ")}\n`;
  if (avgPages) ctx += `Longueur moyenne des livres lus : ${avgPages} pages\n`;
  ctx += "\n";
  if (finished.length) {
    ctx += `Livres terminés (les notes ★ et ressentis sont ses évaluations publiques — signal n°1) :\n${finished.map(formatBook).join("\n")}\n\n`;
  }
  if (disliked.length) {
    ctx += `Livres qui lui ont DÉPLU (à éviter comme style) :\n${disliked.map(formatSimple).join("\n")}\n\n`;
  }
  if (reading.length) {
    ctx += `En cours de lecture :\n${reading.map(formatSimple).join("\n")}\n\n`;
  }
  if (abandonedList.length) {
    ctx += `Livres abandonnés (signal négatif) :\n${abandonedList.map(formatSimple).join("\n")}\n\n`;
  }
  if (exclusion.length) {
    ctx += `LIVRES À NE JAMAIS PROPOSER (déjà dans sa bibliothèque) :\n${exclusion.map((t) => `- ${t}`).join("\n")}\n`;
  }

  return ctx;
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

  const startedAt = Date.now();
  try {
    const body = await req.json();
    const { conversation_id, message, is_new_conversation } = body;
    const localeRaw = String(body.locale ?? "fr").toLowerCase().slice(0, 2);
    const locale = ["fr", "en", "es", "de", "it", "pt"].includes(localeRaw) ? localeRaw : "fr";
    const langName = ({ fr: "français", en: "anglais", es: "espagnol", de: "allemand", it: "italien", pt: "portugais (Brésil)" } as Record<string, string>)[locale];
    const systemPrompt = SYSTEM_PROMPT.replace("{{LANG}}", langName);

    if (!message || typeof message !== "string" || message.trim().length === 0) {
      return jsonResponse({ error: "Message requis" }, 400);
    }

    // ------------------------------------------------------------------
    // Vitesse : tout ce qui ne dépend pas d'une étape précédente part en
    // parallèle (quota, contexte lecteur, catalogue, historique). Avant, ces
    // ~12 requêtes s'enchaînaient une par une avant même d'appeler OpenAI.
    // ------------------------------------------------------------------
    const isNew = !!is_new_conversation;
    const startOfMonth = new Date();
    startOfMonth.setDate(1);
    startOfMonth.setHours(0, 0, 0, 0);

    const gatePromise = (async () => {
      const { data: profile } = await supabase
        .from("profiles")
        .select("is_premium")
        .eq("id", user.id)
        .single();
      const premium = profile?.is_premium === true;
      if (premium) return { isPremium: true, limitReached: false };
      const { data: convIds } = await supabase
        .from("ai_conversations")
        .select("id")
        .eq("user_id", user.id);
      const ids = (convIds ?? []).map((c: any) => c.id);
      if (!ids.length) return { isPremium: false, limitReached: false };
      const { count } = await supabase
        .from("ai_messages")
        .select("id", { count: "exact", head: true })
        .in("conversation_id", ids)
        .eq("role", "user")
        .gte("created_at", startOfMonth.toISOString());
      return { isPremium: false, limitReached: (count ?? 0) >= MAX_FREE_MONTHLY_MESSAGES };
    })();

    // Conversation existante : vérif d'appartenance + 19 derniers messages
    // (le message courant est ajouté localement, pas besoin de le relire).
    const existingPromise = isNew
      ? Promise.resolve({ ok: true, history: [] as any[] })
      : Promise.all([
          supabase
            .from("ai_conversations")
            .select("id")
            .eq("id", conversation_id)
            .eq("user_id", user.id)
            .maybeSingle(),
          supabase
            .from("ai_messages")
            .select("role, content")
            .eq("conversation_id", conversation_id)
            .order("created_at", { ascending: false })
            .limit(19),
        ]).then(([{ data: conv }, { data: hist }]) => ({
          ok: !!conv,
          history: hist ? [...hist].reverse() : [],
        }));

    const contextPromise = Promise.all([
      buildUserContext(supabase, user.id),
      buildPastRecommendations(supabase, user.id),
      fetchOwnedBooks(supabase, user.id),
      fetchPastRecs(supabase, user.id),
      fetchCatalogRows(supabase),
    ]);
    // Évite un rejet non géré si on sort plus tôt (quota atteint, 404).
    contextPromise.catch(() => {});
    existingPromise.catch(() => {});

    const gate = await gatePromise;
    const isPremium = gate.isPremium;
    if (gate.limitReached) {
      return jsonResponse(
        {
          error: "limit_reached",
          message:
            "Tu as atteint la limite de 3 messages ce mois-ci. Abonne-toi pour une utilisation illimitée !",
        },
        403
      );
    }

    let convId = conversation_id;
    let history: any[] = [];
    if (isNew) {
      const { data: conv, error: convError } = await supabase
        .from("ai_conversations")
        .insert({
          user_id: user.id,
          title: message.trim().substring(0, 80),
        })
        .select()
        .single();

      if (convError) throw convError;
      convId = conv.id;
    } else {
      const existing = await existingPromise;
      if (!existing.ok) {
        return jsonResponse({ error: "Conversation non trouvée" }, 404);
      }
      history = existing.history;
    }

    // Enregistré en parallèle de l'appel OpenAI ; attendu avant la réponse.
    // .then() lance la requête tout de suite (un builder supabase-js ne part
    // qu'au premier await/then).
    const userInsert = supabase.from("ai_messages").insert({
      conversation_id: convId,
      role: "user",
      content: message.trim(),
    }).then((r) => r);

    const [baseContext, legacyPastRecs, owned, pastRecs, catalogRows] = await contextPromise;
    // Livres à ne jamais reproposer : bibliothèque + déjà proposés par Muse.
    const known: OwnedBook[] = [...owned, ...pastRecs.excluded];
    const catalog = buildCatalogContext(catalogRows, known);
    const context = [baseContext, pastRecs.summary || legacyPastRecs, catalog]
      .filter(Boolean)
      .join("\n\n");
    history = [...history, { role: "user", content: message.trim() }];
    const tContext = Date.now() - startedAt;

    const messages = [
      { role: "system", content: systemPrompt },
      {
        role: "system",
        content: `Contexte du lecteur:\n${context}`,
      },
      ...(history ?? []).map((m: any) => ({
        role: m.role,
        content: m.content,
      })),
    ];

    const openaiResponse = await callOpenAIWithRetry(
      {
        model: MUSE_MODEL,
        messages,
        max_tokens: 800,
        temperature: 0.3,
        tools: [GIFT_TOOL],
        tool_choice: "auto",
        response_format: MUSE_RESPONSE_FORMAT,
      },
      OPENAI_API_KEY
    );

    if (!openaiResponse.ok) {
      const error = await openaiResponse.text();
      console.error(
        `OpenAI failed after retries: status=${openaiResponse.status} body=${error}`
      );
      return jsonResponse(
        { error: "Erreur du service IA", upstream_status: openaiResponse.status },
        502
      );
    }

    const openaiData = await openaiResponse.json();
    const tLlm = Date.now() - startedAt;
    const firstChoice = openaiData.choices?.[0]?.message;
    let assistantMessage = firstChoice?.content ?? "";

    // ------------------------------------------------------------------
    // Tour d'outil : suggestion cadeau (au plus UN aller-retour, pas de boucle)
    // ------------------------------------------------------------------
    const toolCall = firstChoice?.tool_calls?.[0];
    if (toolCall?.function?.name === "suggest_gift_books") {
      let args: Record<string, unknown> = {};
      try {
        args = JSON.parse(toolCall.function.arguments ?? "{}");
      } catch (_) {
        // arguments illisibles → traité comme ami introuvable
      }
      const friendName =
        typeof args.friend_name === "string" ? args.friend_name.trim() : "";
      const count = Math.min(Math.max(Number(args.count) || 3, 1), 5);

      let toolResult: Record<string, unknown> | null = null;
      let giftGranted = false;
      let deterministicReply: string | null = null;

      if (!friendName) {
        toolResult = {
          status: "not_found",
          instructions:
            "Aucun prénom exploitable. Demande à l'utilisateur à qui il veut offrir un livre.",
        };
      } else {
        const resolved = await resolveFriend(supabase, user.id, friendName);

        if (resolved.status === "ambiguous") {
          toolResult = {
            status: "ambiguous",
            candidates: resolved.candidates,
            instructions:
              "Plusieurs amis correspondent à ce prénom. Liste-les et demande à l'utilisateur de préciser lequel.",
          };
        } else if (resolved.status === "not_found") {
          toolResult = {
            status: "not_found",
            friend_name: friendName,
            instructions:
              "Cette personne n'est pas dans les amis ReadOn de l'utilisateur (ne spécule pas sur l'existence d'un compte). Propose-lui de vérifier le prénom, ou de te décrire directement les goûts de la personne pour que tu suggères des idées cadeaux.",
          };
        } else {
          // Ami résolu → quota AVANT l'appel OpenAI final (pattern ai-suggest-books)
          let limitReached = false;
          if (!isPremium) {
            const startOfMonth = new Date();
            startOfMonth.setDate(1);
            startOfMonth.setHours(0, 0, 0, 0);
            const { count: usageCount } = await supabase
              .from("ai_usage")
              .select("id", { count: "exact", head: true })
              .eq("user_id", user.id)
              .eq("feature", "gift_suggest")
              .gte("used_at", startOfMonth.toISOString());
            limitReached =
              (usageCount ?? 0) >= MAX_FREE_MONTHLY_GIFT_SUGGESTIONS;
          }

          if (limitReached) {
            // Message Muse normal (pas d'erreur HTTP : on ne casse pas le fil),
            // déterministe → pas de second appel OpenAI.
            deterministicReply =
              `Tu as déjà utilisé tes ${MAX_FREE_MONTHLY_GIFT_SUGGESTIONS} suggestions cadeaux gratuites ce mois-ci 🎁 ` +
              "Passe premium pour des idées cadeaux illimitées ! En attendant, tu peux me décrire les goûts de la personne et je te donnerai des pistes générales.";
          } else {
            const giftContext = await buildGiftContext(
              supabase,
              resolved.friend.id,
              resolved.friend.display_name
            );
            if (!giftContext) {
              toolResult = {
                status: "no_visible_data",
                friend_name: resolved.friend.display_name,
                instructions:
                  "Cet ami n'a aucune lecture visible ni note publique. Explique-le gentiment ; suggère de lui demander de rendre ses notes publiques dans ReadOn, ou de décrire ses goûts directement.",
              };
            } else {
              giftGranted = true;
              toolResult = {
                status: "ok",
                friend_name: resolved.friend.display_name,
                count,
                context: giftContext,
                instructions:
                  `Propose exactement ${count} idées de livres à OFFRIR à ${resolved.friend.display_name}, en te basant UNIQUEMENT sur ce contexte. ` +
                  `Pour chaque idée, une entrée dans "books" avec title, author, anchor_title (un livre de son contexte, ou "") et reason : une phrase chaleureuse expliquant le lien précis avec ses goûts (formulée comme un argument cadeau). ` +
                  "Ne propose JAMAIS un livre de la liste d'exclusion (il/elle l'a déjà). Ne propose que des livres qui existent réellement. " +
                  "Varie les auteurs. Termine par une phrase qui invite à demander d'autres idées si besoin.",
              };
            }
          }
        }
      }

      if (deterministicReply !== null) {
        assistantMessage = deterministicReply;
      } else if (toolResult) {
        const secondMessages = [
          ...messages,
          firstChoice,
          {
            role: "tool",
            tool_call_id: toolCall.id,
            content: JSON.stringify(toolResult),
          },
        ];

        const secondResponse = await callOpenAIWithRetry(
          {
            model: MUSE_MODEL,
            messages: secondMessages,
            max_tokens: 900,
            temperature: 0.5,
            response_format: MUSE_RESPONSE_FORMAT,
          },
          OPENAI_API_KEY
        );

        if (!secondResponse.ok) {
          const error = await secondResponse.text();
          console.error(
            `OpenAI (gift) failed after retries: status=${secondResponse.status} body=${error}`
          );
          return jsonResponse(
            { error: "Erreur du service IA", upstream_status: secondResponse.status },
            502
          );
        }

        const secondData = await secondResponse.json();
        assistantMessage = secondData.choices?.[0]?.message?.content ?? "";

        // Suggestion réellement servie → on consomme un crédit cadeau
        // (les tours ambiguous / not_found / no_visible_data ne comptent pas).
        if (giftGranted && assistantMessage) {
          await supabase.from("ai_usage").insert({
            user_id: user.id,
            feature: "gift_suggest",
          });
        }
      }
    }

    // Garde-fou anti-hallucination : chaque livre est vérifié (existence,
    // pas déjà connu du lecteur / déjà proposé) avant d'être enregistré et affiché.
    let metadata: Record<string, unknown> | null = null;
    let recBooks: MuseBook[] = [];
    if (assistantMessage) {
      const structured = parseMuseReply(assistantMessage);
      if (structured) {
        const fin = await finalizeStructured(structured, messages, locale, known, message);
        assistantMessage = fin.content;
        metadata = fin.metadata;
        recBooks = fin.books;
        // Métriques exploitables dans les logs Supabase (filtrer sur "muse_metrics").
        console.log(
          JSON.stringify({
            evt: "muse_metrics",
            ms: Date.now() - startedAt,
            model: openaiData.model ?? MUSE_MODEL,
            ctx_ms: tContext,
            llm_ms: tLlm,
            ...fin.stats,
          })
        );
      } else {
        // Réponse en texte libre (message déterministe, JSON illisible…) : filet historique.
        assistantMessage = await enforceRealBooks(assistantMessage, messages, locale, known, message);
      }
    }

    // Le message utilisateur doit être enregistré avant celui de Muse (ordre).
    const { error: userInsertError } = await userInsert;
    if (userInsertError) console.error("ai-chat user message insert:", userInsertError);

    const convTouch = supabase
      .from("ai_conversations")
      .update({ updated_at: new Date().toISOString() })
      .eq("id", convId)
      .then((r) => r);

    const { data: insertedMsg } = await supabase
      .from("ai_messages")
      .insert({
        conversation_id: convId,
        role: "assistant",
        content: assistantMessage,
        metadata,
      })
      .select("id")
      .single();

    // Trace des recommandations (anti-doublon + feedback) et ids renvoyés au client.
    if (insertedMsg?.id && recBooks.length) {
      const { data: recRows } = await supabase
        .from("muse_recommendations")
        .insert(
          recBooks.map((b) => ({
            user_id: user.id,
            conversation_id: convId,
            message_id: insertedMsg.id,
            title: b.title.slice(0, 300),
            author: b.author.slice(0, 300),
            google_id: b.google_id ?? null,
            cover_url: b.cover_url ?? null,
            reason: b.reason ? b.reason.slice(0, 600) : null,
          }))
        )
        .select("id");
      if (recRows && recRows.length === recBooks.length && metadata) {
        const withIds = recBooks.map((b, i) => ({ ...b, rec_id: recRows[i].id }));
        metadata = { ...metadata, books: withIds };
        await supabase.from("ai_messages").update({ metadata }).eq("id", insertedMsg.id);
      }
    }

    await convTouch;

    return jsonResponse({
      conversation_id: convId,
      message: assistantMessage,
      message_id: insertedMsg?.id ?? null,
      metadata,
    });
  } catch (error) {
    console.error("AI chat error:", error);
    return jsonResponse({ error: "Erreur interne" }, 500);
  }
});
