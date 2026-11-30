#!/usr/bin/env node
// tool/kobo_dump.js — valide l'API Kobo sur un vrai compte (cf. KOBO_SYNC_SPEC.md §7).
//
//   node tool/kobo_dump.js            # 1er lancement : affiche un code, à saisir sur
//                                     # https://www.kobo.com/activate, puis sync
//   node tool/kobo_dump.js            # lancements suivants : réutilise les jetons
//   node tool/kobo_dump.js --reset    # oublie jetons + synctoken (sync complet)
//
// Écrit tool/kobo_sync_sample.json (UUID anonymisés) et affiche un résumé :
// ProgressPercent / LastModified bougent-ils ? SpentReadingMinutes est-il > 0 ?
// État (identité, jetons) : ~/.lexday_kobo_dump.json — HORS du repo, ne pas committer.
// Node >= 18 (fetch natif).
const fs = require('fs');
const os = require('os');
const path = require('path');
const crypto = require('crypto');

const STATE = path.join(os.homedir(), '.lexday_kobo_dump.json');
const OUT = path.join(__dirname, 'kobo_sync_sample.json');
const AUTH = 'https://auth.kobobooks.com';
const STORE = 'https://storeapi.kobo.com';
const PLATFORM = '00000000-0000-0000-0000-000000004000';
const APP_VERSION = '4.38.23171';

const load = () => { try { return JSON.parse(fs.readFileSync(STATE, 'utf8')); } catch { return {}; } };
const save = (s) => fs.writeFileSync(STATE, JSON.stringify(s, null, 2), { mode: 0o600 });
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const authBody = (extra) => ({
  AffiliateName: 'Kobo', AppVersion: APP_VERSION,
  ClientKey: Buffer.from(PLATFORM).toString('base64'), PlatformId: PLATFORM, ...extra,
});
const post = (url, body) => fetch(url, {
  method: 'POST', headers: { 'Content-Type': 'application/json', Accept: 'application/json' },
  body: JSON.stringify(body),
});

async function activate(st) {
  const html = await (await fetch(`${AUTH}/ActivateOnWeb`)).text();
  const code = (html.match(/%26code%3D(\d+)/) || html.match(/[?&]code=(\d+)/) || [])[1];
  let poll = (html.match(/data-poll-endpoint="([^"]+)"/) || [])[1];
  if (!code || !poll) { fs.writeFileSync('/tmp/kobo_activate.html', html); throw new Error('HTML ActivateOnWeb inattendu (copie dans /tmp/kobo_activate.html)'); }
  poll = (poll.startsWith('http') ? poll : AUTH + poll).replace(/&amp;/g, '&');
  console.log(`\nCode : ${code}\n→ ouvre https://www.kobo.com/activate, connecte-toi et saisis ce code.\n`);
  for (let i = 0; i < 100; i++) {
    const r = await fetch(poll);
    if (r.ok) {
      const j = await r.json();
      if (j.Status === 'Complete') {
        const userKey = new URL(j.RedirectUrl).searchParams.get('userKey');
        if (!userKey) throw new Error('userKey absent de RedirectUrl: ' + j.RedirectUrl);
        return userKey;
      }
    }
    await sleep(3000);
  }
  throw new Error('activation expirée (5 min)');
}

async function deviceAuth(st) {
  const r = await post(`${STORE}/v1/auth/device`, authBody({
    DeviceId: st.deviceId, SerialNumber: st.serial, UserKey: st.userKey,
  }));
  const txt = await r.text();
  if (!r.ok) throw new Error(`auth/device ${r.status}: ${txt.slice(0, 300)}`);
  const j = JSON.parse(txt);
  st.access = j.AccessToken; st.refresh = j.RefreshToken; save(st);
}

async function refresh(st) {
  const r = await post(`${STORE}/v1/auth/refresh`, authBody({ RefreshToken: st.refresh }));
  if (!r.ok) return false;
  const j = await r.json();
  st.access = j.AccessToken; st.refresh = j.RefreshToken || st.refresh; save(st);
  return true;
}

async function get(st, url, headers = {}) {
  for (let a = 0; a < 2; a++) {
    const r = await fetch(url, { headers: { Authorization: `Bearer ${st.access}`, Accept: 'application/json', ...headers } });
    if (r.status !== 401) return r;
    if (a === 0 && (await refresh(st))) continue;
    throw new Error('401 persistant : relance avec --reset');
  }
}

(async () => {
  let st = load();
  if (process.argv.includes('--reset')) { st = { deviceId: st.deviceId, serial: st.serial }; }
  st.deviceId ||= crypto.randomBytes(32).toString('hex');
  st.serial ||= crypto.randomBytes(16).toString('hex');
  if (!st.refresh) { st.userKey = await activate(st); await deviceAuth(st); console.log('Auth OK.'); }

  if (!st.libraryUrl) {
    const r = await get(st, `${STORE}/v1/initialization`);
    const j = await r.json();
    st.libraryUrl = j.Resources && j.Resources.library_sync;
    if (!st.libraryUrl) throw new Error('Resources.library_sync introuvable: ' + Object.keys(j.Resources || {}).join(','));
    save(st);
  }

  const entries = [];
  for (let page = 0; page < 50; page++) {
    const r = await get(st, st.libraryUrl, st.syncToken ? { 'x-kobo-synctoken': st.syncToken } : {});
    if (!r.ok) throw new Error(`library_sync ${r.status}`);
    const body = await r.json();
    entries.push(...body);
    st.syncToken = r.headers.get('x-kobo-synctoken') || st.syncToken; save(st);
    console.log(`page ${page + 1}: ${body.length} entrées (x-kobo-sync=${r.headers.get('x-kobo-sync')})`);
    if (r.headers.get('x-kobo-sync') !== 'continue') break;
  }

  // Anonymisation : UUID → ids stables fictifs ; on garde la structure et les titres.
  const map = new Map();
  const anon = (s) => s.replace(/[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}/gi, (m) => {
    if (!map.has(m)) map.set(m, `00000000-0000-0000-0000-${String(map.size + 1).padStart(12, '0')}`);
    return map.get(m);
  });
  fs.writeFileSync(OUT, anon(JSON.stringify(entries, null, 2)));
  console.log(`\n${entries.length} entrées → ${path.relative(process.cwd(), OUT)}`);

  // Résumé
  const kinds = {};
  let withMinutes = 0;
  for (const e of entries) {
    const k = Object.keys(e)[0]; kinds[k] = (kinds[k] || 0) + 1;
    const rs = (e.ChangedReadingState || e.NewReadingState || {}).ReadingState;
    if (rs) {
      const m = rs.Statistics && rs.Statistics.SpentReadingMinutes;
      if (m > 0) withMinutes++;
      console.log(`  ReadingState ${anon(rs.EntitlementId)}: ${rs.CurrentBookmark && rs.CurrentBookmark.ProgressPercent}% | ${m} min | ${rs.StatusInfo && rs.StatusInfo.Status} | ${rs.CurrentBookmark && rs.CurrentBookmark.LastModified}`);
    }
  }
  console.log('Types d\'entrées :', kinds);
  console.log(`ReadingStates avec SpentReadingMinutes > 0 : ${withMinutes}`);
  console.log('Pour un delta, relis quelques pages puis relance (le synctoken est conservé) ; --reset pour un sync complet.');
})().catch((e) => { console.error('ERREUR:', e.message); process.exit(1); });
