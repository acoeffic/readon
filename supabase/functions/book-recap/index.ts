// Fiche de fin de livre : le lecteur répond à 3 questions (texte ou voix) et
// Muse en tire une fiche, sans exiger de passages enregistrés.
//
// POST { action: "transcribe", audio_base64 }        → { text }
// POST { book_id, answers: [{ question, answer }] }  → { reading_sheet }
//
// Premium, avec une première fiche offerte. Suivi dans `ai_usage` :
// "book_recap" (fiches) et "recap_voice" (dictées). L'audio n'est pas conservé.

import { serve } from "https://deno.land/std@0.224.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.44.4";
import { AI_MODEL, openaiChat } from "../_shared/openai.ts";
import {
  buildSheet,
  buildSystemPrompt,
  hasEnoughMaterial,
  MAX_AUDIO_BYTES,
  parseAnswers,
} from "./logic.ts";

const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY")!;
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const OPENAI_API_KEY = Deno.env.get("OPENAI_API_KEY");

const FREE_RECAPS = 1;
const MAX_DAILY_TRANSCRIPTIONS = 20;
const MAX_CAPTURE_CHARS = 12000;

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

  const countUsage = async (feature: string, since?: string) => {
    let query = supabase
      .from("ai_usage")
      .select("id", { count: "exact", head: true })
      .eq("user_id", user.id)
      .eq("feature", feature);
    if (since) query = query.gte("used_at", since);
    const { count, error } = await query;
    if (error) throw error;
    return count ?? 0;
  };
  const recordUsage = async (feature: string) => {
    const { error } = await supabase.from("ai_usage").insert({ user_id: user.id, feature });
    if (error) console.error("ai_usage insert error:", error);
  };

  try {
    const body = await req.json();

    // --- Premium, ou première fiche offerte ---
    const { data: profile } = await supabase
      .from("profiles")
      .select("is_premium")
      .eq("id", user.id)
      .single();
    if (profile?.is_premium !== true && await countUsage("book_recap") >= FREE_RECAPS) {
      return jsonResponse({
        error: "premium_required",
        message: "Ta première fiche était offerte. Les suivantes font partie de Premium.",
      }, 403);
    }

    // --- Dictée d'une réponse ---
    if (body.action === "transcribe") {
      const base64 = body.audio_base64;
      if (typeof base64 !== "string" || !base64) {
        return jsonResponse({ error: "audio_base64 requis" }, 400);
      }
      if (base64.length > MAX_AUDIO_BYTES * 4 / 3 + 4) {
        return jsonResponse({ error: "Enregistrement trop long" }, 413);
      }
      const dayAgo = new Date(Date.now() - 24 * 3600 * 1000).toISOString();
      if (await countUsage("recap_voice", dayAgo) >= MAX_DAILY_TRANSCRIPTIONS) {
        return jsonResponse({ error: "limit_reached" }, 429);
      }

      let audio: Uint8Array;
      try {
        audio = Uint8Array.from(atob(base64), (c) => c.charCodeAt(0));
      } catch {
        return jsonResponse({ error: "audio_base64 invalide" }, 400);
      }
      const form = new FormData();
      form.append("file", new Blob([audio.buffer as ArrayBuffer], { type: "audio/mp4" }), "answer.m4a");
      form.append("model", "whisper-1");
      const res = await fetch("https://api.openai.com/v1/audio/transcriptions", {
        method: "POST",
        headers: { Authorization: `Bearer ${OPENAI_API_KEY}` },
        body: form,
      });
      if (!res.ok) {
        console.error("Whisper error:", res.status, await res.text());
        return jsonResponse({ error: "Erreur du service de transcription" }, 502);
      }
      await recordUsage("recap_voice");
      return jsonResponse({ text: ((await res.json()).text ?? "").trim() });
    }

    // --- Fiche ---
    const bookId = Number(body.book_id);
    if (!Number.isSafeInteger(bookId) || bookId <= 0) {
      return jsonResponse({ error: "book_id invalide" }, 400);
    }
    const answers = parseAnswers(body.answers);
    if (!hasEnoughMaterial(answers)) {
      return jsonResponse({ error: "not_enough_answers" }, 400);
    }

    const { data: userBook } = await supabase
      .from("user_books")
      .select("status")
      .eq("user_id", user.id)
      .eq("book_id", bookId)
      .maybeSingle();
    if (!userBook) {
      return jsonResponse({ error: "Livre non trouvé dans votre bibliothèque" }, 404);
    }

    const { data: book } = await supabase
      .from("books")
      .select("title, author")
      .eq("id", bookId)
      .single();
    if (!book) return jsonResponse({ error: "Livre non trouvé" }, 404);

    // Passages et notes éventuels : un plus, jamais une condition.
    const { data: rows, error: annotationsError } = await supabase
      .from("annotations")
      .select("content, page_number, type, note")
      .eq("user_id", user.id)
      .eq("book_id", String(bookId))
      .order("page_number", { ascending: true, nullsFirst: false })
      .limit(60);
    if (annotationsError) console.error("Annotations fetch error:", annotationsError);
    const captures = (rows ?? []).filter((a) => (a.content ?? "").trim());
    const isPassage = (type: string | null) => type === "photo" || type === "kindle";
    const passages = captures.filter((a) => isPassage(a.type));

    const capturesBlock = captures
      .map((a) => {
        const page = a.page_number ? ` p. ${a.page_number}` : "";
        const note = a.note?.trim() ? `\nNote du lecteur : ${a.note.trim().slice(0, 700)}` : "";
        return `[${isPassage(a.type) ? "PASSAGE" : "NOTE DU LECTEUR"}${page}]\n${
          a.content.trim().slice(0, 700)
        }${note}`;
      })
      .join("\n\n")
      .slice(0, MAX_CAPTURE_CHARS);
    const userMessage = `=== RÉPONSES DU LECTEUR ===\n${
      answers.map((a) => `Question : ${a.question}\nRéponse : ${a.answer}`).join("\n\n")
    }${capturesBlock ? `\n\n=== CAPTURES PENDANT LA LECTURE ===\n${capturesBlock}` : ""}`;

    const aiResponse = await openaiChat(OPENAI_API_KEY, {
      model: AI_MODEL,
      max_tokens: 2000,
      temperature: 0.3,
      response_format: { type: "json_object" },
      messages: [
        { role: "system", content: buildSystemPrompt(book.title, book.author, passages.length > 0) },
        { role: "user", content: userMessage },
      ],
    }, { fn: "book-recap" });
    if (!aiResponse.ok) {
      console.error("OpenAI error:", aiResponse.status, await aiResponse.text());
      return jsonResponse({ error: "Erreur du service IA" }, 502);
    }

    let raw: unknown = null;
    try {
      raw = JSON.parse((await aiResponse.json()).choices?.[0]?.message?.content ?? "");
    } catch {
      // traité juste en dessous : fiche inutilisable
    }
    const sheet = buildSheet(raw, answers, passages.map((a) => a.content), captures.length);
    if (!sheet) {
      console.error("book-recap: réponse IA inutilisable");
      return jsonResponse({ error: "Réponse IA invalide" }, 502);
    }

    const { error: saveError } = await supabase
      .from("user_books")
      .update({ reading_sheet: sheet, reading_sheet_generated_at: new Date().toISOString() })
      .eq("user_id", user.id)
      .eq("book_id", bookId);
    if (saveError) {
      // Non enregistrée = non décomptée : la fiche offerte n'est pas perdue.
      console.error("Save error:", saveError);
      return jsonResponse({ error: "Erreur d'enregistrement" }, 500);
    }
    await recordUsage("book_recap");

    return jsonResponse({ reading_sheet: sheet });
  } catch (error) {
    console.error("book-recap error:", error);
    return jsonResponse({ error: "Erreur interne" }, 500);
  }
});
