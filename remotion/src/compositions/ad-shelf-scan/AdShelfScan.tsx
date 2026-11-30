import React from 'react';
import { AbsoluteFill, Sequence, useCurrentFrame, useVideoConfig, interpolate, spring } from 'remotion';
import { ensureAdFonts, AD_FONTS } from '../ad-streak30/fonts-local';
import { Outro } from '../ad-streak30/AdStreak30';
import { ParticleField } from '../../shared/animations/particle-field';

// ─── « Je crée ma bibliothèque avec une photo » (scan d'étagère) ─────
// 15 s (450 frames), 9:16, zéro tournage : étagère, scan et écran de
// validation sont reconstitués en motion design à l'image de l'interface
// réelle (fonction « Scanner mon étagère »).
//
// Découpage (frames) — make_son_shelf.py reprend EXACTEMENT ces repères :
//   0–75    Hook            « Ajouter 40 livres un par un ? » / « Non merci. »
//   75–255  Photo + scan    flash à 75+14, balayage 75+40 → 75+150
//   255–335 Validation      cases cochées, bouton « Ajouter 11 livres » à 255+56
//   335–390 Relance         question + « Dis-le en commentaire »
//   390–450 Outro           partagé (AdStreak30)
export const AD_SHELF_SCAN_DURATION = 450;

const BG = 'radial-gradient(circle at 50% 35%, #0F2A22 0%, #0A1F1A 65%)';
const SAGE = '#7FA497';
const SAGE_DARK = '#6B988D';
const AMBER = '#FFB347';
const CREAM = '#FAF3E8';
const INK = '#1F2A27';

const base = { fontFamily: AD_FONTS.poppins, fontWeight: 900, color: '#FFFFFF' } as const;

// ─── Étagère ─────────────────────────────────────────────────────────
type Spine = { title: string; w: number; h: number; color: string };
const SPINES: Spine[] = [
  { title: 'Sapiens', w: 62, h: 300, color: '#C65D4B' },
  { title: "L'Étranger", w: 70, h: 340, color: '#E8B64C' },
  { title: 'Dune', w: 58, h: 280, color: '#4F7C8A' },
  { title: '1984', w: 74, h: 330, color: '#7FA497' },
  { title: 'Le Petit Prince', w: 66, h: 310, color: '#8E5A8C' },
  { title: 'Les Misérables', w: 60, h: 290, color: '#D98E5F' },
  { title: 'Surface', w: 72, h: 345, color: '#3E5C76' },
  { title: 'La Peste', w: 56, h: 270, color: '#B5483B' },
  { title: 'Le Parfum', w: 68, h: 320, color: '#6B8F71' },
  { title: "L'Alchimiste", w: 64, h: 300, color: '#CBA35C' },
  { title: 'Bel-Ami', w: 60, h: 335, color: '#5B4B8A' },
  { title: 'Candide', w: 70, h: 285, color: '#A34A5E' },
];
const GAP = 8;
const SHELF_W = SPINES.reduce((s, b) => s + b.w, 0) + GAP * (SPINES.length - 1);
const LEFTS: number[] = [];
SPINES.reduce((x, b) => {
  LEFTS.push(x);
  return x + b.w + GAP;
}, 0);
const CENTERS = SPINES.map((b, i) => LEFTS[i] + b.w / 2);

const SWEEP_START = 40;
const SWEEP_END = 150;
const detectFrame = (i: number) => Math.round(SWEEP_START + (CENTERS[i] / SHELF_W) * (SWEEP_END - SWEEP_START));

const Center: React.FC<{ children: React.ReactNode }> = ({ children }) => (
  <AbsoluteFill style={{ alignItems: 'center', justifyContent: 'center', textAlign: 'center', padding: '0 80px 160px' }}>
    <div>{children}</div>
  </AbsoluteFill>
);

// ─── 1. Hook ─────────────────────────────────────────────────────────
const HookScene: React.FC = () => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();
  const pop = spring({ frame, fps, config: { damping: 12, stiffness: 200 } });
  const nope = spring({ frame: frame - 45, fps, config: { damping: 9, stiffness: 230 } });
  const shake = frame >= 45 && frame < 60 ? Math.sin((frame - 45) * 2.9) * (60 - frame) * 0.7 : 0;
  return (
    <Center>
      {/* Visible dès la frame 0 : pas de fondu d'entrée sur le hook */}
      <div style={{ fontSize: 190, lineHeight: 1, transform: `scale(${1.08 - pop * 0.08})`, marginBottom: 20 }}>📚</div>
      <div style={{ ...base, fontSize: 94, lineHeight: 1.18 }}>
        Ajouter 40 livres
        <br />
        <span style={{ color: AMBER }}>un par un ?</span>
      </div>
      {frame >= 45 && (
        <div
          style={{
            ...base,
            fontSize: 150,
            lineHeight: 1.1,
            marginTop: 40,
            color: '#B8E6D2',
            transform: `scale(${nope}) translateX(${shake}px) rotate(-3deg)`,
            textShadow: `0 0 80px ${SAGE}`,
          }}
        >
          Non merci.
        </div>
      )}
    </Center>
  );
};

// ─── 2. Photo + scan ─────────────────────────────────────────────────
const StepCaption: React.FC<{ n: number; text: string; show: boolean }> = ({ n, text, show }) => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();
  const s = spring({ frame, fps, config: { damping: 15, stiffness: 190 } });
  if (!show) return null;
  return (
    <div style={{ position: 'absolute', top: 240, left: 0, right: 0, display: 'flex', justifyContent: 'center', alignItems: 'center', gap: 26, opacity: Math.min(1, s * 1.6), transform: `translateY(${(1 - s) * 20}px)` }}>
      <div style={{ ...base, width: 92, height: 92, borderRadius: 46, background: SAGE, color: '#0A1F1A', fontSize: 56, display: 'flex', alignItems: 'center', justifyContent: 'center' }}>{n}</div>
      <div style={{ ...base, fontSize: 66, lineHeight: 1.1 }}>{text}</div>
    </div>
  );
};

const Bracket: React.FC<{ style: React.CSSProperties; color: string }> = ({ style, color }) => (
  <div style={{ position: 'absolute', width: 80, height: 80, ...style, borderColor: color, borderStyle: 'solid', borderWidth: 0 }} />
);

const ShelfScene: React.FC = () => {
  const f = useCurrentFrame();
  const { fps } = useVideoConfig();
  const appear = spring({ frame: f, fps, config: { damping: 16, stiffness: 150 } });
  const flash = interpolate(f, [14, 16, 28], [0, 0.9, 0], { extrapolateLeft: 'clamp', extrapolateRight: 'clamp' });
  const sweepX = interpolate(f, [SWEEP_START, SWEEP_END], [0, SHELF_W], { extrapolateLeft: 'clamp', extrapolateRight: 'clamp' });
  const scanning = f >= SWEEP_START && f <= SWEEP_END + 4;
  const bracketColor = f < 16 ? '#FFFFFF' : SAGE;
  const detected = SPINES.map((_, i) => f >= detectFrame(i));
  const count = detected.filter(Boolean).length;
  const shelfLeft = (1080 - SHELF_W) / 2;
  const bw = 7;

  return (
    <AbsoluteFill>
      <StepCaption n={1} text="Une photo de l'étagère" show={f < SWEEP_START} />
      <StepCaption n={2} text="LexDay lit les tranches" show={f >= SWEEP_START} />

      {/* Viseur + étagère */}
      <div style={{ position: 'absolute', left: shelfLeft, top: 560, width: SHELF_W, height: 400, opacity: appear, transform: `scale(${0.94 + appear * 0.06})` }}>
        <Bracket color={bracketColor} style={{ left: -34, top: -30, borderTopWidth: bw, borderLeftWidth: bw, borderTopLeftRadius: 18 }} />
        <Bracket color={bracketColor} style={{ right: -34, top: -30, borderTopWidth: bw, borderRightWidth: bw, borderTopRightRadius: 18 }} />
        <Bracket color={bracketColor} style={{ left: -34, bottom: -60, borderBottomWidth: bw, borderLeftWidth: bw, borderBottomLeftRadius: 18 }} />
        <Bracket color={bracketColor} style={{ right: -34, bottom: -60, borderBottomWidth: bw, borderRightWidth: bw, borderBottomRightRadius: 18 }} />

        {SPINES.map((b, i) => {
          const hit = detected[i];
          const hitS = spring({ frame: f - detectFrame(i), fps, config: { damping: 11, stiffness: 240 } });
          return (
            <div
              key={b.title}
              style={{
                position: 'absolute',
                left: LEFTS[i],
                bottom: 0,
                width: b.w,
                height: b.h,
                background: b.color,
                borderRadius: 6,
                boxShadow: hit ? `0 0 0 5px ${SAGE}, 0 0 46px ${SAGE}99` : '0 6px 14px rgba(0,0,0,0.35)',
                transform: hit ? `translateY(${-10 * Math.min(1, hitS)}px)` : undefined,
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
                overflow: 'hidden',
              }}
            >
              <div style={{ writingMode: 'vertical-rl', transform: 'rotate(180deg)', fontFamily: AD_FONTS.poppins, fontWeight: 700, fontSize: 26, color: 'rgba(255,255,255,0.88)', whiteSpace: 'nowrap', letterSpacing: 1 }}>
                {b.title}
              </div>
            </div>
          );
        })}
        {/* Planche */}
        <div style={{ position: 'absolute', left: -30, right: -30, bottom: -26, height: 26, background: '#6B4A32', borderRadius: 6, boxShadow: '0 10px 24px rgba(0,0,0,0.4)' }} />

        {/* Faisceau de scan */}
        {scanning && (
          <>
            <div style={{ position: 'absolute', top: -30, left: sweepX - 150, width: 150, height: 430, background: `linear-gradient(90deg, transparent, ${SAGE}44)` }} />
            <div style={{ position: 'absolute', top: -30, left: sweepX - 3, width: 6, height: 430, background: SAGE, boxShadow: `0 0 34px 6px ${SAGE}` }} />
          </>
        )}
      </div>

      {/* Livres repérés */}
      {f >= SWEEP_START && (
        <div style={{ position: 'absolute', left: 90, top: 1075, width: 900, background: 'rgba(255,255,255,0.07)', border: `2px solid ${SAGE}55`, borderRadius: 36, padding: '34px 36px 30px' }}>
          <div style={{ display: 'flex', alignItems: 'baseline', gap: 22, marginBottom: 24 }}>
            <div style={{ ...base, fontSize: 112, lineHeight: 1, color: SAGE }}>{count}</div>
            <div style={{ ...base, fontSize: 46, fontWeight: 700 }}>livres repérés</div>
          </div>
          <div style={{ display: 'flex', flexWrap: 'wrap', gap: 14 }}>
            {SPINES.map((b, i) => {
              if (!detected[i]) return null;
              const s = spring({ frame: f - detectFrame(i), fps, config: { damping: 13, stiffness: 240 } });
              return (
                <div key={b.title} style={{ fontFamily: AD_FONTS.poppins, fontWeight: 600, fontSize: 34, color: '#0A1F1A', background: CREAM, borderRadius: 40, padding: '8px 24px', transform: `scale(${s})`, opacity: Math.min(1, s * 1.5) }}>
                  ✓ {b.title}
                </div>
              );
            })}
          </div>
        </div>
      )}

      <AbsoluteFill style={{ background: '#FFFFFF', opacity: flash, pointerEvents: 'none' }} />
    </AbsoluteFill>
  );
};

// ─── 3. Validation ───────────────────────────────────────────────────
const REVIEW_ROWS: { title: string; author: string; color: string; already?: boolean }[] = [
  { title: 'Sapiens', author: 'Yuval Noah Harari', color: '#C65D4B' },
  { title: "L'Étranger", author: 'Albert Camus', color: '#E8B64C' },
  { title: 'Dune', author: 'Frank Herbert', color: '#4F7C8A' },
  { title: 'Surface', author: 'Olivier Norek', color: '#3E5C76', already: true },
  { title: '1984', author: 'George Orwell', color: '#7FA497' },
];

const ReviewScene: React.FC = () => {
  const f = useCurrentFrame();
  const { fps } = useVideoConfig();
  const card = spring({ frame: f, fps, config: { damping: 16, stiffness: 160 } });
  const press = spring({ frame: f - 56, fps, config: { damping: 8, stiffness: 260 } });
  const done = f >= 60;
  return (
    <AbsoluteFill>
      <StepCaption n={3} text="Tu valides" show />
      <div style={{ position: 'absolute', left: 90, top: 470, width: 900, background: CREAM, borderRadius: 40, padding: '38px 36px 36px', boxShadow: '0 30px 80px rgba(0,0,0,0.5)', opacity: Math.min(1, card * 1.6), transform: `translateY(${(1 - card) * 50}px)` }}>
        <div style={{ fontFamily: AD_FONTS.poppins, fontWeight: 700, fontSize: 40, color: INK }}>12 livres repérés · 11 sélectionnés</div>
        <div style={{ fontFamily: AD_FONTS.inter, fontWeight: 500, fontSize: 30, color: '#6A6A6A', margin: '6px 0 26px' }}>Vérifie la sélection avant d'ajouter.</div>

        {REVIEW_ROWS.map((r, i) => {
          const rowIn = spring({ frame: f - (4 + i * 5), fps, config: { damping: 15, stiffness: 200 } });
          const tick = spring({ frame: f - (18 + i * 8), fps, config: { damping: 9, stiffness: 260 } });
          const checked = !r.already && f >= 18 + i * 8;
          return (
            <div key={r.title} style={{ display: 'flex', alignItems: 'center', gap: 22, background: '#FFFFFF', borderRadius: 24, padding: '14px 20px', marginBottom: 16, opacity: (r.already ? 0.55 : 1) * Math.min(1, rowIn * 1.6), transform: `translateX(${(1 - rowIn) * -40}px)` }}>
              <div style={{ width: 62, height: 90, borderRadius: 8, background: r.color, flexShrink: 0 }} />
              <div style={{ flex: 1 }}>
                <div style={{ fontFamily: AD_FONTS.poppins, fontWeight: 700, fontSize: 38, color: INK, lineHeight: 1.1 }}>{r.title}</div>
                <div style={{ fontFamily: AD_FONTS.inter, fontWeight: 500, fontSize: 27, color: '#6A6A6A' }}>{r.author}</div>
                {r.already && <div style={{ fontFamily: AD_FONTS.inter, fontWeight: 600, fontSize: 25, color: '#6A6A6A', marginTop: 2 }}>Déjà dans ta bibliothèque</div>}
              </div>
              <div style={{ width: 56, height: 56, borderRadius: 14, border: `4px solid ${checked ? SAGE_DARK : '#C9C9C9'}`, background: checked ? SAGE_DARK : 'transparent', display: 'flex', alignItems: 'center', justifyContent: 'center', transform: checked ? `scale(${0.7 + 0.3 * Math.min(1.3, tick)})` : undefined, color: '#FFFFFF', fontSize: 38, fontWeight: 900, fontFamily: AD_FONTS.poppins }}>
                {checked ? '✓' : ''}
              </div>
            </div>
          );
        })}

        <div style={{ marginTop: 22, height: 104, borderRadius: 52, background: done ? '#2ECC71' : SAGE_DARK, color: '#FFFFFF', fontFamily: AD_FONTS.poppins, fontWeight: 800, fontSize: 42, display: 'flex', alignItems: 'center', justifyContent: 'center', transform: f >= 56 ? `scale(${1 - 0.05 * Math.max(0, 1 - press)})` : undefined }}>
          {done ? '✓ 11 livres ajoutés' : 'Ajouter 11 livres'}
        </div>
      </div>
    </AbsoluteFill>
  );
};

// ─── 4. Relance ──────────────────────────────────────────────────────
const Vote: React.FC = () => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();
  const l = spring({ frame, fps, config: { damping: 14, stiffness: 180 } });
  const punch = spring({ frame: frame - 22, fps, config: { damping: 10, stiffness: 220 } });
  return (
    <Center>
      <div style={{ ...base, fontSize: 80, lineHeight: 1.25, opacity: l, transform: `translateY(${(1 - l) * 24}px)` }}>
        Combien de livres
        <br />
        <span style={{ color: AMBER }}>sur ton étagère ?</span>
      </div>
      {frame >= 22 && (
        <div style={{ display: 'inline-block', marginTop: 50, fontFamily: AD_FONTS.poppins, fontWeight: 800, fontSize: 58, color: '#0A1F1A', background: AMBER, borderRadius: 24, padding: '22px 50px', transform: `scale(${punch}) rotate(-2deg)`, boxShadow: '0 14px 44px rgba(0,0,0,0.4)' }}>
          Dis-le en commentaire 👇
        </div>
      )}
    </Center>
  );
};

export const AdShelfScan: React.FC = () => {
  ensureAdFonts();
  const { width, height } = useVideoConfig();
  return (
    <AbsoluteFill style={{ background: '#0A1F1A' }}>
      <AbsoluteFill style={{ background: BG }} />
      <ParticleField count={36} color={SAGE} seed={47} width={width} height={height} />
      <Sequence durationInFrames={75} name="Hook"><HookScene /></Sequence>
      <Sequence from={75} durationInFrames={180} name="Photo + scan"><ShelfScene /></Sequence>
      <Sequence from={255} durationInFrames={80} name="Validation"><ReviewScene /></Sequence>
      <Sequence from={335} durationInFrames={55} name="Relance"><Vote /></Sequence>
      <Sequence from={390} durationInFrames={60} name="Outro"><Outro /></Sequence>
    </AbsoluteFill>
  );
};
