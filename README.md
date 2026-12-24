# daily-brief (deploy mirror)

The daily CarpeNoctom brief, published so a phone can read it.

This repository is a build output. The source of truth is
`~/code/carpenoctom`: the generator, the units and `site/publish.sh` live
there, and `publish.sh` copies the render into this repository and pushes it.
Edit nothing here by hand.

`public/` is generated, never hand-edited: `publish.sh` copies the rendered
artefacts out of `~/.local/share/carpenoctom` and pushes them. Coolify builds
this repo on every push and serves `public/index.html` at
https://daily-brief.vivid.fish. The wide desktop card stays at `/card.png`
beside it.
