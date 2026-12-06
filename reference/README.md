# Reference code

Code from other projects, kept here **read-only** so contributors can port
what it does better. Nothing in this folder is part of the Darner workspace:
it is never built, run, tested or shipped. Read it; do not build or run it,
and do not copy files out of it except as a roadmap task describes.

## larp/

larp v1.1.0, a GPL-3.0-or-later fork of Darner, as published on 2026-12-05
(the `larp-main` source archive). Its own `LICENSE` is kept beside it. This
Achan GTA copy omits the `shaders/replace/` corpus because it contains
decompiled programs of the title, and omits the title-specific early-pipeline
hash inventory. Neither is needed to build the runtime or redistributed here.
The remaining reference source is read-only and is not part of the workspace.

The roadmap (the upstream pinned ROADMAP issue) may name files under
`reference/larp/<path>`. A path under the omitted `shaders/replace/` directory or the removed
`crates/larp-game/src/early_pipelines/` inventory is intentionally unavailable
in Achan GTA and must not be recreated from a game dump or other unauthorized
source.
