// Appels Chat Completions OpenAI partagés par les Edge Functions IA.
//
// gpt-4o, gpt-4o-mini et gpt-4.1 quittent l'API OpenAI le 14/01/2027.
// OpenAI recommande gpt-6-luna à leur place (texte + images, moins cher que
// gpt-4o-mini). Les modèles se changent sans redéployer, via les secrets
// (Dashboard → Edge Functions → Secrets) :
//   AI_MODEL           modèle des tâches courantes (défaut gpt-6-luna)
//   AI_QUALITY_MODEL   modèle des recos de livres (défaut gpt-6.1-terra, comme Muse)
//   AI_REASONING_EFFORT  réflexion des modèles gpt-5+ (défaut "none" : le plus rapide)
//   AI_FALLBACK_MODEL  modèle de secours si le principal est refusé (400/404).
//                      Défaut gpt-4o-mini, utile seulement jusqu'au 14/01/2027.

export const AI_MODEL = Deno.env.get("AI_MODEL") ?? "gpt-6-luna";
export const AI_QUALITY_MODEL = Deno.env.get("AI_QUALITY_MODEL") ?? "gpt-6.1-terra";
const AI_FALLBACK_MODEL = Deno.env.get("AI_FALLBACK_MODEL") ?? "gpt-4o-mini";
const AI_REASONING_EFFORT = Deno.env.get("AI_REASONING_EFFORT") ?? "none";

const CHAT_URL = "https://api.openai.com/v1/chat/completions";

// deno-lint-ignore no-explicit-any
type ChatPayload = Record<string, any> & { model: string };

/**
 * Adapte les paramètres au modèle : les modèles gpt-5 et suivants refusent
 * `max_tokens` (remplacé par `max_completion_tokens`) et `temperature`, et
 * réfléchissent par défaut (lent) sauf `reasoning_effort: "none"`.
 */
export function chatBody(payload: ChatPayload): ChatPayload {
  if (/^gpt-(3|4)/.test(payload.model)) return payload;
  const { max_tokens, temperature: _t, top_p: _p, ...rest } = payload;
  const out: ChatPayload = { ...rest };
  if (max_tokens && !out.max_completion_tokens) out.max_completion_tokens = max_tokens;
  if (!out.reasoning_effort) out.reasoning_effort = AI_REASONING_EFFORT;
  return out;
}

/**
 * POST /v1/chat/completions avec le payload adapté au modèle. Si OpenAI
 * refuse le modèle ou un paramètre (400/404), retente une fois avec
 * AI_FALLBACK_MODEL pour ne pas casser la fonctionnalité, et le trace
 * (`ai_model_fallback` dans les logs). Renvoie la Response brute : chaque
 * fonction garde sa propre gestion d'erreurs et de retries.
 */
export async function openaiChat(
  apiKey: string,
  payload: ChatPayload,
  opts: { signal?: AbortSignal; fn?: string } = {},
): Promise<Response> {
  const post = (p: ChatPayload) =>
    fetch(CHAT_URL, {
      method: "POST",
      signal: opts.signal,
      headers: {
        Authorization: `Bearer ${apiKey}`,
        "Content-Type": "application/json",
      },
      body: JSON.stringify(chatBody(p)),
    });

  const res = await post(payload);
  if (
    (res.status === 400 || res.status === 404) &&
    AI_FALLBACK_MODEL &&
    payload.model !== AI_FALLBACK_MODEL
  ) {
    const body = await res.clone().text();
    console.warn(
      JSON.stringify({
        evt: "ai_model_fallback",
        fn: opts.fn ?? null,
        from: payload.model,
        to: AI_FALLBACK_MODEL,
        status: res.status,
        body: body.slice(0, 300),
      }),
    );
    try {
      const fb = await post({ ...payload, model: AI_FALLBACK_MODEL });
      if (fb.ok) return fb;
    } catch (_) {
      // on renvoie l'erreur d'origine, plus parlante
    }
  }
  return res;
}
