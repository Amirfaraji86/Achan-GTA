# Upstream provenance and redistribution notice

Achan GTA starts from the Darner source tree, not from a clean-room implementation.

- Upstream GitHub mirror and release history: <https://github.com/tyr0nsur/Darner>
- Upstream active issue tracker: <https://git.gtahub.st/TrustNo1/Darner>
- Additional release/source channel documented by the project: <https://codefloe.com/TrustNo1/Darner>
- Upstream mirror default branch: `main`
- Snapshot commit: `817b31f8e21115e5ef555d0c7aa26f151cb67607`
- Snapshot date: 2026-12-06 05:20:19 UTC
- Upstream license declared in the workspace: `GPL-3.0-or-later`
- Original engine documentation: [`README_Darner.md`](README_Darner.md)
- Original contributor list: [`CREDITS.md`](CREDITS.md)

The uploaded archive was checked against the upstream GitHub mirror's `main` branch. Its `Cargo.toml` has the same Git blob object ID as the file returned by GitHub (`812c3cf83b5584a952e29a2589a8c255746843b9`). The archive therefore corresponds to that upstream source snapshot at the time checked. The GitHub repository is a mirror/release-history channel; day-to-day issue tracking is maintained separately at `git.gtahub.st`, so do not present this derivative as the original project or direct upstream support requests here.

## What Achan GTA changes

The first Achan GTA baseline adds project-level branding, provenance documentation, a product roadmap, and a safe publishing script. It does **not** claim authorship of the Darner engine. The runtime's existing crate names, executable name, code comments, and original technical documentation are retained until a separately tested compatibility migration changes them.

The upstream archive also included `reference/larp/shaders/replace/`, a corpus described by the upstream asset policy as decompiled title programs, and a title-specific early-pipeline hash inventory. Achan GTA deliberately removes both from the public baseline because neither is required to build or run the compatibility layer and both create avoidable redistribution risk. The remaining `reference/larp/` source and its own GPL license are retained read-only. The broad exception for the omitted shader corpus has been removed from `xtask/src/policy.rs`; remaining exceptions are limited to named source files and documented metadata.

Future changes made specifically for Achan GTA should be recorded in the commit history and changelog. Keep upstream notices and all existing contributor credits. Do not replace or delete upstream attribution with an Achan-only authorship claim.

## License and third-party material

The Darner workspace declares `GPL-3.0-or-later`. A distributed derivative of this code must comply with that license, including providing corresponding source and retaining required notices. This notice is not legal advice; check the complete [`LICENSE`](LICENSE) and all third-party licenses before publishing binaries.

The repository's asset policy is strict: do not commit game executables, game assets, dumps, extracted content, proprietary shader dumps, screenshots, or other material derived from the game. Only the user supplies their own legally obtained game files at runtime. Keep [`docs/asset-policy.md`](docs/asset-policy.md) and its automated policy checks intact.

Achan GTA is an independent, unofficial community project. Rockstar Games, Take-Two Interactive, Microsoft, NVIDIA, and AMD do not sponsor or endorse it.
