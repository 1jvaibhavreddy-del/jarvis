# EDITING-AND-EXPERT-MINDS.md — professional editing + world-class expert minds

Two powerful additions to Jarvis: **professional video-editing skills**
(CapCut and more) and **world-class expert minds** for different kinds
of work. Plus how Jarvis addresses you.

---

## Part 1 — Professional video editing (CapCut + more)

Since Jarvis can access apps and browsers, it can now **edit videos
like a top professional**. Four skill sources added:

| Source | What it adds |
|---|---|
| **renezander030/capcut-cli** | **capcut-edit** — edit CapCut/JianYing projects: subtitles, timing, speed, volume, templates, animations (fade/ken-burns), cut long-form into shorts. |
| **Emp021/capcut-agent** | Edit video **inside CapCut desktop**: cuts, captions, text, flashes, zooms, music, SFX. Can **rebuild a reference edit from raw footage** (matches cuts, captions, music by sound/picture). Backs up before every save. |
| **kmilo93sd/agent-video-editor** | A **YouTube editor's judgment** — pacing, hooks, J/L cuts, captions, audio levels (LUFS), color, thumbnails. Works with **any editor** (CapCut, Premiere, DaVinci, ffmpeg). Includes **128 CC0 sounds + 26 CC0 graphics**. |
| **pcwikiacademy/capcut-agent-skill** | Build/inspect **CapCut desktop timelines** (JSON) — place clips, set timing/speed/volume/scale. |

**What Jarvis can now do:**
- *"Edit this video in CapCut — cut it into shorts, add subtitles"*
- *"Rebuild this reference edit from my raw footage"*
- *"Give me professional pacing/audio levels for this video"*
- Cut, caption, add music/SFX, animate, and format for any platform.

**Requirements:** CapCut desktop (Windows) + ffmpeg + Node/Python
for the CapCut skills. The `agent-video-editor` skill works with any
tool and is the most portable.

---

## Part 2 — World-class expert minds (best minds for different work)

Jarvis can now **think like the best minds in the world** for different
kinds of work. Four persona/expert-mind sources added:

| Source | What it adds |
|---|---|
| **AhmadArifff/agentic-ai-skill** | **14 world-class Expert Personas** with their mental models: **Jeff Bezos** (strategy: Working Backwards, Two-Way Doors), **Werner Vogels** (engineering: Design for Failure), **Charlie Munger** (thinking: Inversion, 25 cognitive biases), **Don Norman** (UX: Affordance, Mental Models), **Seth Godin** (marketing: Purple Cow), **Paul Graham** (execution), **Aaron Ross** (sales), **Patrick Campbell** (pricing), **Ben Thompson** (strategy: Aggregation Theory), and more. |
| **felixgeelhaar/skills** | **32 expert-level skills** as senior thinking partners, grounded in named thinkers (Kahneman, Covey, Cialdini, Munger, Taleb, Tetlock) — thinking, coaching, communication, learning, strategy, etc. Socratic by default. |
| **JasperHG90/persona** | A toolkit to **manage and deploy LLM personas + skills** across any environment — decouple roles (who the AI is) from skills (what it can do). |
| **acnlabs/OpenPersona** | A **4-layer persona framework** (Soul/Body/Faculty/Skill) to create and compose expert personas with safety boundaries. |

**What Jarvis can now do:**
- *"Think this through as Charlie Munger would"* → inversion, bias checklist
- *"Approach this strategy as Jeff Bezos"* → Working Backwards, Day 1 mindset
- *"Review this architecture as Werner Vogels"* → Design for Failure
- *"Give me a Seth Godin take on this marketing"* → Purple Cow, permission marketing
- Swap in the right "best mind" for the task.

**Honest note:** these are **expert personas/mental models** — they
shape how Jarvis reasons, grounded in real thinkers' frameworks. They
are not the actual people, and don't replace real expertise for
high-stakes decisions.

---

## Part 3 — What Jarvis will call you

Added a **"How Jarvis addresses me"** section to `persona/USER.md`:

- **Name:** the name you give Jarvis (edit `USER.md` to set it).
- **Honorific:** **"sir"** (Jarvis's default).
- Jarvis addresses you directly and respectfully using this, unless you
  say otherwise.

**To set your name:** tell Jarvis your name (or edit `~/.openjarvis/USER.md`
on the device), and it will use it from then on.

---

## How to use

```bash
jarvis skill sync          # install/update from ALL configured sources
jarvis skill sync capcut-agent   # sync one source
jarvis skill list          # see what's installed
```

Skills load on-demand — Jarvis activates the right editing skill or
expert mind only when a task matches.
