// « Où j'en étais ? » : rappelle l'histoire et les personnages jusqu'à la page
// du lecteur, sans la suite.
//
// POST { book_id, page, total_pages?, lang? }
//   → { status: "ready", events, characters }
//   → { status: "unknown" }    livre, ou passage, pas assez connu (non décompté)
//   → { status: "too_early" }  rien d'utile avant cette page (non décompté)
//
// Premium, avec FREE_RECALLS rappels offerts (table story_recalls). Le déroulé
// complet reste côté serveur (book_story_maps) : le client ne reçoit que ce
// qui précède la page.

import { serve } from "https://deno.land/std@0.224.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.44.4";
import { AI_QUALITY_MODEL } from "../_shared/openai.ts";
import { buildPrompt, LANGS, parseMap, readResponse, recallUpTo, type StoryMap } from "./logic.ts";

const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY")!;
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const OPENAI_API_KEY = Deno.env.get("OPENAI_API_KEY");

/** Même valeur que `FeatureFlags.maxFreeStoryRecalls` côté app. */
const FREE_RECALLS = 2;
/** Recherches web par personne et par jour (un livre déjà connu n'en coûte pas). */
const MAX_DAILY_BUILDS = 10;
/** Un livre inconnu est retenté plus tard : des résumés paraissent après sa sortie. */
const RETRY_UNKNOWN_DAYS = 30;
const AI_TIMEOUT_MS = 110_000;

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
};

function jsonResponse(body: Record<string, unknown>, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "POST") return jsonResponse({ error: "Method not allowed" }, 405);
  if (!OPENAI_API_KEY) return jsonResponse({ error: "OPENAI_API_KEY non configurée" }, 500);

  const authHeader = req.headers.get("authorization");
  if (!authHeader) return jsonResponse({ error: "Non autorisé" }, 401);
  const { data: { user } } = await createClient(SUPABASE_URL, SUPABASE_ANON_KEY, {
    global: { headers: { Authorization: authHeader } },
  }).auth.getUser();
  if (!user) return jsonResponse({ error: "Non autorisé" }, 401);

  const supabase = createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY);

  try {
    const body = await req.json();
    const bookId = Number(body.book_id);
    const page = Number(body.page);
    if (!Number.isInteger(bookId) || !Number.isInteger(page) || page < 1) {
      return jsonResponse({ error: "book_id et page requis" }, 400);
    }
    const lang = typeof body.lang === "string" && Object.hasOwn(LANGS, body.lang) ? body.lang : "fr";

    // --- Livre de la bibliothèque du lecteur ---
    const { data: userBook, error: userBookError } = await supabase
      .from("user_books")
      .select("status")
      .eq("user_id", user.id)
      .eq("book_id", bookId)
      .maybeSingle();
    if (userBookError) throw userBookError;
    if (!userBook) {
      return jsonResponse({ error: "Livre non trouvé dans votre bibliothèque" }, 404);
    }
    const { data: book, error: bookError } = await supabase
      .from("books")
      .select("title, author, description, page_count")
      .eq("id", bookId)
      .single();
    if (bookError) throw bookError;
    const pages = book.page_count > 0 ? book.page_count : Number(body.total_pages);
    if (!Number.isInteger(pages) || pages < 1 || page > pages) {
      return jsonResponse({ error: "invalid_page" }, 400);
    }

    // --- Premium, rappel déjà obtenu pour cette page, ou rappel offert ---
    const [{ data: profile }, { data: recalls, error: recallsError }] = await Promise.all([
      supabase.from("profiles").select("is_premium").eq("id", user.id).single(),
      supabase.from("story_recalls").select("book_id, page").eq("user_id", user.id),
    ]);
    if (recallsError) throw recallsError;
    const alreadyHad = recalls.some((r) => r.book_id === bookId && r.page === page);
    if (profile?.is_premium !== true && !alreadyHad && recalls.length >= FREE_RECALLS) {
      return jsonResponse({
        error: "premium_required",
        message: "Tes rappels offerts sont utilisés. Les suivants font partie de Premium.",
      }, 403);
    }

    // --- Déroulé du livre, en cache ou recherché une fois pour tous ---
    const { data: cached, error: cacheError } = await supabase
      .from("book_story_maps")
      .select("status, map, created_at")
      .eq("book_id", bookId)
      .eq("lang", lang)
      .maybeSingle();
    if (cacheError) throw cacheError;

    let map: StoryMap | null = cached?.status === "ready" ? cached.map : null;
    const recentlyUnknown = cached?.status === "unknown" &&
      Date.now() - Date.parse(cached.created_at) < RETRY_UNKNOWN_DAYS * 86_400_000;

    if (!map && !recentlyUnknown) {
      const dayAgo = new Date(Date.now() - 86_400_000).toISOString();
      const { count, error: countError } = await supabase
        .from("ai_usage")
        .select("id", { count: "exact", head: true })
        .eq("user_id", user.id)
        .eq("feature", "story_map")
        .gte("used_at", dayAgo);
      if (countError) throw countError;
      if ((count ?? 0) >= MAX_DAILY_BUILDS) return jsonResponse({ error: "limit_reached" }, 429);
      // Compté avant l'appel : des demandes relancées en boucle coûtent aussi.
      const { error: usageError } = await supabase
        .from("ai_usage")
        .insert({ user_id: user.id, feature: "story_map" });
      if (usageError) throw usageError;

      const aiResponse = await fetch("https://api.openai.com/v1/responses", {
        method: "POST",
        signal: AbortSignal.timeout(AI_TIMEOUT_MS),
        headers: {
          Authorization: `Bearer ${OPENAI_API_KEY}`,
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          model: AI_QUALITY_MODEL,
          input: buildPrompt({ ...book, pages }, lang),
          tools: [{ type: "web_search" }],
          tool_choice: "required",
          max_output_tokens: 8000,
          store: false,
        }),
      });
      if (!aiResponse.ok) {
        console.error("OpenAI error:", aiResponse.status, await aiResponse.text());
        return jsonResponse({ error: "Erreur du service IA" }, 502);
      }
      const data = await aiResponse.json();
      if (data.status !== "completed") {
        // Réponse tronquée : ce n'est pas un livre inconnu, on ne la retient pas.
        console.error("story-recall: réponse incomplète", data.incomplete_details);
        return jsonResponse({ error: "Réponse IA incomplète" }, 502);
      }
      const { text, searched } = readResponse(data);
      if (!searched) {
        // De mémoire seule, le modèle se trompe : ni réponse ni mise en cache.
        console.error("story-recall: aucune recherche web");
        return jsonResponse({ error: "Recherche indisponible" }, 502);
      }
      map = parseMap(text);
      console.log(JSON.stringify({ evt: "story_map", book_id: bookId, lang, ready: !!map }));

      const { error: saveError } = await supabase.from("book_story_maps").upsert({
        book_id: bookId,
        lang,
        status: map ? "ready" : "unknown",
        map,
        model: AI_QUALITY_MODEL,
        created_at: new Date().toISOString(),
      });
      if (saveError) console.error("book_story_maps upsert error:", saveError);
    }

    if (!map) return jsonResponse({ status: "unknown" });
    const recall = recallUpTo(map, page, pages);
    if (recall === "gap") return jsonResponse({ status: "unknown" });
    if (recall === "too_early") return jsonResponse({ status: "too_early" });

    if (!alreadyHad) {
      const { error } = await supabase
        .from("story_recalls")
        .upsert({ user_id: user.id, book_id: bookId, page }, { ignoreDuplicates: true });
      if (error) throw error;
    }
    return jsonResponse({ status: "ready", ...recall });
  } catch (error) {
    console.error("story-recall error:", error);
    return jsonResponse({ error: "Erreur interne" }, 500);
  }
});
