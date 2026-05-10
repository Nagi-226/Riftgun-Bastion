# Riftgun Bastion — UI Asset Inventory

## Purpose

This document consolidates the UI asset needs described in the master plan and the screen specs. It is meant to help the implementation team plan production, generate assets consistently, and avoid duplicate work.

## 1) Asset Classes

### A. Panels and Frames
| Asset | Role | Notes |
|---|---|---|
| HUD frame strip | In-game HUD surfaces | Thin industrial shell, minimal depth |
| Stat / modal card frame | Death, clear, settings, save, meta screens | Dark iron with brass border |
| Selection card frame | Elite upgrades, weapon select, blueprints | Shared card language, cyan focus state |
| Button base | Main CTA and secondary actions | Same silhouette across screens |
| Button hover state | Interactive feedback | Cyan outline or brighter fill |
| Button pressed state | Confirm state | Short cyan or white flash |
| Modal veil overlay | Screen dimming layer | `#0a0a14` with alpha |

### B. Indicators and Bars
| Asset | Role | Notes |
|---|---|---|
| HP bar fill | Health tracking | Red gradient, readable at distance |
| HP bar background | Health frame | Brass-edged dark iron |
| Posture bar fill | Enemy break tracking | Amber to red gradient |
| Posture bar background | Enemy stance frame | Small and contextual |
| Countdown bar | Timed choice screens | Amber to red urgency progression |
| Loading line strip | Loading indicator | Cyan rift-energy motion line |

### C. Icons
| Asset | Role | Notes |
|---|---|---|
| Ammo icon | Combat HUD | Bullet silhouette |
| Rift cell icon | Currency / reward | Diamond / crystal silhouette |
| Execute icon | Combat prompt | Lightning / skull motif |
| Weapon swap icon | HUD hint | Two-arrow circular symbol |
| Death icon / skull | Failure screen | Stylized, not gory |
| Stage clear emblem | Victory screen | Bastion gate / triumph motif |
| Lock icon | Locked states | Used in save / blueprint / weapon screens |
| Check icon | Purchased / selected | Used in meta and choice screens |
| Tab icons | Settings | Audio / video / controls / accessibility |

### D. Scene Backgrounds
| Asset | Role | Notes |
|---|---|---|
| Main menu background composite | Identity screen | Fortress interior, parallax-ready |
| Loading screen backdrop | Bridge screen | Minimal and reusable |
| Modal scene veil | Shared overlay | Same as master overlay token |

### E. Typography and Theme Resources
| Asset | Role | Notes |
|---|---|---|
| Primary UI theme resource | Global styling | Single source for colors, fonts, styleboxes |
| HUD numeric font | Combat counters | Monospace digits preferred |
| Title font | Major headers / logo | Condensed industrial look |
| Body font | Text and labels | Clean sans-serif |

## 2) Asset Prioritization

### P0 / Vertical Slice First
1. HP bar fill and background
2. Posture bar fill and background
3. Weapon icons for the initial weapons
4. Ammo, Rift cell, Execute, and Weapon swap icons
5. Death screen emblem
6. Stage clear emblem
7. Button base and hover states
8. Upgrade card frame
9. Room transition overlay

### P1 / Next Priority
1. Elite upgrade icon set expansion
2. Weapon select card frame
3. Pause menu panel frame
4. Loading line strip
5. Generic lock and check icons

### P2 / Later Production
1. Main menu background composite
2. Main title logo treatment
3. Settings tab icons
4. Save slot card frame and metadata icons
5. Blueprint tree node icons and connection lines
6. Accessibility toggle icons

## 3) File Format Guidance

| Asset Type | Recommended Format | Notes |
|---|---|---|
| UI sprites / icons | PNG | Transparent background, crisp edges |
| 9-slice frames | PNG | Power-of-two sizes preferred |
| Background art | PNG | Full-canvas or tiled as needed |
| Fonts | TTF / OTF | Imported as theme resources |
| Animated strips | PNG sequence or spritesheet | Use when the motion is simple and repeatable |

## 4) Size Guidance

### Common Sizes
- 16×16: inline icons
- 24×24: small HUD icons
- 32×32: HUD and prompt icons
- 48×48: weapon icons
- 64×64: menu and card icons
- 128×128: emblems and major symbols
- 200–240 px wide: standard button frames
- 280×360: upgrade cards

### Scaling Rule
- Prefer discrete authored sizes over runtime stretching for icons.
- Use 9-slice scaling for panels and buttons.
- Keep frame thickness visually consistent across resolutions.

## 5) Naming Conventions

### Suggested File Naming
- `ui_hud_hp_fill.png`
- `ui_hud_hp_frame.png`
- `ui_icon_ammo.png`
- `ui_icon_rift_cell.png`
- `ui_icon_execute.png`
- `ui_button_base.png`
- `ui_button_hover.png`
- `ui_card_upgrade.png`
- `ui_card_weapon_select.png`
- `ui_panel_modal.png`

### Conventions
- Use descriptive prefixes.
- Separate functional groups by screen family.
- Avoid ambiguous names like `icon1.png` or `panel_new.png`.

## 6) Reuse Strategy

- Reuse the same button base across all menus and overlays.
- Reuse the same brass border style for all panels and cards.
- Reuse the same cyan hover language for focused selection.
- Reuse the same modal veil for every full-screen overlay.
- Reuse typography resources rather than baking text into art unless necessary.

## 7) Production Notes

- Build the HUD assets first so the combat screens can be implemented early.
- Treat cards and panels as a small reusable kit, not as one-off assets.
- Keep icon silhouettes simple enough to remain legible at 16–24 px.
- If a future screen needs a new control type, derive it from the same theme family instead of introducing a new visual dialect.
