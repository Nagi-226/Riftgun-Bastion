# Riftgun Bastion — Godot Theme Resource Matrix

## Purpose

This document deepens task A-3 by turning the UI theme into a practical resource matrix for Godot implementation. It is meant to remove ambiguity when Codex creates the shared `Theme` resource, styleboxes, font overrides, and control-specific bindings.

## 1) Resource Set Overview

### Primary Theme Resource
- `res://assets/ui/theme.tres`
- Resource type: `Theme`
- Scope: shared across HUD, overlays, menus, and meta screens

### Supporting Resources
- `res://assets/ui/fonts/ui_title_font.ttf`
- `res://assets/ui/fonts/ui_body_font.ttf`
- `res://assets/ui/fonts/ui_mono_font.ttf`
- `res://assets/ui/frames/ui_panel_dark_iron.png`
- `res://assets/ui/frames/ui_panel_brass_border.png`
- `res://assets/ui/frames/ui_button_base.png`
- `res://assets/ui/frames/ui_button_hover.png`
- `res://assets/ui/frames/ui_card_upgrade.png`
- `res://assets/ui/frames/ui_modal_veil.png`

## 2) Semantic Token Ledger

| Token | Hex | Primary Meaning | Typical Uses |
|---|---:|---|---|
| `ui_dark_iron` | `#1a1a20` | Main surface | HUD frames, buttons, cards |
| `ui_dark_panel` | `#14141a` | Deeper surface | Secondary panels, side panes |
| `ui_brass` | `#8b7355` | Structural frame | Borders, dividers, outlines |
| `ui_amber` | `#d4a843` | Attention / reward | Hover, warning, progress emphasis |
| `ui_cyan` | `#40c0ff` | Player focus | Selection, primary CTA, HUD energy |
| `ui_cyan_glow` | `#80e0ff` | Bright bloom accent | Prompts, active glows, confirm flashes |
| `ui_dark_red` | `#c03030` | Critical warning | Death, danger, destructive actions |
| `ui_text_primary` | `#d0d0d0` | Main text | Labels, values, buttons |
| `ui_text_secondary` | `#808080` | Secondary text | Hints, metadata, subtitles |
| `ui_text_disabled` | `#404040` | Inactive text | Locked, empty, unavailable |
| `ui_success` | `#40c060` | Positive state | Confirmations, purchased / unlocked |
| `ui_overlay` | `#0a0a14` | Modal veil | Fade layers, screen dimming |
| `ui_white` | `#f4f0e8` | Highlight / flash | Button active text, victory flash |

## 3) Theme Inspector Field Matrix

### Colors
| Theme Property | Token | Notes |
|---|---|---|
| `default_color` | `ui_text_primary` | Baseline readable text |
| `font_color` | `ui_text_primary` | Standard label and button text |
| `font_color_hover` | `ui_white` | Hover should feel brighter, not washed out |
| `font_color_pressed` | `ui_white` | Pressed state should read instantly |
| `font_color_focus` | `ui_cyan` | For focused selection in menus and cards |
| `font_color_disabled` | `ui_text_disabled` | Preserve layout while muting inactive UI |
| `font_color_warning` | `ui_amber` | Use for caution, attention, countdowns |

### Fonts
| Theme Property | Resource | Suggested Size | Typical Usage |
|---|---|---:|---|
| `font` | `ui_body_font.ttf` | 16 | Labels, body text, default controls |
| `font_size` override | `ui_body_font.ttf` | 14 | Secondary text, metadata |
| `font_size` override | `ui_mono_font.ttf` | 18 | HUD counters, numeric stats |
| `font_size` override | `ui_mono_font.ttf` or `ui_title_font.ttf` | 24 | Execute prompt / strong callout text |
| `font_size` override | `ui_title_font.ttf` | 32–72 | Screen headers, main menu title, victory text |

### StyleBoxes
| Theme Slot | Resource Name | Surface Token | Border Token | Usage |
|---|---|---|---|---|
| `panel` | `sb_panel_dark_iron` | `ui_dark_iron` | `ui_brass` | Default cards and panels |
| `panel_deep` | `sb_panel_dark_panel` | `ui_dark_panel` | `ui_brass` | Secondary panes and nested sections |
| `button_normal` | `sb_button_base` | `ui_dark_iron` | `ui_brass` | Resting button state |
| `button_hover` | `sb_button_hover` | slightly lighter iron | `ui_cyan` | Hover / focus state |
| `button_pressed` | `sb_button_pressed` | slightly darker iron | `ui_cyan` or `ui_amber` | Confirm / pressed state |
| `button_disabled` | `sb_button_disabled` | dark iron + low alpha | `ui_text_disabled` | Unavailable actions |
| `card_normal` | `sb_card_selection` | `ui_dark_iron` | `ui_brass` | Upgrade cards, weapon cards |
| `card_focus` | `sb_card_focus` | `ui_dark_iron` | `ui_cyan` | Selected card highlight |
| `card_locked` | `sb_card_locked` | `ui_dark_iron` | `ui_text_disabled` | Locked content |
| `modal_frame` | `sb_modal_frame` | `ui_dark_iron` | `ui_brass` | Popups and modal cards |
| `warning_frame` | `sb_warning_frame` | `ui_dark_iron` | `ui_dark_red` | Delete, failure, irreversible actions |

## 4) Control-Class Binding Matrix

| Control Type | Font Resource | Font Size | Stylebox / Color Guidance | Notes |
|---|---|---:|---|---|
| `Label` | `ui_body_font.ttf` or `ui_mono_font.ttf` | 14–18 | Use token color overrides only | Best for HUD counters and metadata |
| `Button` | `ui_body_font.ttf` or `ui_title_font.ttf` | 18–22 | Use normal / hover / pressed / disabled styleboxes | Main action surface |
| `TextureProgressBar` | n/a | n/a | Use token-tinted fills and thin frames | HP, posture, countdown, loading line |
| `PanelContainer` | n/a | n/a | Default to `sb_panel_dark_iron` or `sb_panel_dark_panel` | General-purpose container shell |
| `CenterContainer` | n/a | n/a | No direct styling | Used for alignment only |
| `MarginContainer` | n/a | n/a | No direct styling | Used for spacing only |
| `ColorRect` | n/a | n/a | Use `ui_overlay` alpha variants | Modals and fades |
| `TextureRect` | n/a | n/a | Tint with token colors when needed | Icons, emblems, silhouettes |

## 5) Button Standardization

### Shared Button Dimensions
- Main CTA buttons: `240×48`
- Secondary buttons should follow the same height unless there is a strong spatial reason not to
- Utility buttons may be smaller, but their visual language must still derive from the same base button resource

### State Behavior
| State | Surface | Border | Text | Motion |
|---|---|---|---|---|
| Normal | `ui_dark_iron` | `ui_brass` | `ui_text_primary` | Static |
| Hover | lighter iron tint | `ui_cyan` | `ui_white` | Small lift or brightness change |
| Pressed | slightly darker | `ui_cyan` or `ui_amber` | `ui_white` | Short confirm flash |
| Disabled | low-alpha iron | `ui_text_disabled` | `ui_text_disabled` | No motion |

## 6) Glow and Emphasis Rules

### Quantified Language
- Cyan glow should be described as a small bloom with roughly `4 px` spread in the visual spec.
- Amber emphasis should be a short pulse or border brightening, not a full neon bloom.
- Red emphasis should be reserved for damage, failure, or destructive actions and should be brief.

### Practical Rule
- If an accent can be read without glow, keep glow modest.
- If a state must be noticed instantly, use cyan or amber border brightness before adding heavier bloom.

## 7) HUD-Specific Overrides

| Element | Override | Reason |
|---|---|---|
| HP text | `ui_mono_font.ttf`, 18 px | Stable digit width |
| Ammo text | `ui_mono_font.ttf`, 18 px | Prevent layout shift |
| Execute prompt | `ui_title_font.ttf` or bold display text, 24 px | Strong callout |
| Rift cell count | `ui_mono_font.ttf`, 16–18 px | Fast scanability |
| HUD panel borders | thin brass, 2 px visual weight | Keep the HUD lightweight |

## 8) Modal / Menu Overrides

| Area | Base Resource | Visual Emphasis |
|---|---|---|
| Death screen | `sb_modal_frame` + `sb_warning_frame` for strong actions | Red title accents, amber CTA hover |
| Stage clear | `sb_modal_frame` + `sb_panel_dark_iron` | Cyan and amber reward mix |
| Elite upgrade | `sb_card_selection` + `sb_card_focus` | Cyan focus, amber reward text |
| Main menu | `sb_panel_dark_iron` + `sb_button_base` | Brand identity screen, still restrained |
| Settings | `sb_panel_dark_iron` + `sb_panel_dark_panel` | Functional and tabbed |
| Save slots | `sb_card_selection` | Structured inventory feel |

## 9) Inspector Population Sequence

### Phase 1 — Foundation
1. Create `Theme` resource
2. Register fonts
3. Register color constants
4. Register shared `StyleBoxFlat` resources

### Phase 2 — Control Overrides
1. Apply button fonts and styleboxes
2. Apply label font and color overrides
3. Apply panel styleboxes to containers
4. Apply modal overlay colors

### Phase 3 — Screen-Specific Overrides
1. HUD numeric and prompt text
2. Modal title sizes
3. Selection card focus states
4. Special warning / victory color accents

## 10) Recommended Inspector Properties

### `Theme` Root
| Property | Suggested Value |
|---|---|
| Default Font | `ui_body_font.ttf` |
| Default Font Size | `16` |
| Default Color | `ui_text_primary` |

### Button Class
| Property | Suggested Value |
|---|---|
| `font` | `ui_body_font.ttf` |
| `font_size` | `20` |
| `normal` | `sb_button_base` |
| `hover` | `sb_button_hover` |
| `pressed` | `sb_button_pressed` |
| `disabled` | `sb_button_disabled` |

### Panel Class
| Property | Suggested Value |
|---|---|
| `panel` | `sb_panel_dark_iron` |
| `panel_deep` | `sb_panel_dark_panel` |
| `modal_frame` | `sb_modal_frame` |
| `warning_frame` | `sb_warning_frame` |

## 11) Completion Criteria for A-3 Deepening

- [x] Semantic tokens mapped to Godot theme fields
- [x] Fonts and font sizes assigned to UI roles
- [x] StyleBox family defined and named
- [x] Control-class binding guidance documented
- [x] Button sizes standardized
- [x] Glow language quantified
- [x] HUD and modal overrides specified
- [x] Inspector population sequence documented

## 12) Handoff Summary

A-3 is complete when Codex can open this document and create the `Theme` resource, styleboxes, fonts, and overrides without guessing which token maps to which UI field. The UI system should remain consistent across HUD, overlays, selection screens, menus, and meta progression.
