# Initial source audit

Audit date: 2026-12-06

## Source identity

- Input archive: `Darner-main.zip` supplied by the project owner.
- Upstream GitHub mirror/release-history repository: `https://github.com/tyr0nsur/Darner`.
- Upstream issue tracker: `https://git.gtahub.st/TrustNo1/Darner`.
- Upstream `main` commit observed during the audit: `817b31f8e21115e5ef555d0c7aa26f151cb67607` (2026-12-06 05:20:19 UTC).
- The local `Cargo.toml` Git blob ID matches the upstream GitHub file: `812c3cf83b5584a952e29a2589a8c255746843b9`.
- Workspace license declaration: `GPL-3.0-or-later`.
- Workspace toolchain file pins Rust `1.98.1`; Cargo workspace manifest declares Rust 1.89 as its minimum.

## Structure observed

- Rust runtime with 10 internal workspace crates plus the `darner` app and `xtask` maintenance tool.
- Runtime subsystems include PE loading, HLE system APIs, D3D12 translation, shader processing, GPU formats, pipeline caching, and title-specific integration.
- Existing command-line application and scripts are kept intact in this initial baseline.
- The existing runtime includes an in-game F1 settings menu and localization infrastructure. At this audit point, the checked-in catalogs are `en.json` and `zh-CN.json`; no Persian catalog is present. The menu's `drawn_text` function filters text to a restricted ASCII character set, so Persian requires Unicode rendering, shaping, and RTL work in addition to translation.
- A separate desktop launcher based on Achan Desktop was considered in an earlier draft and explicitly removed from the product direction. Achan Desktop's QML layout and networking UI are not part of this project scope.

## Distribution review

- The source archive did not contain executable game payloads such as `.exe`, `.dll`, `.rpf`, `.pak`, `.xvd`, or other common game asset files.
- The upstream archive included `reference/larp/shaders/replace/`, described by the upstream asset policy as decompiled title shader programs, and a title-specific early-pipeline hash inventory. Achan GTA excludes both from this baseline because they are not needed to build the runtime and should not be redistributed without a clear rights basis.
- The broad asset-policy exception for the shader folder has been removed. Only exact, documented exceptions for third-party source files and permitted build-offset metadata remain.
- The original `LICENSE`, `CREDITS.md`, `README_Darner.md`, and remaining third-party license notices are retained.

## Validation status

- Static file-extension scan: no `.exe`, `.dll`, `.pdb`, `.sys`, `.msi`, `.rpf`, `.pak`, `.xvd`, `.xvc`, `.dds`, audio, or video payload files found in the supplied archive.
- Rust compilation and test suite: **not run in this environment**, because `rustc` and `cargo` are not installed here.
- The new Windows GitHub Actions workflow is therefore a proposed CI check and still needs its first successful run on GitHub.

## Checks completed in this preparation environment

- The cleaned project tree contains 950 files and is approximately 33.65 MiB before ZIP compression.
- A static policy-equivalent scan found no remaining type, size, NUL-byte, forbidden-signature, or long encoded-run violations after the documented file-specific exceptions. This is not a substitute for running `cargo xtask policy` on the pinned Rust toolchain.
- All repository YAML files parsed successfully; all TOML manifests and JSON files parsed successfully.
- Authored Markdown links in the new project documentation resolve locally.
- The Achan GTA GitHub repository was not created by this preparation run. `scripts/publish-achan-gta.ps1` and `PUBLISHING.md` are included so the owner can create it from their own authenticated Windows environment. The script defaults to a private repository and refuses to overwrite an existing one.
