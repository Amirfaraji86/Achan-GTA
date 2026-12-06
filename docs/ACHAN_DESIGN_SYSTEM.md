# Achan GTA in-game menu requirements

This document defines the product direction for the **in-game settings menu**. It is not a desktop application design system. The Achan Desktop window layout, QML components, networking UI, and color tokens are not to be reused as the Achan GTA interface.

## Product surface

- The player opens the settings menu from inside the game (the current baseline uses F1).
- Settings are changed in the in-game overlay; a separate desktop launcher is not the primary interface.
- Preserve the existing menu's keyboard and controller interaction model unless a tested improvement is needed.
- The interface should feel native to an in-game overlay and remain legible over gameplay.

## Languages

- **English:** left-to-right (LTR).
- **Persian:** right-to-left (RTL), with connected Persian/Arabic glyph shaping and correct bidirectional handling.
- The player can choose either language from the in-game menu, and the preference persists.
- Technical values such as file paths, key names, version identifiers, and numeric values must remain readable when mixed with Persian text.

## Implementation requirements

1. Translate every player-visible label, setting, help line, notification, and action into Persian. Keep English complete as the fallback catalog.
2. Support Unicode text instead of replacing non-ASCII characters with spaces.
3. Render Persian joining forms correctly and apply bidirectional layout rather than merely right-aligning unshaped text.
4. Verify text width, clipping, truncation, punctuation, numerals, and mixed-script strings at every supported scale and resolution.
5. Test page tabs, focus/highlight states, mouse navigation, keyboard navigation, and controller navigation in both languages.
6. Do not change a setting's underlying runtime behavior as a side effect of changing its displayed translation.

## Current source baseline

The source already has an in-game F1 settings menu and a locale catalog loader. The checked-in catalogs at this audit point are `en.json` and `zh-CN.json`; there is no Persian catalog. In addition, the menu's current `drawn_text` path retains a restricted ASCII character set, so a `fa.json` file by itself would not make Persian display correctly. Persian localization is a planned engineering task, not a feature already delivered.
