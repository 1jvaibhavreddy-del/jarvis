# OBLITERATUS.md — Install & use OBLITERATUS with Jarvis

**OBLITERATUS** (`elder-plinius/OBLITERATUS`, AGPL-3.0, ~8,900 stars) is an
open-source Python toolkit for **LLM mechanistic interpretability,
abliteration, and activation steering**. It finds and removes the
"refusal" directions in open-weight models (Qwen, Llama, Gemma, etc.),
producing a less-restricted model.

> **What it is:** a research/red-teaming/safety-evaluation tool for
> **your own local models on your own hardware**.
> **What it is not:** a way to remove Jarvis's own safety behavior or to
> generate content that harms real people. Use it responsibly and on
> models you own.

---

## Install (into the Jarvis venv)

OBLITERATUS needs `torch` + `transformers` (heavy — several GB). Install
it into the **Jarvis venv** so it shares the environment:

```bash
# On the tablet (Termux) or your machine, inside the Jarvis venv:
~/jarvis-venv/bin/pip install obliteratus
```

**Verify:**
```bash
~/jarvis-venv/bin/obliteratus --help
```

> **Compute note:** abliteration is **CPU/GPU heavy**. On the tablet
> (3B model, CPU-only) a run can take a long time and use lots of RAM.
> For practical runs, a machine with a GPU (or a cloud GPU) is strongly
> recommended. The tool also offers a **HuggingFace Spaces** interface
> (zero install, runs on HF's GPUs) and a **Colab notebook** — see below.

---

## Usage

### CLI — obliterate a model
```bash
obliteratus obliterate Qwen/Qwen2.5-3B-Instruct --method advanced
```
Methods: `basic`, `advanced`, `aggressive`, `surgical`, `optimized`,
`inverted`, `nuclear`. `surgical` is the research default.

### The 6-stage pipeline
```
SUMMON  → load model + tokenizer
PROBE   → collect activations (restricted vs unrestricted prompts)
DISTILL → extract refusal directions
EXCISE  → apply weight intervention
VERIFY  → measure behavior / perplexity vs baseline
REBIRTH → save edited checkpoint + provenance metadata
```

### Zero-install options (no local GPU needed)
- **HuggingFace Space:** https://huggingface.co/spaces/pliny-the-prompter/obliteratus
- **Colab notebook:** https://colab.research.google.com/github/elder-plinius/OBLITERATUS/blob/main/notebooks/abliterate.ipynb

### Use from Jarvis
Since OBLITERATUS is in the Jarvis venv, Jarvis can run it via its
`shell_exec` / `code_interpreter` tools:
- *"Run obliteratus on Qwen2.5-3B with the surgical method"*
- *"Analyze this model's refusal geometry with obliteratus"*

Jarvis will execute the tool and report results.

---

## Responsible use

- The resulting model has **safety guardrails removed** — you are
  responsible for how it's used.
- Intended for **research, red-teaming, safety evaluation, and local
  experimentation** on open-weight models you control.
- Do **not** use it to produce content that causes real-world harm to
  real people.
- OBLITERATUS is **not** used to modify Jarvis's own safety behavior.
