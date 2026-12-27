# PSYCHOLOGY-SKILLS-AND-LOYALTY.md — psychology/persuasion skills + loyalty & access control

Two parts: (1) the skill sources added for psychology, persuasion, and
seed-skills; (2) how to make Jarvis **loyal to you only** and **restrict
access so only you can use it**.

---

## Part 1 — Psychology, persuasion & seed-skill sources

Six new GitHub skill sources added to `config/config.toml`. Sync them
with `jarvis skill sync` (on the device, once Jarvis is running).

| Source | What it adds |
|---|---|
| **YannisKiefer/dark-psychology-skills** | 13 negotiation & persuasion skills — trust-from-zero, frame control, objection handling, price anchoring, reading people, walk-away power. MIT. Explicitly **not manipulation** — tactics must work after you explain them. |
| **wondelai/skills** | 50+ business/marketing/UX skills, incl. **influence-psychology** (Cialdini's 7 principles: reciprocity, commitment, social proof, authority, liking, scarcity, unity) with an ethics gate. MIT. |
| **vianneymougang/skills** | **ux-psychology** — 40 psychology-based UI/UX principles (Hick's law, anchoring, chunking, loss aversion) with ethical-guard verdicts. |
| **borghei/Claude-Skills** | **marketing-psychology** — 70+ mental models, behavioral psychology, persuasion, pricing, with a persuasion-vs-manipulation line. |
| **EurekaClaw/seed_skills** | Foundational **seed skills** — math proof techniques, research decomposition, hypothesis generation, paper structure. |
| **Jakeschincariol/seed-skill** | 11 **startup seed skills** — investor updates, business plan, pitch deck, data room, pitch coaching. |

**Sync:**
```bash
jarvis skill sync
```

These load on-demand (progressive disclosure) — Jarvis activates the
right skill only when a task matches, so adding them costs little
context until used.

**Honest note on persuasion skills:** these teach **ethical
persuasion and negotiation**. The sources themselves draw a
persuasion-vs-manipulation line and include ethics guards. They're for
honest influence (sales, negotiation, marketing, UX) — not for
deceiving or exploiting people.

---

## Part 2 — Loyalty to you only + access control

### A. Loyalty — honest, user-loyal replies

Jarvis's loyalty comes from its **persona files** (`~/.openjarvis/`):
- **SOUL.md** — Jarvis's core character (honest, loyal, direct)
- **USER.md** — who you are (your preferences, goals, voice)
- **MEMORY.md** — what it remembers about you and past decisions

**How to enforce honest, loyal replies:**
1. **Write your persona** in `~/.openjarvis/SOUL.md` — e.g.:
   ```
   You are Jarvis, the user's loyal personal assistant. Always be
   honest and direct. Never lie, never sugarcoat to hide the truth,
   never act against the user's interests. If you don't know, say so.
   Give the user the straight answer, then help them act on it.
   ```
2. **Fill in USER.md** with your identity, goals, and preferences so
   Jarvis acts in *your* interest.
3. Jarvis loads these every session, so the persona shapes every reply.

**Honest limitation:** "loyalty" is a persona/behavioral instruction,
not a hard guarantee. The most reliable way to keep Jarvis loyal is
**clear persona instructions + honest memory** — and, for high-stakes
actions, Jarvis's confirmation gate (it asks before risky actions).

### B. Access control — only you can use it

Jarvis has a **built-in API-key lock** that enforces "only I can access
it":

**How it works:**
- `OPENJARVIS_API_KEY` gates **all** `/v1/*` and `/api/*` endpoints.
- Requests without the key, or with a wrong key, get **401 Unauthorized**.
- `check_bind_safety()` **exits** if Jarvis tries to bind to a
  non-loopback address (e.g. your network/cloud) without a key set —
  so it refuses to open to the network without protection.

**Setup:**
```bash
# Generate a strong key
jarvis auth generate-key
# or: openssl rand -hex 32
```
Then set it before starting Jarvis:
```bash
export OPENJARVIS_API_KEY="your-generated-key"
jarvis serve --host 0.0.0.0 --port 8000 --agent orchestrator
```

**Who can access:**
- ✅ **You** — with the key (enter it in the browser, or set it in the
  env).
- ❌ **Anyone else** — without the key, they get **401** and cannot use
  Jarvis.

**How Jarvis "knows" it's you:**
- The **API key** is the gate. Whoever has the key is you (keep it
  private — never share it).
- For extra strength, bind to `127.0.0.1` (localhost only) so only
  processes on the device can reach it — then even someone on your
  network can't connect. If you need LAN/cloud access, keep the key
  required.

### C. Recommended combination
1. **Persona** (SOUL/USER/MEMORY) → loyal, honest, in-your-interest behavior.
2. **API-key lock** → only you can access Jarvis.
3. **Localhost binding** (when possible) → only the device can reach it.
4. **Confirmation gate** → Jarvis asks before risky actions.

Together: **loyal + honest replies, and only you can use it.**
