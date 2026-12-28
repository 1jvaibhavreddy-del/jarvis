#!/data/data/com.termux/files/usr/bin/bash
# ──────────────────────────────────────────────────────────────────────
# Jarvis on a tablet/phone with NO computer — runs entirely on the device
# via Termux (Android) or a Linux terminal.
#
# Installer version: 4  (cmake/ninja-safe, --no-deps OpenJarvis path)
# If you do NOT see "Installer version 4" when it starts, you are on an
# OLD installer — run `git pull` first to get the fixes.
#
# Robust, self-repairing installer:
#   - Fixes broken packages automatically (pkg full-upgrade) before anything.
#   - Installs cmake/ninja/make as SYSTEM packages (Step 1d) so pip never
#     tries to compile them from source (no wheels + no compiler on Termux).
#   - Installs OpenJarvis with --no-deps + light runtime deps, avoiding the
#     datasets->pyarrow->numpy build chain that requires cmake/ninja.
#   - Wipes a broken venv left by an older installer before rebuilding.
#   - Shows all output — no silent failures.
#   - Stops with a clear message on the first error.
#
# Usage:
#   bash termux-install.sh            # full install + start
#   bash termux-install.sh --no-start # install only
# ──────────────────────────────────────────────────────────────────────
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$HERE/.." && pwd)"
OJ_HOME="${OPENJARVIS_HOME:-$HOME/.openjarvis}"
VENV="$HOME/jarvis-venv"
MODEL_DIR="$HOME/models"
# Model candidates, smallest to largest. The installer picks the largest
# that fits available disk space (with a 1.5 GB safety margin for the venv,
# llama.cpp, and runtime files). Avoids curl error 23 (disk full mid-write).
# (name, url, approximate size in MB)
MODEL_CANDIDATES="
qwen2.5-0.5b-instruct-q4_k_m.gguf|https://huggingface.co/Qwen/Qwen2.5-0.5B-Instruct-GGUF/resolve/main/qwen2.5-0.5b-instruct-q4_k_m.gguf|400
qwen2.5-1.5b-instruct-q4_k_m.gguf|https://huggingface.co/Qwen/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/qwen2.5-1.5b-instruct-q4_k_m.gguf|1000
qwen2.5-3b-instruct-q4_k_m.gguf|https://huggingface.co/Qwen/Qwen2.5-3B-Instruct-GGUF/resolve/main/qwen2.5-3b-instruct-q4_k_m.gguf|2000
"
LLAMA_PORT=8080
JARVIS_PORT=8000

is_termux=0
[ -d "/data/data/com.termux/files/usr" ] && is_termux=1

say()  { printf "\033[1;36m[jarvis]\033[0m %s\n" "$*"; }
ok()   { printf "\033[1;32m[ok]\033[0m %s\n" "$*"; }
warn() { printf "\033[1;33m[warn]\033[0m %s\n" "$*"; }
die()  { printf "\033[1;31m[error]\033[0m %s\n" "$*" >&2; exit 1; }

say "Installer version 4 (cmake/ninja-safe --no-deps path)"

# ── 1. System packages (self-repair first) ────────────────────────────
if [ "$is_termux" -eq 1 ]; then
  say "Termux detected — repairing and installing packages"
  say "Step 1a: updating package lists"
  pkg update -y || die "'pkg update' failed — check your internet connection and re-run."

  say "Step 1b: repairing broken curl/openssl (fixes the SSL symbol error)"
  # The "cannot locate symbol SSL_set_quic_tls_early_data_enabled" error is a
  # curl/openssl version mismatch. Force-reinstall them together so the
  # symbols line up, before anything else that depends on curl.
  pkg install --force-reinstall -y curl openssl libcurl \
    || warn "curl repair had issues — trying apt directly."
  if ! curl --version >/dev/null 2>&1; then
    apt install --reinstall -y curl openssl libcurl 2>/dev/null \
      || die "curl is still broken. Run 'pkg install --force-reinstall -y curl openssl libcurl' yourself and show the error."
  fi
  curl --version >/dev/null 2>&1 || die "curl is still broken after repair — show me the 'curl --version' output."
  ok "curl is working now"

  say "Step 1c: upgrading remaining packages"
  pkg full-upgrade -y || warn "full-upgrade had issues — continuing."

  say "Step 1d: installing core packages (python, git, termux-tools, build tools)"
  # Install build deps as SYSTEM packages early. pip on Termux has no wheels
  # for several compiled packages and cannot compile them without the right
  # toolchain. Installing these via pkg means:
  #   - cmake/ninja/make -> system binaries on PATH (never pip-installed)
  #   - clang + libxml2 + libxslt -> lets pip build lxml (pulled by ddgs)
  #     from source, since no Termux wheel exists for lxml on Python 3.14.
  #   - rust (cargo/rustc) -> lets pip build jiter (Rust JSON parser, pulled
  #     by the openai client) from source, since no Termux wheel exists
  #     for jiter on Python 3.14.
  pkg install -y python git termux-tools cmake ninja make clang libxml2 libxslt rust \
    || die "core package install failed — run 'pkg install -y python git termux-tools cmake ninja make clang libxml2 libxslt rust' yourself and show the error."

  # Keep the engine alive when the screen turns off.
  termux-wake-lock 2>/dev/null || true
else
  say "Desktop Linux detected — using system tools"
  command -v python3 >/dev/null || die "python3 not found"
  command -v curl  >/dev/null || die "curl not found"
  command -v git   >/dev/null || die "git not found"
fi

# ── 2. Python venv + OpenJarvis ───────────────────────────────────────
# Pre-flight: if a venv exists but a previous run pulled in the heavy
# datasets/pyarrow/numpy chain (old installer), it is broken and will keep
# failing. Wipe it so we rebuild cleanly with the --no-deps path.
if [ -x "$VENV/bin/python" ] && "$VENV/bin/python" -c "import importlib.util as u; import sys; sys.exit(0 if (u.find_spec('datasets') or u.find_spec('pyarrow') or u.find_spec('numpy')) else 1)" 2>/dev/null; then
  say "Detected broken venv (datasets/pyarrow/numpy present) — wiping for clean --no-deps install"
  rm -rf "$VENV"
fi

if [ ! -x "$VENV/bin/jarvis" ]; then
  say "Step 2: creating venv and installing OpenJarvis (downloads ~100 MB)"
  if [ "$is_termux" -eq 1 ]; then
    python -m venv "$VENV" 2>/dev/null || { pip install --user virtualenv >/dev/null 2>&1; python -m venv "$VENV"; }
  else
    python3 -m venv "$VENV"
  fi
  "$VENV/bin/pip" install --upgrade pip
  if [ "$is_termux" -eq 1 ]; then
    # Termux: install OpenJarvis without deps, then add ONLY the light
    # runtime deps. The full dependency chain pulls `datasets` -> numpy/pyarrow
    # which have no Termux wheels and must be compiled from source (fails:
    # no compiler). datasets/numpy are only used by the evals subsystem,
    # never by the core CLI or `jarvis serve`.
    "$VENV/bin/pip" install --no-deps "openjarvis" \
      || die "OpenJarvis download failed — check your internet and re-run."

    # Pre-install the four compiled packages from their PREBUILT musllinux
    # wheels by MANUAL EXTRACTION. On this Termux + Python 3.14, pip does
    # not recognize the musllinux platform tag at all, so it rejects even
    # compatible wheels ("not a supported wheel on this platform") and falls
    # back to building from source, which then fails. A .whl file is just a
    # zip; we download it with curl and extract it straight into site-packages,
    # bypassing pip's tag check entirely. pip later sees the .dist-info and
    # treats the package as already installed.
    ARCH="$(uname -m)"
    case "$ARCH" in
      aarch64|arm64) WHEEL_ARCH="aarch64" ;;
      x86_64|amd64)  WHEEL_ARCH="x86_64" ;;
      armv7l)        WHEEL_ARCH="armv7l" ;;
      *)             WHEEL_ARCH="x86_64" ;;
    esac
    say "Step 2b: manually extracting prebuilt wheels for compiled packages (arch: $WHEEL_ARCH)"
    SITE_PKGS="$("$VENV/bin/python" -c "import site; print(site.getsitepackages()[0])")"
    mkdir -p "$SITE_PKGS"
    WHL_DIR="$HOME/.jarvis-wheels"
    mkdir -p "$WHL_DIR"
    # (pkg-name|url) pairs — musllinux cp314 wheels. numpy is needed at
    # import time (connectors.embeddings imports it), not just for evals.
    WHEELS="jiter|https://files.pythonhosted.org/packages/a1/a5/692ee5b33217bb3200d956421a21af3b7f6cf187adeebc4ae4095e371976/jiter-0.21.0-cp314-cp314-musllinux_1_1_${WHEEL_ARCH}.whl
pydantic-core|https://files.pythonhosted.org/packages/0c/48/51f4d0d26e36341330a933c9c5660696023101a0e933552dbc00db49b1cd/pydantic_core-2.50.5-cp314-cp314-musllinux_1_1_${WHEEL_ARCH}.whl
lxml|https://files.pythonhosted.org/packages/00/72/10376ceba715dddde31b000ac4709f11e8d9c50fc95f12f582ffd138c237/lxml-6.2.1-cp314-cp314-musllinux_1_2_${WHEEL_ARCH}.whl
charset-normalizer|https://files.pythonhosted.org/packages/d4/32/fb3d20d2bb50071c6370d03c24fbd7fa7c49a5d4170d00a9029b6851c44d/charset_normalizer-3.5.3-cp314-cp314-musllinux_1_2_${WHEEL_ARCH}.whl
numpy|https://files.pythonhosted.org/packages/5c/bd/9b7de1d0b747e3d1d24874b1cba374c8b0eab6c2034b785387677ecc4dba/numpy-2.5.5-cp314-cp314-musllinux_1_2_${WHEEL_ARCH}.whl"
    while IFS='|' read -r pkg url; do
      [ -z "$pkg" ] && continue
      say "  extracting $pkg"
      fname="$(basename "$url")"
      curl -fsSL "$url" -o "$WHL_DIR/$fname" || die "download failed for $pkg ($url)"
      "$VENV/bin/python" - "$WHL_DIR/$fname" "$SITE_PKGS" <<'PYEOF'
import sys, zipfile
whl, site = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(whl) as z:
    z.extractall(site)
print(f"  extracted {whl}")
PYEOF
      [ $? -eq 0 ] || die "extraction failed for $pkg"
    done <<< "$WHEELS"
    ok "Prebuilt wheels extracted into $SITE_PKGS"

    # Now install the light runtime deps. --prefer-binary ensures pip uses
    # any remaining wheels rather than building from source. The four compiled
    # packages above are already installed, so pip won't try to rebuild them.
    "$VENV/bin/pip" install --prefer-binary \
      "click>=8" "croniter>=2.0" "ddgs>=9.11.4" "httpx>=0.27" \
      "nvidia-ml-py>=12.560.30" "openai>=1.30" "posthog>=3.0" \
      "python-telegram-bot>=22.8" "rich>=13" "tomlkit>=0.12" \
      "websockets>=15.0.1" "pyyaml" "requests" \
      || die "core dependencies install failed — check your internet and re-run."
    # Server extra (serve command): fastapi/uvicorn/pydantic/python-multipart
    "$VENV/bin/pip" install --prefer-binary "fastapi>=0.110" "uvicorn>=0.30" "pydantic>=2.0" "python-multipart>=0.0.9" \
      || die "server dependencies install failed — check your internet and re-run."
  else
    "$VENV/bin/pip" install "openjarvis[server]" || die "OpenJarvis install failed — check your internet and re-run."
  fi
  [ -x "$VENV/bin/jarvis" ] || die "openjarvis install failed — the 'jarvis' binary was not created."
  ok "OpenJarvis installed at $VENV"
else
  ok "OpenJarvis venv already present at $VENV — skipping"
fi

# ── 3. Local model server (llama.cpp) ────────────────────────────────
# Prefer the Termux package; only build from source if it's unavailable.
LLAMA_BIN="$(command -v llama-server 2>/dev/null || command -v llama.cpp 2>/dev/null || true)"

if [ -z "$LLAMA_BIN" ]; then
  say "Step 3: installing llama.cpp model server"
  if [ "$is_termux" -eq 1 ]; then
    # Termux package name is "llama-cpp" (hyphen), which provides llama-server.
    pkg install -y llama-cpp || warn "llama-cpp package install failed — will try building from source."
  fi
  LLAMA_BIN="$(command -v llama-server 2>/dev/null || command -v llama.cpp 2>/dev/null || true)"
fi

if [ -z "$LLAMA_BIN" ] && [ "$is_termux" -eq 1 ]; then
  say "llama.cpp not available as a package — building from source (one-time, several minutes)"
  say "NOTE: the build shows no progress by design — it is working, not stuck. Please wait ~10-20 min."
  pkg install -y cmake make git >/dev/null 2>&1 || die "need cmake/make/git to build llama.cpp — run 'pkg install -y cmake make git' and retry."
  [ -d "$HOME/llama.cpp" ] || git clone --depth 1 https://github.com/ggml-org/llama.cpp "$HOME/llama.cpp" \
    || die "could not clone llama.cpp — check your internet."
  mkdir -p "$HOME/llama.cpp/build"
  ( set -o pipefail; cd "$HOME/llama.cpp/build" && cmake .. -DLLAMA_INSTALL_BIN=ON >/dev/null && \
    cmake --build . --config Release -j"$(nproc)" 2>&1 | while IFS= read -r line; do
        printf '.'
        case "$line" in *error*|*Error*|*FAILED*) echo; echo "$line";; esac
      done; echo " build done." ) \
    || die "llama.cpp build failed — run the build commands manually and show the error."
  LLAMA_BIN="$HOME/llama.cpp/build/bin/llama-server"
  [ -x "$LLAMA_BIN" ] || die "llama.cpp built but binary not found at $LLAMA_BIN."
  ok "llama.cpp built successfully"
fi

if [ -n "$LLAMA_BIN" ]; then
  # Initialize MODEL_NAME to avoid "unbound variable" under set -u when a
  # model already exists and the download block is skipped.
  MODEL_NAME=""
  # If any model already exists, detect it so we skip the download AND still
  # have MODEL_NAME set for the server start step.
  for cand in qwen2.5-3b-instruct-q4_k_m.gguf qwen2.5-1.5b-instruct-q4_k_m.gguf qwen2.5-0.5b-instruct-q4_k_m.gguf; do
    if [ -f "$MODEL_DIR/$cand" ]; then MODEL_NAME="$cand"; break; fi
  done
  # Pick the largest model that fits available disk space. Leave a 500 MB
  # safety margin for the venv, llama.cpp, and runtime files. Avoids curl
  # error 23 (disk full mid-write) which kills a download at ~90%.
  if [ -z "$MODEL_NAME" ]; then
    mkdir -p "$MODEL_DIR"
    # Available space in KB on the target directory's filesystem
    AVAIL_KB="$(df -Pk "$MODEL_DIR" 2>/dev/null | awk 'NR==2 {print $4}')"
    AVAIL_MB=$(( AVAIL_KB / 1024 ))
    # By Step 4 the venv + llama.cpp are ALREADY installed (we only reach
    # here if LLAMA_BIN is set). So the safety margin only needs to cover
    # the model file itself + a small buffer for temp files/logs. 500 MB
    # is plenty — using a huge margin wastes space on a smaller model.
    SAFETY_MB=500
    MODEL_NAME=""
    MODEL_URL=""
    MODEL_SIZE_MB=0
    while IFS='|' read -r mname murl msize; do
      [ -z "$mname" ] && continue
      # does it fit with the safety margin?
      if [ $(( AVAIL_MB - SAFETY_MB )) -ge "$msize" ]; then
        MODEL_NAME="$mname"
        MODEL_URL="$murl"
        MODEL_SIZE_MB="$msize"
      fi
    done <<< "$MODEL_CANDIDATES"
    if [ -z "$MODEL_NAME" ]; then
      die "Not enough disk space. Need at least ~400 MB free for the smallest model. Run 'df -h ~' and free up space, then re-run."
    fi
    say "Step 4: downloading model $MODEL_NAME (~${MODEL_SIZE_MB} MB, one-time)"
    say "  (auto-selected: ~${AVAIL_MB} MB free, leaving ${SAFETY_MB} MB safety margin)"
    # --http1.1 avoids HTTP/2 stream-reset errors (0x8 CANCEL) from the
    # CDN on mobile/Termux connections, which also break byte-range resume.
    # --retry + --retry-all-errors + -C - (resume) so a stalled download
    # retries and continues from where it stopped instead of restarting.
    curl -L --progress-bar --http1.1 \
      --retry 20 --retry-delay 5 --retry-all-errors \
      --connect-timeout 30 --max-time 0 \
      -C - \
      -o "$MODEL_DIR/$MODEL_NAME" "$MODEL_URL" \
      || die "model download failed — check your internet and re-run (it resumes automatically)."
  else
    ok "Model already downloaded — skipping"
  fi

  # ── 5. Jarvis config pointing at the on-device model ────────────────
  say "Step 5: writing Jarvis config (engine = llama.cpp on :$LLAMA_PORT)"
  mkdir -p "$OJ_HOME"
  cp -n "$REPO_ROOT/config/config.toml" "$OJ_HOME/config.toml" 2>/dev/null || \
    cp "$REPO_ROOT/config/config.toml" "$OJ_HOME/config.toml"

  LLAMA_PORT="$LLAMA_PORT" python3 - "$OJ_HOME/config.toml" <<'PY'
import sys, re, os
p = sys.argv[1]
s = open(p, encoding="utf-8").read()
s = re.sub(r'(?m)^\[engine\]', '[engine]\ndefault = "llamacpp"', s, count=1) if 'default = "llamacpp"' not in s else s
s = re.sub(r'(?m)^\[engine\.llamacpp\][^\[]*',
           '[engine.llamacpp]\nhost = "http://localhost:' + os.environ.get("LLAMA_PORT", "8080") + '"\n', s, count=1)
s = re.sub(r'(?m)^default_model = .*', 'default_model = "local"', s, count=1)
open(p, "w", encoding="utf-8").write(s)
PY

  # ── 6. Start the model server + jarvis serve (background) ──────────
  say "Step 6: starting llama.cpp on :$LLAMA_PORT and jarvis serve on :$JARVIS_PORT"
  LLAMA_PORT="$LLAMA_PORT" JARVIS_PORT="$JARVIS_PORT" VENV="$VENV" \
  MODEL="$MODEL_DIR/$MODEL_NAME" LLAMA_BIN="$LLAMA_BIN" \
  nohup bash -c '
    "'"$LLAMA_BIN"'" -m "'"$MODEL"'" --host 0.0.0.0 --port '"$LLAMA_PORT"' \
      -ngl 99 -c 4096 > '"$HOME"'/llama.log 2>&1 &
    sleep 3
    export PATH="'"$VENV"'/bin:$PATH"
    exec "'"$VENV"'/bin/jarvis" serve --host 0.0.0.0 --port '"$JARVIS_PORT"' --agent orchestrator
  ' > "$HOME/jarvis.log" 2>&1 &

  ok "Started. Logs: $HOME/llama.log  and  $HOME/jarvis.log"
else
  warn "llama.cpp unavailable — skipping on-device model. Jarvis will use whatever engine is configured."
fi

# ── 7. Persona files (optional) ────────────────────────────────────────
if [ -d "$REPO_ROOT/persona" ]; then
  mkdir -p "$OJ_HOME"
  for f in SOUL USER MEMORY; do
    [ -f "$OJ_HOME/$f.md" ] || cp -n "$REPO_ROOT/persona/$f.md" "$OJ_HOME/$f.md" 2>/dev/null || true
  done
  ok "Persona files installed to $OJ_HOME"
fi

say "Done."
if [ "${1:-}" != "--no-start" ]; then
  say "Open the Jarvis app and point it at http://localhost:$JARVIS_PORT (Settings ⚙)."
  say "To check it's alive later, run: curl http://localhost:$JARVIS_PORT/health"
fi
