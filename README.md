# AI BELIEVERS — KNOCKOUT 🥊

An 80s-arcade-style JavaScript boxing game. A veteran challenger steps into
the ring against an AI champion (default **Henning**) and gets knocked out
in three rounds. Each round the challenger throws a legacy buzzword
("Waterfall Model!"), the champion counters with the modern AI-dev answer
("Agile + AI Copilots."), and lands the punch. After round three: K.O.

The whole game is one static `index.html` — no build step.

## Naming the fighters

Names come from the URL path:

- `/John/Henning` — challenger **John** vs champion **Henning**
- `/John` — challenger **John**, champion defaults to **Henning**
- `/` — no names given, so you get the name-entry screen

When the path supplies a challenger, the fight starts automatically.

## Host it on GitHub Pages (no server needed)

This is configured for **https://henningvoss.github.io/ai-knockout/** — a
project repo served under the `/ai-knockout` path. The `BASE_PATH` constant
in `index.html` (and in `404.html`) handles that prefix.

1. Create a repo named **`ai-knockout`** under your account and push these
   files to its **root** (not inside a subfolder).
2. In the repo: **Settings → Pages → Build and deployment**.
   - Source: **Deploy from a branch**
   - Branch: **main**, folder: **/ (root)**, then **Save**.
3. Wait ~1–2 minutes, then open:
   - `https://henningvoss.github.io/ai-knockout/` — name-entry screen
   - `https://henningvoss.github.io/ai-knockout/John` — John vs Henning
   - `https://henningvoss.github.io/ai-knockout/John/Henning` — both named

### Moving the repo elsewhere?
Change `BASE_PATH` in **two** places — the `const BASE_PATH` near the top of
the script in `index.html`, and the `BASE_PATH` var in `404.html`. Set both
to `""` for a root user-site (`<username>.github.io`), or to `"/newname"`
for a different project path.

### Why the `404.html`?
GitHub Pages is static — it has no routing, so a deep link like
`/ai-knockout/John/Henning` would normally 404. Pages serves `404.html`
for any unmatched path; ours stashes the requested path in `sessionStorage`
and redirects to the app root, which reads it and restores the pretty URL.
The `.nojekyll` file stops GitHub from running Jekyll over the files.

## Run it locally with Docker (optional)

```bash
docker compose up --build
# http://localhost:8080
```
The nginx config (`default.conf`) routes all paths to `index.html`, the
server-side equivalent of the Pages 404 trick. Note: the bundled game is
configured for the `/ai-knockout` base path, so for local Docker use the
name-entry screen rather than path-based names (or set `BASE_PATH=""`).


## Files
- `index.html` — the entire game (pixel-art canvas, CRT scanlines, fight logic).
- `exchanges.json` — the old-school-vs-modern matchups (edit this to customize).
- `404.html` — GitHub Pages path-preserving redirect shim.
- `.nojekyll` — disables Jekyll processing on Pages.
- `Dockerfile`, `default.conf`, `docker-compose.yml` — local Docker hosting.

## Tweak the punchlines
Edit `exchanges.json` — a plain list of `{ "old": "...", "new": "..." }`
entries. The game loads this file at startup and picks 3 at random per
fight, so add as many as you like (keep at least 3). No rebuild needed for
Pages; for Docker, rebuild the image. If the file ever fails to load, the
game falls back to a few built-in matchups so it still runs.
