#!/usr/bin/env python3
"""Son synthétique (sans droits d'auteur) de la pub AdShelfScan — 15 s.

Les repères (en frames, 30 fps) reprennent ceux de
src/compositions/ad-shelf-scan/AdShelfScan.tsx : si le montage change, mettre
ces constantes à jour. Usage : python3 make_son_shelf.py [sortie.wav] [--sfx-only]

--sfx-only : effets seuls, sans la musique de fond ni l'impact d'ouverture
(pour les mixer sous une musique externe, ex. Suno).
"""
import sys
import wave

import numpy as np

SR = 44100
FPS = 30
D = 15.0
N = int(SR * D)
rng = np.random.default_rng(7)
SFX_ONLY = "--sfx-only" in sys.argv
ARGS = [a for a in sys.argv[1:] if not a.startswith("--")]


def fr(frame):
    return frame / FPS


def put(buf, sig, at, gain=1.0):
    i = int(at * SR)
    if i >= N:
        return
    sig = sig[: N - i]
    buf[i : i + len(sig)] += sig * gain


def tt(n):
    return np.arange(n) / SR


def bell(f, dur=0.5, decay=9.0):
    t = tt(int(SR * dur))
    return (np.sin(2 * np.pi * f * t) + 0.35 * np.sin(2 * np.pi * f * 2.76 * t)) * np.exp(-t * decay)


def pluck(f, dur=0.45):
    t = tt(int(SR * dur))
    s = np.sin(2 * np.pi * f * t) + 0.5 * np.sin(2 * np.pi * 2 * f * t) + 0.25 * np.sin(2 * np.pi * 3 * f * t)
    return s * np.minimum(t / 0.004, 1) * np.exp(-t * 7.5)


def kick(dur=0.22):
    t = tt(int(SR * dur))
    f = 45 + 90 * np.exp(-t * 30)
    return np.sin(2 * np.pi * np.cumsum(f) / SR) * np.exp(-t * 16)


def bass(f, dur=0.55):
    t = tt(int(SR * dur))
    return (np.sin(2 * np.pi * f * t) + 0.3 * np.sin(2 * np.pi * 2 * f * t)) * np.minimum(t / 0.01, 1) * np.exp(-t * 4.5)


def hat(dur=0.06):
    t = tt(int(SR * dur))
    n = rng.standard_normal(len(t))
    n = np.diff(n, prepend=0)  # passe-haut grossier
    return n * np.exp(-t * 90)


def pop(f=620, dur=0.22):
    t = tt(int(SR * dur))
    ff = f * (1 + 1.3 * np.exp(-t * 32))
    return np.sin(2 * np.pi * np.cumsum(ff) / SR) * np.exp(-t * 15)


def tick(f=1500, dur=0.1):
    t = tt(int(SR * dur))
    return (np.sin(2 * np.pi * f * t) + 0.4 * np.sin(2 * np.pi * 2 * f * t)) * np.exp(-t * 50)


def shutter():
    out = np.zeros(int(SR * 0.3))
    for off, g in ((0.0, 1.0), (0.055, 0.8)):
        n = int(SR * 0.05)
        t = tt(n)
        click = np.diff(rng.standard_normal(n), prepend=0) * np.exp(-t * 160)
        i = int(off * SR)
        out[i : i + n] += click * g
    t = tt(len(out))
    out += 0.5 * np.sin(2 * np.pi * 170 * t) * np.exp(-t * 40)
    return out


def sweep(dur):
    n = int(SR * dur)
    t = tt(n)
    f = 260 * (4.0 ** (t / dur))  # 260 → 1040 Hz
    s = np.sin(2 * np.pi * np.cumsum(f) / SR) + 0.3 * np.sin(2 * np.pi * np.cumsum(f * 2) / SR)
    e = np.minimum(t / 0.3, 1) * np.minimum((dur - t) / 0.4, 1)
    return s * e


def nope():
    a = pop(392, 0.2)
    b = pop(311, 0.3)
    out = np.zeros(int(SR * 0.6))
    out[: len(a)] += a
    out[int(0.16 * SR) : int(0.16 * SR) + len(b)] += b
    return out


def add(*sigs):
    """Somme de signaux de longueurs différentes."""
    out = np.zeros(max(len(x) for x in sigs))
    for x in sigs:
        out[: len(x)] += x
    return out


buf = np.zeros(N)

# ── Musique : C – Am – F – G, 108 BPM ────────────────────────────────
BPM = 108
beat = 60.0 / BPM
chords = [
    (65.41, [261.63, 329.63, 392.00, 523.25]),   # C
    (55.00, [220.00, 261.63, 329.63, 440.00]),   # Am
    (43.65, [174.61, 220.00, 261.63, 349.23]),   # F
    (49.00, [196.00, 246.94, 293.66, 392.00]),   # G
]
pattern = [0, 1, 2, 3, 2, 1, 2, 1]
music = np.zeros(N)
beats = int(D / beat) + 1
for b in range(beats):
    at = b * beat
    root, notes = chords[(b // 4) % 4]
    put(music, kick(), at, 0.55)
    if b % 2 == 0:
        put(music, bass(root), at, 0.55)
    if at >= 5.0 and b % 1 == 0:
        put(music, hat(), at + beat / 2, 0.10)
    for h in range(2):  # croches
        step = b * 2 + h
        n_f = notes[pattern[step % 8]]
        ramp = float(np.clip((at - 2.5) / 0.5, 0, 1))  # l'arpège entre après le hook
        if ramp > 0:
            put(music, pluck(n_f), at + h * beat / 2, 0.20 * ramp)
if not SFX_ONLY:
    buf += music * 0.55

# ── Effets calés sur le montage ──────────────────────────────────────
if not SFX_ONLY:
    put(buf, kick(0.5) * 1.2, 0.0, 0.8)                   # impact du hook
put(buf, nope(), fr(45), 0.55)                             # « Non merci. »
put(buf, shutter(), fr(75 + 14), 0.9)                      # flash photo

SWEEP_START, SWEEP_END = 40, 150
put(buf, sweep(fr(SWEEP_END - SWEEP_START)), fr(75 + SWEEP_START), 0.10)

# 12 tranches détectées au passage du faisceau (mêmes positions que le TSX)
widths = [62, 70, 58, 74, 66, 60, 72, 56, 68, 64, 60, 70]
gap = 8
shelf_w = sum(widths) + gap * (len(widths) - 1)
x = 0
centers = []
for w in widths:
    centers.append(x + w / 2)
    x += w + gap
scale = [523.25, 587.33, 659.25, 783.99, 880.00, 1046.50, 1174.66, 1318.51, 1567.98, 1760.00, 1318.51, 1567.98]
for i, c in enumerate(centers):
    f = round(SWEEP_START + (c / shelf_w) * (SWEEP_END - SWEEP_START))
    put(buf, add(bell(scale[i], 0.45, 10) * 0.6, pop(scale[i] / 2) * 0.25), fr(75 + f), 0.55)

# Validation : 4 cases cochées (la 4e ligne est « déjà dans ta bibliothèque »)
for i in (0, 1, 2, 4):
    put(buf, add(tick(1500 + 120 * i), pop(520) * 0.5), fr(255 + 18 + 8 * i), 0.45)
put(buf, pop(300, 0.25), fr(255 + 56), 0.8)                # appui bouton
for k, f in enumerate([523.25, 659.25, 783.99, 1046.50]):  # « 11 livres ajoutés »
    put(buf, bell(f, 0.7, 6), fr(255 + 60) + k * 0.07, 0.55)

# Relance + outro
put(buf, pop(), fr(335 + 22), 0.6)
put(buf, bell(880, 0.8, 6), fr(335 + 22) + 0.04, 0.4)
put(buf, bell(783.99, 1.0, 4), fr(390), 0.45)
put(buf, bell(1046.50, 1.2, 4), fr(390) + 0.12, 0.45)

buf *= np.minimum((D - tt(N) - 0.0) / 0.8, 1)             # fondu de fin
buf = buf / np.max(np.abs(buf)) * 0.85
pcm = (np.stack([buf, buf], 1) * 32767).astype("<i2")
out = ARGS[0] if ARGS else "shelf_scan.wav"
w = wave.open(out, "wb")
w.setnchannels(2)
w.setsampwidth(2)
w.setframerate(SR)
w.writeframes(pcm.tobytes())
w.close()
print("ok", out)
