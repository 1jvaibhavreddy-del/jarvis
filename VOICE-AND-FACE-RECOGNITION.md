# VOICE-AND-FACE-RECOGNITION.md — voice & face recognition for Jarvis

Adding **voice recognition** (knowing it's your voice) and **face
recognition** (knowing it's your face) to Jarvis. Documented with
honest capabilities, install steps, and the important caveats.

---

## Part 1 — Voice recognition (speaker verification)

**What you want:** Jarvis knows it's *you* speaking, not someone else.
This is **speaker verification** — it compares a new voice sample
against your enrolled voiceprint.

### Recommended open-source tools

| Tool | What it is | Notes |
|---|---|---|
| **3D-Speaker** (`modelscope/3D-Speaker`, Apache-2.0) | Full toolkit for speaker verification, recognition, diarization (CAM++, ERes2Net, ECAPA-TDNN). Strong on Chinese. | Most complete; needs `modelscope`. |
| **WeSpeaker** (Apache-2.0) | Training + serving toolkit for speaker embeddings (ResNet, ECAPA-TDNN, CAM++). | Clean API, pretrained models. |
| **SpeechBrain ECAPA-TDNN** (Apache-2.0) | The most widely used open speaker-embedding model (VoxCeleb). | Simple, reliable. |
| **voice-verification** (`ChristinaMakri/voice-verification`, MIT) | Self-hosted **1:1** speaker-verification FastAPI service. Encrypted voiceprints (AES-256-GCM), text-independent. | Great drop-in service — enroll + verify via REST. |

### How it works
1. **Enroll** — record a few seconds of your voice. The model turns it
   into a **voiceprint** (an embedding vector), stored locally.
2. **Verify** — when you speak, Jarvis compares your live voice to the
   enrolled voiceprint. Match → it's you.

**Install (into the Jarvis venv):**
```bash
~/jarvis-venv/bin/pip install wespeaker          # simplest
# or for a full service:
~/jarvis-venv/bin/pip install "voice-verification"
```

**Use from Jarvis:** Jarvis runs enrollment/verification via
`shell_exec` / `code_interpreter`:
- *"Enroll my voice"* → Jarvis records/stores your voiceprint
- *"Verify it's me"* → Jarvis checks your live voice against it

### Voice-recognition caveats (important)
- **Voice cloning can fool voice verification.** TTS/voice-cloning
  models can impersonate a voice. **Don't use voice alone for
  sensitive actions** — pair it with a second factor (the API key, or
  face).
- **Accuracy depends on your device/mic and environment.** Test on
  your actual tablet.
- **Privacy:** voiceprints are biometric data — store them locally,
  never upload them.

---

## Part 2 — Face recognition

**What you want:** Jarvis knows it's *your* face. This is **face
recognition** — it compares a live face to your enrolled face.

### Recommended open-source tools

| Tool | What it is | Notes |
|---|---|---|
| **InsightFace** (`deepinsight/insightface`, code MIT) | State-of-the-art 2D/3D face analysis — detection, alignment, **ArcFace recognition**, liveness. Self-hosted Server with Web UI + REST API. | Most capable; **pretrained models are non-commercial research only** — check licensing. |
| **CompreFace** (Apache-2.0) | Self-hosted face-recognition Docker server, REST API. | Clean license; good default. |
| **DeepFace** (MIT wrapper) | Wraps 11+ face models. | Simple Python API. |

### How it works
1. **Enroll** — capture a clear photo of your face. The model turns it
   into a **face embedding**, stored locally.
2. **Recognize** — a live camera/photo is compared to your enrolled
   face. Match → it's you.

**Install (into the Jarvis venv):**
```bash
~/jarvis-venv/bin/pip install deepface           # simplest
# or InsightFace:
~/jarvis-venv/bin/pip install insightface
```

**Use from Jarvis:** Jarvis runs enrollment/recognition via
`shell_exec` / `code_interpreter` (needs a camera source — webcam,
photo, or RTSP stream):
- *"Enroll my face"* → Jarvis stores your face embedding
- *"Recognize who's here"* → Jarvis checks the camera against it

### Face-recognition caveats (important)
- **Licensing:** InsightFace's **pretrained models are non-commercial
  research only** unless you get a commercial license. For free
  commercial use, **CompreFace** (Apache-2.0) is the safer default.
- **Liveness:** to prevent photo/video spoofing, use a model with
  **liveness detection** (InsightFace has an optional RGB liveness
  add-on).
- **Privacy:** face embeddings are biometric data — store locally,
  never upload.

---

## Part 3 — Integrating with access control

Voice/face recognition **complement** the API-key lock, not replace it:

| Layer | What it does |
|---|---|
| **API-key lock** | Hard gate — no key = 401. The base access control. |
| **Voice verification** | "Is it your voice?" — adds a biometric check. |
| **Face recognition** | "Is it your face?" — adds a biometric check. |

**Recommended setup:**
- **API key** = always required (base gate).
- **Voice + face** = additional verification for sensitive actions or
  for a hands-free "it's me" experience.
- **Never rely on biometrics alone** for high-stakes actions — combine
  with the key.

## Part 4 — Honest reality on the tablet

- **Voice recognition** is **feasible on the tablet** — speaker
  verification models are relatively light and run on CPU.
- **Face recognition** is **heavier** — needs a camera source and more
  compute. On the tablet it's possible but slower; for a smooth
  experience, a **desktop/laptop with a webcam** is better.
- Both are **self-hosted and private** — your voiceprint/face embedding
  stays on your device.
- These are **add-ons** — Jarvis's core (chat, memory, skills,
  alerts) works without them. Add them when you need biometric access.

## Bottom line
- **Voice recognition:** ✅ Yes — WeSpeaker / 3D-Speaker /
  voice-verification service. Feasible on the tablet.
- **Face recognition:** ✅ Yes — InsightFace / CompreFace / DeepFace.
  Heavier; best on a desktop with a webcam.
- **Both:** complement the API-key lock for "only I can access it,"
  but **don't rely on biometrics alone** for sensitive actions —
  combine with the key, and keep biometric data local.
