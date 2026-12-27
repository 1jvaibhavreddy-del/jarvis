# GOLDMINE-SKILLS.md — game theory, gamedev, science & engineering skill goldmines

A sweep of high-star GitHub skill repositories added to
`config/config.toml`. Sync with `jarvis skill sync` (on the device,
once Jarvis is running).

---

## Game theory & strategy

| Source | What it adds |
|---|---|
| **raphael-y7/game-theory-skill** | 博弈论 — 16 capability cards distilled from Fudenberg & Tirole: game modeling, equilibria, signaling, mechanism design, auctions, bargaining. Single/pack modes. |
| **bestagentkits/agency-skills** | **strategy-duel-agent** — live strategy duels using game theory + the 36 Chinese stratagems, Nash equilibrium checks, adversarial reasoning. Plus specialist agents. |

## Game development

| Source | What it adds |
|---|---|
| **gamedev-skills/awesome-gamedev-agent-skills** | **82 game-dev skills** across 12 engines (Godot, Unity, Unreal, Bevy, Phaser, three.js, Roblox) with a router that picks what a project needs. Includes a "Game Loop" that turns an idea into a playable game. |

## Science & research

| Source | What it adds |
|---|---|
| **K-Dense-AI/scientific-agent-skills** | 22 scientific workflow skills — research, experiments, data analysis. |

## Engineering (the biggest goldmines)

| Source | Stars | What it adds |
|---|---|---|
| **mattpocock/skills** | ~323k | The most-installed engineering skills on skills.sh — TDD, PRD generation, architecture improvement, git safety, ubiquitous language. |
| **obra/superpowers** | ~317k | A skills framework + development method (Anthropic-verified). |
| **anthropics/skills** | ~194k | Anthropic's official example + document skills, plus the Agent Skills spec and template. |
| **addyosmani/agent-skills** | ~126k | Production engineering skills. |
| **wshobson/agents** | ~44k | 23-skill agent collection. |

## Marketing

| Source | Stars | What it adds |
|---|---|---|
| **coreyhaines31/marketingskills** | ~68k | Marketing skills for real workflows. |

---

## How to use

```bash
jarvis skill sync          # install/update from ALL configured sources
jarvis skill sync mattpocock   # sync one source
jarvis skill list          # see what's installed
```

Skills load on-demand (progressive disclosure) — Jarvis activates the
right one only when a task matches, so adding many costs little
context until used.

## Honest note

- **Stars reflect popularity, not safety.** Review any skill's
  scripts/permissions before relying on it.
- These are **instruction-based skills** (SKILL.md) — they teach
  Jarvis *how* to work, not code that runs unreviewed.
- The engineering goldmines (mattpocock, superpowers, anthropics,
  addyosmani) are the highest-value additions for coding and
  software-engineering tasks.
