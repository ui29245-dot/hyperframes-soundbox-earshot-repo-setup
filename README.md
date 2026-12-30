# hyperframes-soundbox-earshot-repo-setup

An isolated, pinned setup of two tools for making videos and sound effects:

- [hyperframes](https://github.com/heygen-com/hyperframes) 0.10.82: renders HTML to MP4 (Apache-2.0)
- [earshot](https://github.com/Leonxlnx/earshot) 1.0.0, commit `613c867`: makes sound effects in code (MIT)

[soundbox / Mirli](https://github.com/mirli-ai/soundbox) was reviewed but is **not installed**: it is slow without a GPU.

## Install and use

Needs Node 22.19+, uv and ffmpeg. Everything installs inside this folder.

```bash
./setup.sh
source env.sh        # in every new shell: sets the paths, turns telemetry and auto-updates off
earshot make "a soft cinematic whoosh" -o whoosh.wav
```

## Tests

```bash
source env.sh
earshot/.venv/bin/python tests/mcp_test.py                                # earshot MCP server: 20 tools
(cd tests/clip && hyperframes check && hyperframes render --output ../test_clip.mp4)
```

Rendering loads GSAP from a CDN, so it needs an internet connection.

## Good to know

- Do not install `earshot` or `soundbox` by name from PyPI or npm: those names belong to other projects.
- No API keys are needed. HeyGen, ElevenLabs and Gemini keys are optional; never commit one.
- hyperframes sends usage data by default. `env.sh` turns that off.
- Soundbox has no password by default, so keep it on localhost. Its models have their own licences: ACE-Step is MIT,
  Stable Audio is free only below $1M yearly revenue.
