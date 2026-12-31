# source this before using the tools: keeps everything in this folder, telemetry off
AV="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export HYPERFRAMES_NO_TELEMETRY=1 DO_NOT_TRACK=1 HYPERFRAMES_NO_UPDATE_CHECK=1
export HYPERFRAMES_NO_AUTO_INSTALL=1 HYPERFRAMES_NO_OPTIONAL_INSTALL=1 HYPERFRAMES_SKIP_SKILLS=1
export HYPERFRAMES_CONFIG_DIR="$AV/hyperframes/.config" HYPERFRAMES_CACHE_DIR="$AV/hyperframes/.cache"
[ -x /opt/pw-browsers/chromium_headless_shell ] && export HYPERFRAMES_BROWSER_PATH=/opt/pw-browsers/chromium_headless_shell
export EARSHOT_HOME="$AV/earshot/.cache" NUMBA_CACHE_DIR="$AV/earshot/.cache/numba"
export PATH="$AV/hyperframes/node_modules/.bin:$AV/earshot/.venv/bin:$PATH"
export MIRLI_DATA_DIR="$AV/soundbox/data" MIRLI_UPDATE_CHECK=0
mirli() { node "$AV/soundbox/src/server/dist/cli.js" "$@"; }
export AUDIOCPP_ESPEAK_DATA="$AV/soundbox/espeak/espeakng_loader/espeak-ng-data"
for f in "$AV"/soundbox/espeak/espeakng_loader/libespeak-ng.*; do [ -f "$f" ] && export AUDIOCPP_ESPEAK_LIBRARY="$f"; done; unset f
