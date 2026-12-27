# MORE-POWERFUL-TOOLS.md — OpenUltron + high-value GitHub tools for Jarvis

More GitHub projects that **increase Jarvis's powers**, installed into the
Jarvis environment. Each is open-source, verified, and documented with
honest install + use notes.

---

## 1. OpenUltron — voice assistant (built on OpenJarvis)

**Repo:** `Open-Ultron/OpenUltron` (MIT) · ~7 stars, but the most relevant
project here — it is a voice AI companion **built directly on
Stanford's OpenJarvis**, so it extends Jarvis's voice + HUD abilities.

**What it adds:**
- **Speaker-locked voice assistant** — learns your voiceprint; ignores
  the TV / strangers. Say a wake word, ask, it answers out loud.
- **Offline wake-word detection** + `faster-whisper` transcription
- **WebGL2 "neural orb" HUD** — a live visual interface
- **Zero-cost cloud + offline brain** — routes free NVIDIA Nemotron /
  OpenRouter tiers first, falls back to local Ollama models
- **Loopback isolation** — everything bound to localhost; secret
  redaction; spoken confirmation for sensitive actions

**Install (desktop — macOS/Linux/WSL2/Windows):**
```bash
curl -fsSL https://codeWithNitish01.github.io/OpenUltron/install.sh | bash
```
Then run:
```bash
ultron
```
The installer pulls uv, the venv, Ollama, and a starter model. First
launch asks you to read 3 phrases to learn your voice.

**On the tablet (Termux):** OpenUltron is a **desktop** project — it needs
a real OS + WebGL. It is **not** a Termux/tablet install. Use it on a
PC/laptop; keep Jarvis itself on the tablet.

> **Security note (verified by a third-party scan):** a security scanner
> could not fully clear the project (skipped many files, "do not
> install" overall). The warnings were in Docker/build/docs files, not
> proof of harm — but **review it before running**, and don't connect
> your main email initially.

---

## 2. mem0 — memory layer for agents

**Repo:** `mem0ai/mem0` (Apache-2.0) · ~69k stars · the crowd-favourite
**memory layer for AI agents**.

**What it adds:** persistent, searchable memory across sessions — user,
session, and agent state. Jarvis already has memory; mem0 can extend it
with a mature, well-tested backend.

**Install:**
```bash
~/jarvis-venv/bin/pip install mem0ai
```
**Use:** mem0 exposes a simple add/search API and an MCP server, so
Jarvis can use it as an additional memory backend.

---

## 3. cognee — self-hosted knowledge-graph memory

**Repo:** `topoteretes/cognee` (Apache-2.0) · ~33k stars · turns
documents, code, and conversations into a **self-hosted knowledge
graph** that agents can search and reuse. Runs locally on small CPU
models, **no API key needed**.

**What it adds:** a richer, graph-based memory — complements Jarvis's
built-in knowledge graph.

**Install:**
```bash
~/jarvis-venv/bin/pip install cognee
```
**Use:** `cognee.remember / recall / improve / forget` API, plus an MCP
server (`cognee-mcp`) for any MCP-compatible agent.

---

## 4. github/github-mcp-server — GitHub control

**Repo:** `github/github-mcp-server` (MIT) · ~35k stars · the official
GitHub MCP server.

**What it adds:** Jarvis can **read repos/code, manage issues and pull
requests, check GitHub Actions runs, and view security findings**
(Dependabot alerts) — directly through GitHub.

**Install:** it's a remote MCP server — connect it via Jarvis's MCP
support:
```bash
jarvis add github
```
> **Tip:** start with **read-only mode** and a token limited to the
> repos you care about.

---

## 5. mcp-memory-service — shared multi-agent memory

**Repo:** `doobidoo/mcp-memory-service` (Apache-2.0) · persistent memory
for multi-agent pipelines with REST API, knowledge graph, and
autonomous consolidation. Embeddings run **locally via ONNX**.

**Install:**
```bash
~/jarvis-venv/bin/pip install "mcp-memory-service[sqlite]"
```
**Use:** `memory server --http` → REST at `localhost:8000`; or as an MCP
server. Binds to localhost by default (safe).

---

## How Jarvis uses these

All of these plug into Jarvis via:
- **pip** (mem0, cognee, mcp-memory-service) → install into the Jarvis
  venv, then call via `shell_exec` / `code_interpreter`.
- **MCP** (github-mcp-server, cognee-mcp, mcp-memory-service) → connect
  with `jarvis add <name>`.
- **OpenUltron** → separate desktop app, built on the same OpenJarvis
  stack.

Jarvis can **install and run** each on your request, with its
confirmation gate for anything that touches the system or network.

## Honest scope
- These **extend** Jarvis; they don't replace it.
- Some are best used on a **desktop/laptop** (OpenUltron needs WebGL;
  mem0/cognee/github-mcp are fine anywhere Jarvis runs).
- Always **review** a project before connecting it to sensitive data
  (email, finances, real accounts).
