import { serve } from "https://deno.land/std@0.224.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.44.4";

// Récompense un parrainage via un *promotional entitlement* RevenueCat, puis
// marque le parrainage comme récompensé.
//
// Appelée par le trigger SQL `trg_referral_reward_on_session` (service_role
// en Bearer) quand le filleul termine sa première session de lecture.
//
// Règles (09/11/2026) :
//  - Filleul : 14 jours à partir de max(maintenant, premium_until actuel).
//  - Parrain : 14 jours, CUMULÉS sur son premium_until actuel (avant, un 2e
//    parrainage rapproché ne rajoutait que la différence), plus un bonus aux
//    paliers : 3e filleul récompensé → +30 j, 5e → +90 j.
//  - Idempotence : le parrainage est « réclamé » atomiquement (pending →
//    rewarded) AVANT les grants. Deux exécutions concurrentes ne peuvent donc
//    pas récompenser deux fois, même si les jours se cumulent.
//
// 14/11/2026 : si RevenueCat échoue pour le FILLEUL (premier grant), le
// parrainage repasse en `pending` — sinon il restait `rewarded` sans que
// personne n'ait rien reçu, et le trigger ne retentait jamais. Il sera
// retenté à la prochaine session terminée du filleul. Si seul le PARRAIN
// échoue (après un retry), on ne revient PAS en arrière : le filleul a déjà
// ses jours et un retry les cumulerait une 2e fois ; l'échec est loggué.
//
// 23/12/2026 : RevenueCat répond 404 si la personne n'y existe pas encore
// (parrain qui n'a pas ouvert une version récente de l'app). On crée le client
// avant le grant. `referrer_granted_at` trace le versement au parrain : tant
// qu'il est vide, `{ "retry_referrer_referral_id": <id> }` peut le retenter.

const SUPABASE_URL = Deno.env.get("SUPABASE_URL");
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
const RC_SECRET = Deno.env.get("REVENUECAT_SECRET_API_KEY");
// Identifiant de l'entitlement RevenueCat qui débloque le premium.
const RC_ENTITLEMENT = Deno.env.get("REVENUECAT_ENTITLEMENT_ID") ?? "premium";
const REWARD_DAYS = Number(Deno.env.get("REFERRAL_REWARD_DAYS") ?? "14");
const BONUS_DAYS_AT_3 = Number(Deno.env.get("REFERRAL_BONUS_DAYS_3") ?? "30");
const BONUS_DAYS_AT_5 = Number(Deno.env.get("REFERRAL_BONUS_DAYS_5") ?? "90");

const DAY_MS = 86400000;

if (!SUPABASE_URL || !SUPABASE_SERVICE_ROLE_KEY) {
  throw new Error("Missing SUPABASE_URL or SUPABASE_SERVICE_ROLE_KEY");
}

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

function timingSafeEqual(a: string, b: string): boolean {
  if (a.length !== b.length) return false;
  let mismatch = 0;
  for (let i = 0; i < a.length; i++) mismatch |= a.charCodeAt(i) ^ b.charCodeAt(i);
  return mismatch === 0;
}

/** Crée le client RevenueCat s'il n'existe pas (GET = « get or create »). */
async function ensureCustomer(appUserId: string): Promise<void> {
  const res = await fetch(
    `https://api.revenuecat.com/v1/subscribers/${encodeURIComponent(appUserId)}`,
    { headers: { Authorization: `Bearer ${RC_SECRET}` } },
  );
  if (!res.ok) {
    console.error(`RevenueCat get-or-create failed for ${appUserId}: ${res.status} ${await res.text()}`);
  } else {
    await res.body?.cancel();
  }
}

/** Accorde un entitlement promo à `appUserId` jusqu'à `endTimeMs`. */
async function grantPromo(appUserId: string, endTimeMs: number): Promise<boolean> {
  if (!RC_SECRET) {
    console.error("REVENUECAT_SECRET_API_KEY manquante");
    return false;
  }
  await ensureCustomer(appUserId);
  const url =
    `https://api.revenuecat.com/v1/subscribers/${encodeURIComponent(appUserId)}` +
    `/entitlements/${encodeURIComponent(RC_ENTITLEMENT)}/promotional`;
  const res = await fetch(url, {
    method: "POST",
    headers: {
      Authorization: `Bearer ${RC_SECRET}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({ end_time_ms: endTimeMs }),
  });
  if (!res.ok) {
    console.error(
      `RevenueCat grant failed for ${appUserId} (entitlement "${RC_ENTITLEMENT}"): ${res.status} ${await res.text()}`,
    );
    return false;
  }
  return true;
}

serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (req.method !== "POST") {
    return jsonResponse({ error: "Method not allowed" }, 405);
  }

  // Réservé au trigger interne (service_role en Bearer).
  const token = (req.headers.get("authorization") ?? "").replace(/^Bearer\s+/i, "");
  if (!token || !timingSafeEqual(token, SUPABASE_SERVICE_ROLE_KEY!)) {
    return jsonResponse({ error: "Non autorisé" }, 401);
  }

  const supabase = createClient(SUPABASE_URL!, SUPABASE_SERVICE_ROLE_KEY!, {
    global: { fetch },
  });

  /** premium_until courant (ms) du profil, 0 si absent ou passé. */
  async function premiumUntilMs(uid: string): Promise<number> {
    const { data: p } = await supabase
      .from("profiles")
      .select("premium_until")
      .eq("id", uid)
      .maybeSingle();
    const t = p?.premium_until ? new Date(p.premium_until).getTime() : 0;
    return Number.isFinite(t) ? t : 0;
  }

  /** Accorde `days` jours EN PLUS du premium actuel, et miroite le profil. */
  async function extendPremium(uid: string, days: number): Promise<{ ok: boolean; untilMs: number }> {
    const base = Math.max(Date.now(), await premiumUntilMs(uid));
    const untilMs = base + days * DAY_MS;
    const ok = await grantPromo(uid, untilMs);
    if (ok) {
      await supabase
        .from("profiles")
        .update({ is_premium: true, premium_until: new Date(untilMs).toISOString() })
        .eq("id", uid);
    }
    return { ok, untilMs };
  }

  /** Rang du parrainage chez son parrain, et bonus de palier associé. */
  async function rankAndBonus(referral: { id: number; referrer_id: string }) {
    // Rang de CE parrainage parmi les récompensés du parrain, ordonnés par
    // (rewarded_at, id) : déterministe même si deux réclamations du même
    // parrain s'exécutent en parallèle (un simple count les verrait toutes
    // deux au même rang et sauterait ou doublerait un palier).
    const { data: rewardedRows } = await supabase
      .from("referrals")
      .select("id")
      .eq("referrer_id", referral.referrer_id)
      .eq("status", "rewarded")
      .order("rewarded_at", { ascending: true })
      .order("id", { ascending: true });
    const position = (rewardedRows ?? []).findIndex(
      (r: { id: unknown }) => r.id === referral.id,
    );
    const rewardedCount = position >= 0 ? position + 1 : (rewardedRows?.length ?? 1);

    // `===` et non `>=` : chaque palier ne se déclenche qu'une fois.
    let bonusDays = 0;
    if (rewardedCount === 3) bonusDays = BONUS_DAYS_AT_3;
    else if (rewardedCount === 5) bonusDays = BONUS_DAYS_AT_5;
    return { rewardedCount, bonusDays };
  }

  /** Verse ses jours au parrain (un retry) et trace le versement. */
  async function grantReferrer(referral: { id: number; referrer_id: string }, days: number) {
    let result = await extendPremium(referral.referrer_id, days);
    if (!result.ok) result = await extendPremium(referral.referrer_id, days);
    if (result.ok) {
      const { error } = await supabase
        .from("referrals")
        .update({ referrer_granted_at: new Date().toISOString() })
        .eq("id", referral.id);
      if (error) console.error("referrer_granted_at error:", error);
    } else {
      console.error(
        `REFERRER GRANT FAILED — referral ${referral.id}, parrain ${referral.referrer_id}, ${days} j à accorder (retry_referrer_referral_id)`,
      );
    }
    return result;
  }

  // Parrainage réclamé, et indicateur « le filleul a déjà reçu ses jours »
  // (dernier point où l'on peut encore annuler la réclamation sans risque).
  let claimedId: number | null = null;
  let referredGranted = false;

  /** Rend le parrainage réclamable à nouveau (aucun jour n'a été accordé). */
  async function releaseClaim() {
    if (claimedId == null || referredGranted) return;
    const { error } = await supabase
      .from("referrals")
      .update({ status: "pending", rewarded_at: null })
      .eq("id", claimedId)
      .eq("status", "rewarded");
    if (error) console.error("releaseClaim error:", error);
  }

  try {
    const { referred_id, retry_referrer_referral_id } = await req.json();

    // Rattrapage : parrain jamais servi alors que le filleul l'a été. La
    // réclamation (NULL → maintenant) est atomique, donc un seul versement.
    if (retry_referrer_referral_id) {
      const { data: missed, error: missedError } = await supabase
        .from("referrals")
        .update({ referrer_granted_at: new Date().toISOString() })
        .eq("id", retry_referrer_referral_id)
        .eq("status", "rewarded")
        .is("referrer_granted_at", null)
        .select("id, referrer_id")
        .maybeSingle();
      if (missedError) throw missedError;
      if (!missed) return jsonResponse({ skipped: true, reason: "nothing_to_retry" });

      const { bonusDays } = await rankAndBonus(missed);
      const result = await grantReferrer(missed, REWARD_DAYS + bonusDays);
      if (!result.ok) {
        await supabase
          .from("referrals")
          .update({ referrer_granted_at: null })
          .eq("id", missed.id);
        return jsonResponse({ success: false, reason: "referrer_grant_failed" }, 502);
      }
      return jsonResponse({
        success: true,
        referrer_days: REWARD_DAYS + bonusDays,
        referrer_until: new Date(result.untilMs).toISOString(),
      });
    }

    if (!referred_id) {
      return jsonResponse({ error: "referred_id requis" }, 400);
    }

    // Réclamation atomique : seul l'appel qui fait passer pending → rewarded
    // poursuit. Évite tout double octroi (les jours se cumulent désormais).
    const { data: referral } = await supabase
      .from("referrals")
      .update({ status: "rewarded", rewarded_at: new Date().toISOString() })
      .eq("referred_id", referred_id)
      .eq("status", "pending")
      .select("id, referrer_id, referred_id")
      .maybeSingle();

    if (!referral) {
      return jsonResponse({ skipped: true, reason: "no_pending_referral" });
    }
    claimedId = referral.id;

    const { rewardedCount, bonusDays } = await rankAndBonus(referral);

    // 1) Filleul d'abord : en cas d'échec, rien n'est accordé → on annule.
    const referredResult = await extendPremium(referral.referred_id, REWARD_DAYS);
    if (!referredResult.ok) {
      await releaseClaim();
      return jsonResponse(
        { success: false, reason: "referred_grant_failed", retry: "next_session" },
        502,
      );
    }
    referredGranted = true;

    // 2) Parrain : un retry, mais jamais d'annulation (le filleul est servi).
    const referrerDays = REWARD_DAYS + bonusDays;
    const referrerResult = await grantReferrer(referral, referrerDays);

    return jsonResponse({
      success: true,
      rewarded_count: rewardedCount,
      referrer_days: referrerDays,
      bonus_days: bonusDays,
      referrer_until: new Date(referrerResult.untilMs).toISOString(),
      referred_until: new Date(referredResult.untilMs).toISOString(),
      referrer_ok: referrerResult.ok,
      referred_ok: referredResult.ok,
    });
  } catch (error) {
    console.error("grant-referral-reward error:", error);
    await releaseClaim();
    return jsonResponse({ error: "Erreur interne" }, 500);
  }
});
