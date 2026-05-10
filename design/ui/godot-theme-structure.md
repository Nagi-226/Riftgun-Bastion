# Riftgun Bastion — Godot UI Theme Structure

## Purpose

This document translates the UI theme blueprint into a practical Godot resource structure. It is intended as an implementation guide for Codex when building `Theme` resources, reusable styleboxes, fonts, and shared UI control variants.

## 1) Core Resource Layout

### Recommended File Structure
```text
res://assets/ui/
  theme.tres
  fonts/
    ui_title_font.ttf
    ui_body_font.ttf
    ui_mono_font.ttf
  icons/
    ui_icon_ammo.png
    ui_icon_rift_cell.png
    ui_icon_execute.png
    ui_icon_swap.png
    ui_icon_lock.png
    ui_icon_check.png
  frames/
    ui_panel_dark_iron.png
    ui_panel_brass_border.png
    ui_button_base.png
    ui_button_hover.png
    ui_card_upgrade.png
    ui_card_selection.png
    ui_modal_veil.png
```

## 2) Theme Resource Goals

- Centralize colors, font sizes, and default styleboxes.
- Avoid per-scene styling drift.
- Make the HUD, menus, and modals share one visual grammar.
- Keep the theme easy to extend as new screens are added.

## 3) Theme Tokens to Define

### Colors
| Token | Value | Usage |
|---|---:|---|
| `font_color` | `#d0d0d0` | Main text |
| `font_color_secondary` | `#808080` | Hints and labels |
| `font_color_disabled` | `#404040` | Locked/inactive text |
| `accent_cyan` | `#40c0ff` | Focus, primary CTA, HUD energy |
| `accent_amber` | `#d4a843` | Hover, reward, warning emphasis |
| `accent_red` | `#c03030` | Death and critical failure |
| `surface_dark_iron` | `#1a1a20` | Primary panel background |
| `surface_dark_panel` | `#14141a` | Secondary panel depth |
| `overlay_dark` | `#0a0a14` | Modal veil |
| `border_brass` | `#8b7355` | Default border |
| `success_green` | `#40c060` | Positive progression states |

### Font Sizes
| Role | Suggested Size |
|---|---:|
| Title | 56 |
| Section Header | 32 |
| Button Label | 20 |
| Body Text | 16 |
| Small Label | 14 |
| HUD Counter | 18 |
| HUD Prompt | 24 |

## 4) StyleBox Strategy

### Shared Styleboxes
Build a small set of reusable styleboxes first:

1. `sb_panel_dark_iron`
2. `sb_panel_dark_panel`
3. `sb_button_base`
4. `sb_button_hover`
5. `sb_button_pressed`
6. `sb_card_selection`
7. `sb_card_locked`
8. `sb_modal_frame`
9. `sb_warning_frame`

### Stylebox Rules
- Keep corner radii subtle.
- Borders should be thin and consistent.
- Hover states should change border color and brightness more than shape.
- Selection states should use cyan, not pure white.
- Use red only for destructive or failure confirmation.

## 5) Control Class Expectations

### Buttons
All standard buttons should share:
- Same minimum height
- Same padding logic
- Same hover and pressed feedback
- Same font resource and size tier

### Cards
All cards should share:
- Matching frame thickness
- Internal padding consistency
- A title zone, body zone, and action zone when needed
- A cyan focus state

### HUD Elements
HUD components should prioritize:
- Compact spacing
- High contrast
- Minimal decorative framing
- Smooth value updates

## 6) Recommended Theme Overrides by Area

### HUD Layer
- Smallest panel depth
- Strongest readability
- No large ornamental borders

### Modal Layer
- Stronger frame presence
- Screen veil overlay
- More generous spacing for headings and CTA buttons

### Meta / Menu Layer
- Largest cards and titles
- Slightly more decorative framing than HUD
- Still bound to the same dark iron / brass system

## 7) Practical Godot Notes

- Use a single `Theme` resource and override only when a specific screen needs a unique treatment.
- Keep fonts and styleboxes external so they can be edited without scene rewiring.
- Do not bake colors into every scene unless the state is truly special.
- Prefer theme constants and shared resources over custom per-node styling.

## 8) Handoff Summary

If Codex is implementing UI, the first task should be to create:
1. the `Theme` resource,
2. the shared styleboxes,
3. the fonts,
4. and the reusable button/card variants.

After that, each screen can be built from the same visual kit with minimal divergence.
