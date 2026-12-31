import { serve } from "https://deno.land/std@0.224.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.44.4";
import { AI_MODEL, openaiChat } from "../_shared/openai.ts";

const SUPABASE_URL = Deno.env.get("SUPABASE_URL");
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
const OPENAI_API_KEY = Deno.env.get("OPENAI_API_KEY");

if (!SUPABASE_URL || !SUPABASE_SERVICE_ROLE_KEY) {
  throw new Error("Missing SUPABASE_URL or SUPABASE_SERVICE_ROLE_KEY");
}

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
};

const MODERATION_PROMPT = `Tu es modérateur pour une app de lecture sociale. Réponds uniquement APPROVE ou REJECT.
REJECT si: spam, insulte, harcèlement, contenu adulte, publicité, attaque personnelle.
APPROVE si: encouragement, discussion sur les livres, conversation amicale, emojis.
Sois indulgent : c'est une communauté bienveillante de lecteurs. La plupart des commentaires doivent être approuvés.
Les commentaires en toute langue sont acceptables (français, anglais, espagnol, etc.).`;

function jsonResponse(body: Record<string, unknown>, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

// Appelée uniquement par les triggers SQL `trigger_moderate_comment` et
// `trigger_moderate_group_message`, qui présentent la clé service_role (Vault) en Bearer. Comparer présence d'un
// header ne suffit pas : la clé anon de l'app en fournit un. On exige donc
// le service_role exact. Avec `verify_jwt = false` (config.toml), c'est ce
// check qui protège la fonction.
function timingSafeEqual(a: string, b: string): boolean {
  if (a.length !== b.length) return false;
  let mismatch = 0;
  for (let i = 0; i < a.length; i++) {
    mismatch |= a.charCodeAt(i) ^ b.charCodeAt(i);
  }
  return mismatch === 0;
}

function isServiceRole(req: Request): boolean {
  const token = (req.headers.get("authorization") ?? "").replace(
    /^Bearer\s+/i,
    "",
  );
  return token.length > 0 &&
    timingSafeEqual(token, SUPABASE_SERVICE_ROLE_KEY!);
}

serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  if (req.method !== "POST") {
    return jsonResponse({ error: "Method not allowed" }, 405);
  }

  if (!isServiceRole(req)) {
    return jsonResponse({ error: "Non autorisé" }, 401);
  }

  const supabase = createClient(SUPABASE_URL!, SUPABASE_SERVICE_ROLE_KEY!, {
    global: { fetch },
  });

  try {
    const { comment_id, content, target } = await req.json();
    // Commentaires du feed par défaut, messages des clubs sur demande.
    const table = target === "group_message" ? "group_messages" : "comments";

    if (!comment_id || !content) {
      return jsonResponse({ error: "comment_id and content required" }, 400);
    }

    // Graceful degradation: auto-approve if no OpenAI key
    if (!OPENAI_API_KEY) {
      console.warn("OPENAI_API_KEY not set, auto-approving comment");
      await supabase
        .from(table)
        .update({ status: "approved" })
        .eq("id", comment_id);
      return jsonResponse({ status: "approved", reason: "auto-approved" });
    }

    const openaiResponse = await openaiChat(OPENAI_API_KEY!, {
          model: AI_MODEL,
          messages: [
            { role: "system", content: MODERATION_PROMPT },
            {
              role: "user",
              content: `Commentaire: ${content}`,
            },
          ],
          max_tokens: 50,
          temperature: 0,
        }, { fn: "moderate-comment" });

    if (!openaiResponse.ok) {
      console.error("OpenAI error:", await openaiResponse.text());
      // Auto-approve on AI failure to not block user experience
      await supabase
        .from(table)
        .update({ status: "approved" })
        .eq("id", comment_id);
      return jsonResponse({ status: "approved", reason: "auto-approved (AI error)" });
    }

    const data = await openaiResponse.json();
    const aiResponse = (data.choices?.[0]?.message?.content ?? "").trim().toUpperCase();

    const newStatus = aiResponse.startsWith("REJECT") ? "rejected" : "approved";

    await supabase
      .from(table)
      .update({ status: newStatus })
      .eq("id", comment_id);

    return jsonResponse({ status: newStatus });
  } catch (error) {
    console.error("Moderation error:", error);
    return jsonResponse({ error: "Internal server error" }, 500);
  }
});
