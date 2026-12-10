"""Generate original, lightweight chiptune prototype sounds; no external samples."""
import math
import random
import struct
import wave
from pathlib import Path

OUT = Path(__file__).resolve().parent.parent / "assets" / "audio"
OUT.mkdir(parents=True, exist_ok=True)
SR = 22050
rng = random.Random(703)

def save(name, data):
    peak = max(1.0, max(map(abs, data), default=1.0))
    with wave.open(str(OUT / (name + ".wav")), "wb") as f:
        f.setnchannels(1)
        f.setsampwidth(2)
        f.setframerate(SR)
        f.writeframes(b"".join(struct.pack("<h", int(max(-1, min(1, v / peak)) * 32767)) for v in data))

def tone(freq, t, shape="sine"):
    phase = (freq * t) % 1.0
    if shape == "triangle": return 1.0 - 4.0 * abs(phase - 0.5)
    if shape == "square": return 1.0 if phase < 0.35 else -1.0
    return math.sin(2 * math.pi * phase)

def chirp(name, duration, f0, f1, volume, shape="sine", noise=0.0):
    n = int(SR * duration)
    phase = 0.0
    data = []
    for i in range(n):
        t = i / SR
        progress = t / duration
        freq = f0 * (f1 / f0) ** progress
        phase += freq / SR
        osc = math.sin(phase * math.tau) if shape == "sine" else 1.0 - 4.0 * abs(phase % 1.0 - 0.5)
        env = min(1.0, t / 0.008) * (1.0 - progress) ** 1.8
        data.append(volume * env * (osc * (1 - noise) + rng.uniform(-1, 1) * noise))
    save(name, data)

chirp("attack", .12, 680, 260, .18, "triangle", .22)
chirp("projectile", .13, 460, 720, .14, "sine")
chirp("impact", .11, 160, 68, .16, "triangle", .3)
chirp("coin", .19, 760, 1170, .13, "sine")
chirp("hurt", .25, 320, 100, .18, "triangle")
chirp("select", .24, 440, 760, .14, "sine")
chirp("boss", .65, 210, 85, .2, "triangle")
chirp("cast", .22, 310, 610, .13, "sine", .08)

# Eight bars of a gentle original minor-key loop. The final note fades before the loop boundary.
beat = 0.38
bars = 8
length = int(SR * beat * 4 * bars)
data = [0.0] * length
chords = [(57, 60, 64), (53, 57, 60), (48, 52, 55), (55, 59, 62)]
melody = [69, 72, 76, 72, 69, 67, 64, 67, 65, 69, 72, 69, 65, 64, 60, 64,
          64, 67, 72, 67, 64, 62, 60, 62, 67, 71, 74, 71, 67, 64, 62, 59]

def freq(midi): return 440.0 * 2 ** ((midi - 69) / 12)
def add_note(start, duration, midi, volume, shape):
    start_i = int(start * SR)
    for j in range(int(duration * SR)):
        idx = start_i + j
        if idx >= length: break
        t = j / SR
        env = min(1.0, t / .025) * max(0.0, 1.0 - t / duration) ** 1.3
        data[idx] += volume * env * tone(freq(midi), t, shape)

for bar in range(bars):
    chord = chords[bar % 4]
    for step in range(4):
        at = (bar * 4 + step) * beat
        add_note(at, beat * .8, melody[bar * 4 + step], .055, "triangle")
        add_note(at, beat * .85, chord[step % 3] - 12, .038, "sine")
    for note in chord:
        add_note(bar * 4 * beat, beat * 3.7, note, .018, "sine")
# Smooth the wrap even if the last note's envelope crosses the boundary.
for i in range(min(int(SR * .08), length // 2)):
    data[i] *= i / (SR * .08)
    data[-1-i] *= i / (SR * .08)
save("camp_loop", data)
