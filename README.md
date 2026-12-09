# daily-brief

The daily CarpeNoctom brief, published so a phone can read it.

`public/` is generated, never hand-edited: `publish.sh` copies the rendered
artefacts out of `~/.local/share/call-extract` and pushes them. Coolify builds
this repo on every push and serves `public/index.html` at
https://daily-brief.vivid.fish. The wide desktop card stays at `/card.png`
beside it.
