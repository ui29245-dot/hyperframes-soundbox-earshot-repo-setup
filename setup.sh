#!/usr/bin/env bash
# Installs hyperframes, earshot, soundbox (Mirli) and their agent skills inside this folder only.
# Needs Node 22.19+, uv, git and ffmpeg. Logs go to logs/.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
. ./env.sh
mkdir -p logs soundbox .claude/skills
HF_REF=v0.10.82
SB_REF=aa7a3bab2cd18ef7248946f977f56b2e2f13879c
ES_REF=613c86743cc912c1dbbbf7a8c54ac472184b5b05

fetch() { # url ref dir [sparse paths]: one commit, no history
  local url=$1 ref=$2 dir=$3; shift 3
  [ -f "$dir/.fetched" ] && [ "$(cat "$dir/.fetched")" = "$ref" ] && return
  git init -q "$dir"
  if [ $# -gt 0 ]; then git -C "$dir" sparse-checkout set "$@"; fi
  git -C "$dir" fetch -q --depth 1 --filter=blob:none "$url" "$ref"
  git -C "$dir" -c advice.detachedHead=false checkout -q FETCH_HEAD
  echo "$ref" > "$dir/.fetched"
}

install_hyperframes() {
  npm --prefix hyperframes ci --no-fund
  fetch https://github.com/heygen-com/hyperframes "$HF_REF" .cache/hyperframes skills
  for s in hyperframes hyperframes-cli hyperframes-registry media-use reverse-any-video style-sampling slideshow figma; do
    rm -rf ".claude/skills/$s"; cp -r ".cache/hyperframes/skills/$s" .claude/skills/
  done
}
install_earshot() {
  [ -x earshot/.venv/bin/python ] || uv venv --python '>=3.11' earshot/.venv
  uv pip install --python earshot/.venv/bin/python --extra-index-url https://download.pytorch.org/whl/cpu \
    --index-strategy unsafe-best-match -r earshot/requirements.txt
  fetch https://github.com/Leonxlnx/earshot "$ES_REF" .cache/earshot skills
  for s in earshot real-sound; do rm -rf ".claude/skills/$s"; cp -r ".cache/earshot/skills/$s" .claude/skills/; done
  earshot doctor --fetch   # the two listening models, about 1.1 GB
}
install_soundbox() {
  fetch https://github.com/mirli-ai/soundbox "$SB_REF" soundbox/src
  ( cd soundbox/src
    npm ci --workspace app --workspace server --include-workspace-root=false --no-fund
    npm run build --workspace app
    rm -rf server/web; cp -r app/dist server/web
    npm run build --workspace server )
  mirli model install audiocpp --version v0.9.10-preview
  mirli pull audiocpp-kokoro   # speech, 181 MB, Apache-2.0
}

fail=0; pids=()
for t in hyperframes earshot soundbox; do ( set -e; "install_$t" ) > "logs/$t.log" 2>&1 & pids+=("$t:$!"); done
for p in "${pids[@]}"; do
  if wait "${p#*:}"; then echo "ok      ${p%%:*}"; else echo "FAILED  ${p%%:*} (see logs/${p%%:*}.log)"; fail=1; fi
done
exit $fail
