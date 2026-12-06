# Achan GTA

**An unofficial Windows compatibility project for Grand Theft Auto VI, built around the Darner runtime.**

Achan GTA is a community project focused on making the Xbox Series X|S build of GTA VI easier to run, configure, diagnose, and maintain on Windows PCs. The initial source baseline is derived from the open-source **Darner** project. Its primary user interface is the settings menu rendered **inside the game** (currently opened with F1), not a separate desktop launcher. The project goal is to make that in-game menu available in both Persian and English.

> **Unofficial project.** Achan GTA is not made, sponsored, approved, or endorsed by Rockstar Games, Take-Two Interactive, Microsoft, NVIDIA, or AMD. Grand Theft Auto and GTA VI are trademarks of their respective owners.
>
> **Bring your own legally obtained game dump.** This repository does not include GTA VI, game executables, game assets, game audio, or game data. Use only a copy you are legally entitled to use and dumped from your own console. We do not provide links or instructions for obtaining unauthorized game copies.

**Upstream lineage:** the initial runtime source comes from the [Darner GitHub mirror](https://github.com/tyr0nsur/Darner). The project's active issue tracker is hosted separately at [TrustNo1/Darner](https://git.gtahub.st/TrustNo1/Darner); this Achan GTA repository is an independent derivative and is not an official Darner channel.

## Project status

**Status: Early development**

The current baseline is the Darner source snapshot identified below. At this stage, the engine's internal Rust crate names, command-line interface, and `darner.exe` runtime identity are intentionally retained. Renaming those internals in one sweep would touch a large number of build scripts, paths, tests, settings migrations, and diagnostics. The public product identity is **Achan GTA**; the internal engine migration will be done in small, tested steps.

The first planned product-level work is an improved in-game settings experience: retain the existing F1 menu, add complete Persian localization alongside English, and implement the text rendering and right-to-left layout that Persian requires. No Achan Desktop interface or separate desktop launcher is part of this product direction.

## What the runtime does

The Darner runtime is a compatibility layer for Xbox Series X|S titles on Windows. It runs the title's native x86-64 CPU code and supplies implementations for console system APIs, while translating console graphics work to the host Windows graphics stack. It is not a traditional CPU emulator and it is not an official PC port of GTA VI.

The source baseline already includes substantial functionality such as:

- Xbox PE image inspection, loading, import binding, and selected console API implementations;
- Direct3D 12 and shader translation components;
- texture-format and audio-format handling;
- pipeline and shader caching, warm-up tools, and diagnostics;
- optional DLSS / FSR integrations that obtain vendor libraries from their official sources rather than bundling them;
- in-game settings and command-line tools.

For the complete engine documentation, setup steps, settings reference, and troubleshooting guide, see **[README_Darner.md](README_Darner.md)** and the files under [`docs/`](docs/).

## Repository layout

| Path | Purpose |
|---|---|
| `apps/darner/` | Existing Rust runtime command-line application (internal name retained for compatibility) |
| `crates/` | Runtime, loader, GPU, shader, format, and title-integration crates |
| `scripts/` | Build, launch, benchmark, and diagnostics scripts |
| `docs/` | Runtime architecture, asset policy, troubleshooting, and technical notes |
| `locales/` | Runtime language catalogs (currently English and Simplified Chinese; Persian is planned) |
| `reference/` | Read-only reference material retained under its existing notices and policy |

## Build the current runtime

The runtime is a Windows-focused Rust project. The workspace minimum is Rust 1.89; the repository pins Rust 1.98.1 in `rust-toolchain.toml`. Use the instructions in [README_Darner.md](README_Darner.md) and [`scripts/build-darner.ps1`](scripts/build-darner.ps1) for the supported build path.

Before building or running, review:

- [`docs/asset-policy.md`](docs/asset-policy.md) — what may and may not enter the repository;
- [`docs/architecture.md`](docs/architecture.md) — runtime architecture and crate responsibilities;
- [`docs/troubleshooting.md`](docs/troubleshooting.md) — known runtime issues;
- [`UPSTREAM_NOTICE.md`](UPSTREAM_NOTICE.md) — provenance, license, and attribution obligations.

## Development priorities

1. Establish a reproducible Windows build and CI baseline.
2. Improve the existing in-game F1 settings menu; do not build a desktop launcher as the primary interface.
3. Add complete Persian and English menu language modes, including Unicode text rendering, Persian shaping, bidirectional text, and correct RTL layout.
4. Improve compatibility and reliability based on reproducible tests and logs.
5. Measure performance changes with repeatable routes and frame-time statistics before accepting optimizations.
6. Migrate user-visible Darner identifiers to Achan GTA gradually, preserving backwards compatibility for existing settings, cache, and saves.

See [`ROADMAP_ACHAN.md`](ROADMAP_ACHAN.md) for acceptance criteria and sequencing. To publish this source tree in a new GitHub repository, follow [`PUBLISHING.md`](PUBLISHING.md).

## License

This is a derivative work of Darner. The runtime source remains under **GNU General Public License v3.0 or later**. Keep [`LICENSE`](LICENSE), [`CREDITS.md`](CREDITS.md), third-party notices, and the applicable notices under `reference/` intact. See [UPSTREAM_NOTICE.md](UPSTREAM_NOTICE.md) before redistributing modified builds.

---

**Achan GTA — Made by Faraj**
