# hyperframes-soundbox-earshot-repo-setup

An isolated, pinned setup of three tools for making videos and sound effects:

- [hyperframes](https://github.com/heygen-com/hyperframes) 0.10.82: renders HTML to MP4 (Apache-2.0)
- [earshot](https://github.com/Leonxlnx/earshot) 1.0.0, commit `613c867`: makes sound effects in code and describes audio (MIT)
- [soundbox / Mirli](https://github.com/mirli-ai/soundbox) 0.11.0, commit `aa7a3ba`: local speech, music and sound models (MIT)

`setup.sh` also puts the hyperframes and earshot agent skills in `.claude/skills/` (this project only).

## Install and use

Needs Node 22.19+, uv, git and ffmpeg. Everything installs inside this folder, about 4.5 GB.

```bash
./setup.sh
source env.sh        # in every new shell: sets the paths, turns telemetry and auto-updates off
earshot make "a soft cinematic whoosh" -o whoosh.wav
mirli --host 127.0.0.1    # soundbox: app and API at http://127.0.0.1:17494, MCP at /mcp
```

Soundbox comes with one model, Kokoro (speech, Apache-2.0). Add music with `mirli pull audiocpp-ace-step` (5.8 GB, MIT);
without a GPU it takes minutes per clip.

## Tests

```bash
source env.sh
earshot/.venv/bin/python tests/mcp_test.py                                # earshot MCP server: 20 tools
tests/soundbox_test.sh                                                    # soundbox: 53 MCP tools, one spoken line
(cd tests/clip && hyperframes check && hyperframes render --output ../test_clip.mp4)
```

Rendering loads GSAP from a CDN, so it needs an internet connection.

## Good to know

- Do not install `earshot` or `soundbox` by name from PyPI or npm: those names belong to other projects.
- No API keys are needed. HeyGen, ElevenLabs and Gemini keys are optional; never commit one.
- hyperframes sends usage data by default. `env.sh` turns that off.
- Soundbox has no password by default, so keep it on localhost. Its models have their own licences: ACE-Step is MIT,
  Stable Audio is free only below $1M yearly revenue.
