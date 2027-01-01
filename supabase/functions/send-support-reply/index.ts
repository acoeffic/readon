// supabase/functions/send-support-reply/index.ts
//
// Réponse support envoyée par Resend depuis « LexDay <hello@lexday.fr> »
// (répondre à un feedback in-app, à un avis, etc.).
//
// Réservée à l'équipe : aucun appel depuis l'app. Même modèle d'auth que
// send-feedback-email : verify_jwt = false côté gateway, Bearer
// service_role vérifié dans le code. On l'appelle depuis SQL :
//
//   select net.http_post(
//     url := 'https://nzbhmshkcwudzydeahrq.supabase.co/functions/v1/send-support-reply',
//     headers := jsonb_build_object('Content-Type','application/json',
//       'Authorization','Bearer ' || (select decrypted_secret from vault.decrypted_secrets where name='service_role_key')),
//     body := jsonb_build_object('to','x@y.fr','subject','…','text','…'));
//
// La réponse du lecteur arrive chez l'admin (reply_to), qui reçoit aussi
// une copie cachée de chaque envoi.

import { serve } from "https://deno.land/std@0.168.0/http/server.ts";

const SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
const ADMIN_EMAIL = Deno.env.get("MODERATION_ADMIN_EMAIL") ??
  "a.coeffic@gmail.com";

function timingSafeEqual(a: string, b: string): boolean {
  if (a.length !== b.length) return false;
  let mismatch = 0;
  for (let i = 0; i < a.length; i++) {
    mismatch |= a.charCodeAt(i) ^ b.charCodeAt(i);
  }
  return mismatch === 0;
}

function isAuthorized(req: Request): boolean {
  if (!SERVICE_ROLE_KEY) return false;
  const token = (req.headers.get("authorization") ?? "").replace(
    /^Bearer\s+/i,
    "",
  );
  return token.length > 0 && timingSafeEqual(token, SERVICE_ROLE_KEY);
}

const EMAIL_RE = /^[^\s@<>,]+@[^\s@<>,]+\.[^\s@<>,]+$/;

interface SupportReplyPayload {
  to: string;
  subject: string;
  text: string;
  reply_to?: string | null;
}

serve(async (req) => {
  if (req.method !== "POST") {
    return new Response("Method not allowed", { status: 405 });
  }
  if (!isAuthorized(req)) {
    return new Response("Unauthorized", { status: 401 });
  }

  try {
    const payload = (await req.json()) as SupportReplyPayload;
    const to = (payload.to ?? "").trim();
    const subject = (payload.subject ?? "").trim();
    const text = payload.text ?? "";
    const replyTo = (payload.reply_to ?? ADMIN_EMAIL).trim();

    if (!EMAIL_RE.test(to)) {
      return new Response("Invalid 'to'", { status: 400 });
    }
    if (!subject || subject.length > 200) {
      return new Response("Invalid 'subject'", { status: 400 });
    }
    if (!text.trim() || text.length > 10000) {
      return new Response("Invalid 'text'", { status: 400 });
    }
    if (!EMAIL_RE.test(replyTo)) {
      return new Response("Invalid 'reply_to'", { status: 400 });
    }

    const resendRes = await fetch("https://api.resend.com/emails", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        Authorization: `Bearer ${Deno.env.get("RESEND_API_KEY")}`,
      },
      body: JSON.stringify({
        from: "LexDay <hello@lexday.fr>",
        to,
        bcc: ADMIN_EMAIL,
        reply_to: replyTo,
        subject,
        text,
      }),
    });

    const body = await resendRes.text();
    if (!resendRes.ok) {
      console.error(`Resend error: ${body}`);
      return new Response(`Resend error: ${body}`, { status: 502 });
    }
    return new Response(body, {
      status: 200,
      headers: { "Content-Type": "application/json" },
    });
  } catch (e) {
    console.error(e);
    return new Response(String(e), { status: 500 });
  }
});
