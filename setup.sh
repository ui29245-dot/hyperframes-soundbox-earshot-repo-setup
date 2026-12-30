#!/usr/bin/env bash
# Installs hyperframes and earshot inside this folder only. Needs Node 22.19+, uv and ffmpeg.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
. ./env.sh
npm --prefix hyperframes ci --no-fund
[ -x earshot/.venv/bin/python ] || uv venv --python '>=3.11' earshot/.venv
uv pip install --python earshot/.venv/bin/python -r earshot/requirements.txt
hyperframes --version
earshot --version
