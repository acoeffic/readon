import React from 'react';
import { AbsoluteFill, Sequence, useCurrentFrame, useVideoConfig, interpolate, spring } from 'remotion';
import { ensureAdFonts, AD_FONTS } from '../ad-streak30/fonts-local';
import { Outro } from '../ad-streak30/AdStreak30';
import { ParticleField } from '../../shared/animations/particle-field';

// ─── « 14 jours offerts, pour toi ET ton ami » — le parrainage LexDay ──
// 15 s (450 frames), zéro tournage. Règles réelles du parrainage (au 11/11/2026) :
//  - parrain ET filleul : 14 jours de premium, dès que le filleul a terminé sa 1re session ;
//  - bonus parrain : 3e filleul récompensé → +30 j (« +1 mois »), 5e → +90 j (« +3 mois ») ;
//  - le filleul doit avoir un compte récent (< 30 jours) ;
//  - entrée dans l'app : Réglages › Parrainage.
// Angle : le chiffre dès la 1re image (leçon de la vidéo « 120 h »), question finale qui
// pousse à taguer un ami (commentaires = levier de partage). Majuscule en début de phrase.
export const AD_PARRAINAGE_DURATION = 450;

const DARK_BG = 'radial-gradient(circle at 50% 35%, #123329 0%, #0A1F1A 65%)';
const GREEN = '#7FA497';
const AMBER = '#FFB347';
const OK_GREEN = '#2ECC71';

const base = { fontFamily: AD_FONTS.poppins, fontWeight: 900, color: '#FFFFFF' } as const;

const Center: React.FC<{ children: React.ReactNode }> = ({ children }) => (
  <AbsoluteFill style={{ alignItems: 'center', justifyContent: 'center', textAlign: 'center', padding: '0 70px 160px' }}>
    <div>{children}</div>
  </AbsoluteFill>
);

const HookScene: React.FC = () => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();
  const shake = frame < 14 ? Math.sin(frame * 2.7) * (14 - frame) * 0.8 : 0;
  const flash = interpolate(frame, [0, 3, 10], [0.5, 0.35, 0], { extrapolateRight: 'clamp' });
  const second = spring({ frame: frame - 26, fps, config: { damping: 14, stiffness: 190 } });
  return (
    <>
      <Center>
        <div style={{ ...base, fontSize: 230, lineHeight: 1, color: OK_GREEN, transform: `translateX(${shake}px)`, textShadow: `0 0 100px ${OK_GREEN}55`, whiteSpace: 'nowrap' }}>
          14 jours
        </div>
        <div style={{ ...base, fontSize: 76, lineHeight: 1.25, marginTop: 14, whiteSpace: 'nowrap' }}>
          de premium offerts
        </div>
        <div style={{ ...base, fontSize: 76, lineHeight: 1.25, marginTop: 10, whiteSpace: 'nowrap', opacity: Math.min(1, second * 1.6), transform: `translateY(${(1 - second) * 22}px)` }}>
          pour toi <span style={{ color: AMBER }}>ET ton ami.</span>
        </div>
      </Center>
      <AbsoluteFill style={{ background: '#FFFFFF', opacity: flash, pointerEvents: 'none' }} />
    </>
  );
};

const StepRow: React.FC<{ n: string; label: string; sub?: string; start: number }> = ({ n, label, sub, start }) => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();
  const s = spring({ frame: frame - start, fps, config: { damping: 13, stiffness: 180 } });
  return (
    <div style={{ display: 'flex', alignItems: 'center', textAlign: 'left', opacity: Math.min(1, s * 1.6), transform: `translateX(${(1 - s) * -60}px)`, marginBottom: 46 }}>
      <div style={{ ...base, width: 120, height: 120, borderRadius: 60, background: OK_GREEN, color: '#0A1F1A', fontSize: 70, display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}>
        {n}
      </div>
      <div style={{ marginLeft: 34 }}>
        <div style={{ ...base, fontSize: 62, lineHeight: 1.12 }}>{label}</div>
        {sub && <div style={{ fontFamily: AD_FONTS.poppins, fontWeight: 600, fontSize: 40, color: AMBER, marginTop: 6 }}>{sub}</div>}
      </div>
    </div>
  );
};

const Steps: React.FC = () => {
  const frame = useCurrentFrame();
  const foot = interpolate(frame, [80, 95], [0, 1], { extrapolateLeft: 'clamp', extrapolateRight: 'clamp' });
  return (
    <Center>
      <StepRow n="1" label="Partage ton lien" sub="Réglages › Parrainage" start={0} />
      <StepRow n="2" label="Ton ami lit une session" start={32} />
      <StepRow n="3" label="Vous gagnez 14 jours" start={64} />
      <div style={{ fontFamily: AD_FONTS.poppins, fontWeight: 600, fontSize: 36, color: 'rgba(255,255,255,0.65)', opacity: foot, marginTop: 6 }}>
        Pour un ami avec un nouveau compte
      </div>
    </Center>
  );
};

const Tier: React.FC<{ friends: string; reward: string; start: number }> = ({ friends, reward, start }) => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();
  const s = spring({ frame: frame - start, fps, config: { damping: 12, stiffness: 180 } });
  return (
    <div style={{ opacity: Math.min(1, s * 1.6), transform: `scale(${0.8 + 0.2 * s})`, marginBottom: 40, whiteSpace: 'nowrap' }}>
      <span style={{ ...base, fontSize: 96 }}>{friends}</span>
      <svg width="84" height="60" viewBox="0 0 84 60" style={{ margin: '0 22px', verticalAlign: 'middle' }}>
        <path d="M6 30 H64 M44 8 L68 30 L44 52" fill="none" stroke="rgba(255,255,255,0.75)" strokeWidth="9" strokeLinecap="round" strokeLinejoin="round" />
      </svg>
      <span style={{ ...base, fontSize: 118, color: OK_GREEN }}>{reward}</span>
    </div>
  );
};

const Tiers: React.FC = () => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();
  const t = spring({ frame, fps, config: { damping: 15, stiffness: 190 } });
  const foot = interpolate(frame, [85, 100], [0, 1], { extrapolateLeft: 'clamp', extrapolateRight: 'clamp' });
  return (
    <Center>
      <div style={{ ...base, fontSize: 80, marginBottom: 54, opacity: t, transform: `translateY(${(1 - t) * 24}px)` }}>
        Et ça <span style={{ color: AMBER }}>monte.</span>
      </div>
      <Tier friends="3 amis" reward="+1 mois" start={18} />
      <Tier friends="5 amis" reward="+3 mois" start={52} />
      <div style={{ fontFamily: AD_FONTS.poppins, fontWeight: 600, fontSize: 38, color: 'rgba(255,255,255,0.7)', opacity: foot, marginTop: 4 }}>
        En plus des 14 jours
      </div>
    </Center>
  );
};

const Vote: React.FC = () => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();
  const l = spring({ frame, fps, config: { damping: 14, stiffness: 180 } });
  const punch = spring({ frame: frame - 20, fps, config: { damping: 10, stiffness: 220 } });
  return (
    <Center>
      <div style={{ ...base, fontSize: 80, lineHeight: 1.3, opacity: l, transform: `translateY(${(1 - l) * 24}px)` }}>
        Quel ami
        <br />
        doit s'y <span style={{ color: AMBER }}>remettre ?</span>
      </div>
      {frame >= 20 && (
        <div style={{ display: 'inline-block', marginTop: 50, fontFamily: AD_FONTS.poppins, fontWeight: 800, fontSize: 56, color: '#0A1F1A', background: AMBER, borderRadius: 24, padding: '22px 46px', transform: `scale(${punch}) rotate(-2deg)`, boxShadow: '0 14px 44px rgba(0,0,0,0.4)' }}>
          Tague-le en commentaire 👇
        </div>
      )}
    </Center>
  );
};

export const AdParrainage: React.FC = () => {
  ensureAdFonts();
  const { width, height } = useVideoConfig();
  return (
    <AbsoluteFill style={{ background: '#0A1F1A' }}>
      <AbsoluteFill style={{ background: DARK_BG }} />
      <ParticleField count={40} color={GREEN} seed={41} width={width} height={height} />
      <Sequence durationInFrames={90} name="Hook"><HookScene /></Sequence>
      <Sequence from={90} durationInFrames={110} name="3 étapes"><Steps /></Sequence>
      <Sequence from={200} durationInFrames={120} name="Paliers"><Tiers /></Sequence>
      <Sequence from={320} durationInFrames={70} name="Question"><Vote /></Sequence>
      <Sequence from={390} durationInFrames={60} name="Outro"><Outro /></Sequence>
    </AbsoluteFill>
  );
};
