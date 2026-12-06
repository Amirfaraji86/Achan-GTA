# Achan GTA roadmap

This roadmap prioritizes the interface the player uses **inside the game**. A separate desktop launcher and the Achan Desktop visual system are out of scope for this product direction. Each change should be small, reviewable, and measured.

## Phase 1 — Establish the fork

- [x] Preserve the Darner source snapshot and its original notices.
- [x] Add Achan GTA project identity and provenance documentation.
- [x] Document the no-game-assets policy and upstream license.
- [ ] Publish the initial source repository under `Amirfaraji86/Achan-GTA`.
- [x] Add Windows CI for formatting, policy checks, and Rust tests (first hosted run still pending).

**Acceptance:** the source can be traced to a specific upstream commit; the repository retains all required licenses and credits; no game payload or proprietary game asset is present.

## Phase 2 — In-game settings menu and Persian/English support

Build on the existing in-game F1 settings menu. Do not replace it with, or make the primary experience, a separate desktop launcher. The menu must offer both Persian and English.

- [ ] Keep the settings interface inside the game and preserve the existing keyboard/controller navigation.
- [ ] Add a complete Persian (`fa`) translation catalog covering every player-visible menu string; retain the existing English catalog as the complete fallback.
- [ ] Replace the current ASCII-only text filtering where needed and add Unicode-capable text rendering with correct Persian glyph coverage and shaping (joining letters and positional forms).
- [ ] Implement bidirectional text handling and a true RTL layout for Persian; keep technical values such as file paths, key names, version strings, and numeric identifiers readable in LTR order.
- [ ] Add an in-menu language choice for Persian and English, and ensure the selected language persists across game restarts.
- [ ] Check clipping, truncation, alignment, mixed Persian/Latin text, digits, punctuation, and all pages at supported UI scales and resolutions.
- [ ] Keep the menu visually native to the game overlay; do not copy Achan Desktop's window layout, QML components, colors, or desktop interaction model.

**Acceptance:** every F1 menu page and action is readable and usable in both Persian (RTL) and English (LTR); Persian letters join and display correctly; mixed-script values remain legible; keyboard and controller navigation work; language selection persists; no text is silently replaced with blanks.

**Current baseline note:** the source already contains an in-game F1 settings menu and localization infrastructure, but the checked-in catalogs are currently English and Simplified Chinese. The menu text path filters out non-ASCII characters, so Persian is not implemented by simply adding translated strings. Unicode rendering, shaping, and RTL behavior need explicit engineering and tests.

## Phase 3 — Compatibility and reliability

- [ ] Build a reproducible hardware / driver / OS test matrix.
- [ ] Add regression tests for loader, shader translation, resource lifetimes, and settings migration.
- [ ] Track visual defects with minimal reproduction steps and logs, never with game asset uploads.
- [ ] Improve AMD and Intel compatibility only where tests identify a real defect.
- [ ] Add safe crash reporting that redacts user names and local paths before user-approved export.

**Acceptance:** every fix has a reproduction or test; logs identify the runtime version, graphics API, driver, and relevant setting; no claim of compatibility is made without a test result.

## Phase 4 — Performance engineering

- [ ] Add repeatable benchmark routes and warm/cold-cache labels.
- [ ] Record median, p95, p99 frame time, 1% lows, VRAM, system RAM, and shader compilation time.
- [ ] Profile CPU submission, shader translation, pipeline creation, memory copies, and GPU waits separately.
- [ ] Accept optimizations only when they improve repeatable measurements without breaking image correctness or stability.

**Acceptance:** every performance claim includes hardware, OS, driver, runtime commit, settings, test route, and repeated measurements.

## Phase 5 — Gradual Achan runtime identity

- [ ] Introduce Achan GTA user-facing runtime identity while retaining the old runtime entry point during migration.
- [ ] Migrate configuration, cache, save, and log paths with explicit one-time migration and rollback.
- [ ] Rename CLI commands, scripts, and user-facing strings in controlled batches.
- [ ] Keep compatibility aliases and document deprecation before removing any old name.

**Acceptance:** upgrades preserve user settings and saves; rollback is possible; automated tests cover both new and old paths; no internal crate renaming is done only for cosmetics.
