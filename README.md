# OpenCode on Render

Runs the official OpenCode 2.4.6 Docker image (`ghcr.io/anomalyco/opencode:2.4.6`)
as a Render free web service, with the OpenCode web UI on Render's `$PORT`.

No OpenCode source is in this repo. The image is pulled from upstream at build time.

## What it does on boot
- Writes `~/.config/opencode/opencode.json` from env vars, with MegahAI
  (`https://megahai.onrender.com/v1`, model `auto`) as the default brain.
- Clones `shahbzshah/The-Tool` fresh into `/workspace/the-tool`.
- Runs `opencode serve --hostname 0.0.0.0 --port $PORT`.

## Env vars to set in the Render dashboard
- `OPENCODE_PASSWORD` — set by Render (generateValue). This is the password
  for the web UI. Keep it private.
- `MEGAHAI_API_KEY` — Megah's unified MegahAI key. Paste it in the dashboard.
  Without it the agent has no brain and cannot answer.
- `NVIDIA_API_KEY` — optional. Only if you want NVIDIA instead of MegahAI.

## Limits, read this first
- Render free sleeps after ~15 min idle, ~1 min wake.
- Render free has no persistent disk. The-Tool clone and all sessions are
  wiped on restart/redeploy. Work done here is a test, not a safe place
  for real edits — push any change you want to keep before the service sleeps,
  or copy the diff out. The agent cannot push to GitHub unless a GitHub
  credential is added.
- The web UI is behind `OPENCODE_PASSWORD` only, over plain HTTP on Render's
  TLS front door. Do not share the URL + password.
