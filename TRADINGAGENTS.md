# TRADINGAGENTS.md — Install & use TradingAgents with Jarvis

**TradingAgents** (`TauricResearch/TradingAgents`, Apache-2.0, ~127k stars)
is an open-source **multi-agent LLM financial trading framework**. It
simulates a trading firm: analyst agents study fundamentals, sentiment,
news, and technicals; a bullish and bearish researcher debate; a trader
proposes a trade; a risk team challenges it; and a portfolio manager
approves or rejects.

> **What it is:** a research / analysis framework. The portfolio manager
> executes on a **simulated exchange** — it is **not** a money machine,
> and the authors explicitly recommend **against using real money**.
> Backtest results depend on model, settings, period, and data quality.

> **Install note:** TradingAgents is now a **TypeScript/Node** project
> (v1.0.4), not a Python package. It installs via **npm**, not pip.

---

## Install (npm, global)

Requires **Node.js 22+**. On the tablet (Termux) you'd install Node
first (`pkg install nodejs`), then:

```bash
npm install -g @tauric/tradingagents
```

**Verify:**
```bash
tradingagents --help
```

**Alternative (one-line installer):**
```bash
curl -fsSL https://tauric.ai/tradingagents/install.sh | sh
```

**Alternative (from source):**
```bash
git clone https://github.com/TauricResearch/TradingAgents.git ~/TradingAgents
cd ~/TradingAgents
npm install
npm run build
```

## Configure a model provider

TradingAgents needs an LLM. It supports **15+ providers** including
OpenAI, Anthropic, Google, DeepSeek, OpenRouter, and
**OpenAI-compatible self-hosted models**.

**Best fit for Jarvis (free, local):** point it at your **llama.cpp**
server (OpenAI-compatible). Set the provider to an OpenAI-compatible
endpoint:

```bash
export OPENAI_API_KEY="local"
export OPENAI_BASE_URL="http://localhost:8080/v1"   # your llama-server
```

Then select the OpenAI provider in the CLI and pick your local model.

**Cloud providers** (if you have a key): OpenAI, Anthropic, Google,
DeepSeek, OpenRouter.

## Usage

### Interactive CLI
```bash
tradingagents
```
Walks through: ticker → analysis date → language → analysts → research
depth → LLM provider → model → thinking config.

### One-off question (scripted)
```bash
tradingagents -p "Analyze NVDA for 2026-09-01"
```

### From Jarvis
Jarvis can run TradingAgents via its `shell_exec` tool (it's a command
on the system):
- *"Run TradingAgents on NVDA with my local model"*
- *"Give me a TradingAgents analysis of AAPL"*

Jarvis executes the framework and reports the decision + sources.

## Key facts

- **Markets:** anything Yahoo Finance covers (AAPL, NVDA, BTC-USD,
  plus exchange suffixes like `AZN.L`, `7203.T`).
- **Data:** Yahoo Finance (default, no key), Alpha Vantage (free tier),
  FRED (macro), SEC EDGAR (filings, no key).
- **The agent team:** Fundamental / Sentiment / News / Technical
  analysts → Bull vs Bear debate → Trader → Risk team → Portfolio manager.
- **Sources:** every figure is cited to its data source.
- **Cost:** each run makes many model calls. A **local llama.cpp** model
  is free; cloud models cost per call.

## Responsible use

- The portfolio manager trades on a **simulated exchange** — it does not
  connect to real brokers.
- Connecting decisions to a real broker is **your own code and your own
  risk**.
- The authors recommend **against using real money** with the output.
- Results are **not deterministic** and depend on model/settings/data.
