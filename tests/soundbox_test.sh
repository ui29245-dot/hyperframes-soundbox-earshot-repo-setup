#!/usr/bin/env bash
# Starts soundbox, checks its MCP tools and makes one spoken line: tests/speech.wav
cd "$(dirname "${BASH_SOURCE[0]}")/.." && . ./env.sh
node soundbox/src/server/dist/cli.js --host 127.0.0.1 > /dev/null 2>&1 & pid=$!
trap 'kill $pid' EXIT
curl -s --retry 20 --retry-connrefused --retry-delay 1 -o /dev/null http://127.0.0.1:17494/api/health
earshot/.venv/bin/python - <<'P'
import asyncio
from mcp import Client
async def m():
    async with Client("http://127.0.0.1:17494/mcp") as c:
        print("mcp tools:", len((await c.list_tools()).tools))
asyncio.run(m())
P
curl -sS --fail-with-body -m 90 -o tests/speech.wav -H 'content-type: application/json' http://127.0.0.1:17494/v1/audio/speech \
  -d '{"model":"audiocpp-kokoro","input":"Your tools are ready.","voice":"default","response_format":"wav"}' || { cat tests/speech.wav; exit 1; }
ffprobe -v error -show_entries stream=codec_name,sample_rate,duration -of csv tests/speech.wav
