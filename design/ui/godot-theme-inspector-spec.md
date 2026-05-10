# Riftgun Bastion — Godot Theme Inspector Spec

## Purpose

This document completes task A-1 by translating the UI semantic tokens into a Godot `Theme` resource structure. It is written as an implementation reference for the Inspector, not as GDScript.

## 1) Theme Resource Overview

### Recommended Resource
- File: `res://assets/ui/theme.tres`
- Resource type: `Theme`
- Scope: global UI styling for all HUD, modal, menu, and meta screens

### Design Rule
- Use semantic tokens first.
- Map those tokens to Godot theme fields second.
- Keep the same theme resource shared by every screen unless a special-case override is truly required.

## 2) Semantic Token Mapping

| Semantic Token | Hex | Intended Use | Godot Theme Target |
|---|---:|---|---|
| `ui_dark_iron` | `#1a1a20` | Base panel and button surface | `StyleBoxFlat.bg_color` |
| `ui_dark_panel` | `#14141a` | Secondary or deeper panel surface | `StyleBoxFlat.bg_color` |
| `ui_brass` | `#8b7355` | Default borders, dividers, frames | `StyleBoxFlat.border_color` |
| `ui_amber` | `#d4a843` | Hover, warning, reward emphasis | `LabelSettings.font_color`, `StyleBoxFlat.border_color` |
| `ui_cyan` | `#40c0ff` | Selection, active state, primary CTA | `LabelSettings.font_color`, `StyleBoxFlat.border_color` |
| `ui_cyan_glow` | `#80e0ff` | Bloom / glow accent | Emissive-style highlight or glow texture tint |
| `ui_dark_red` | `#c03030` | Failure, death, critical warning | `LabelSettings.font_color`, `StyleBoxFlat.border_color` |
| `ui_text_primary` | `#d0d0d0` | Main readable text | `LabelSettings.font_color` |
| `ui_text_secondary` | `#808080` | Labels, hints, metadata | `LabelSettings.font_color` |
| `ui_text_disabled` | `#404040` | Locked / inactive content | `LabelSettings.font_color` |
| `ui_success` | `#40c060` | Positive progression / confirmation | `LabelSettings.font_color`, icon tint |
| `ui_overlay` | `#0a0a14` | Modal veil | `ColorRect.color` |
| `ui_white` | `#f4f0e8` | Confirm flash / strong highlight | `LabelSettings.font_color`, flash overlay tint |

## 3) Theme Content Breakdown

### A. Colors
| Theme Name | Suggested Value | Notes |
|---|---:|---|
| `font_color` | `#d0d0d0` | Default readable text |
| `font_color_pressed` | `#f4f0e8` | Strong active text |
| `font_color_hover` | `#f4f0e8` | Hover state readability |
| `font_color_disabled` | `#404040` | Locked or unavailable |
| `font_color_focus` | `#40c0ff` | Focused selection |
| `font_color_warning` | `#d4a843` | Caution or attention |

### B. Fonts
| Font Role | Recommended Style | Size | Notes |
|---|---|---:|---|
| `title_font` | condensed industrial display | 48–72 | Main menu and victory headings |
| `header_font` | condensed sans or bold sans | 24–40 | Screen headings and modal titles |
| `body_font` | clean sans-serif | 14–16 | Explanatory copy and labels |
| `counter_font` | monospace | 16–20 | HUD counters and values |
| `button_font` | condensed sans | 18–22 | Actions and confirmations |

### C. Base `StyleBoxFlat` Set
| Style Resource | Surface | Border | Radius | Usage |
|---|---|---|---:|---|
| `panel_style` | `ui_dark_iron` | `ui_brass` | 4 | HUD panels, modal cards |
| `panel_deep_style` | `ui_dark_panel` | `ui_brass` | 4 | Secondary detail panes |
| `button_style` | `ui_dark_iron` | `ui_brass` | 4 | Default buttons |
| `button_hover_style` | slightly lighter iron | `ui_cyan` | 4 | Interactive hover |
| `button_pressed_style` | darker iron | `ui_cyan` or `ui_amber` | 4 | Click / confirm state |
| `button_disabled_style` | dark iron + low alpha | `ui_text_disabled` | 4 | Unavailable actions |
| `danger_button_style` | `ui_dark_iron` | `ui_dark_red` | 4 | Delete / failure confirmations |
| `card_style` | `ui_dark_iron` | `ui_brass` | 4 | Upgrade and selection cards |
| `card_focus_style` | `ui_dark_iron` | `ui_cyan` | 4 | Focused card |

## 4) Button Style Hierarchy

### Shared Button Rules
- All buttons should share one base shape and size family.
- Default button width should align to the project standard of roughly `240×48` for main CTAs.
- Smaller utility buttons may exist, but they should still inherit the same visual grammar.

### Button State Matrix
| State | Surface | Border | Text | Notes |
|---|---|---|---|---|
| Normal | `ui_dark_iron` | `ui_brass` | `ui_text_primary` | Default resting state |
| Hover | lighter iron tint | `ui_cyan` | `ui_white` | Primary focus feedback |
| Pressed | slightly darker | `ui_cyan` or `ui_amber` | `ui_white` | Immediate click confirmation |
| Disabled | dark iron with reduced alpha | `ui_text_disabled` | `ui_text_disabled` | Non-interactive state |

### Recommended Behavior
- Hover should be visible without causing layout shift.
- Pressed state should be short and decisive.
- Disabled state should preserve layout width so menus do not jump.

## 5) Label and Counter Guidance

| Label Type | Theme Field Priority | Notes |
|---|---|---|
| HUD counters | `counter_font`, `font_color` | Fixed-width digits required |
| Menu items | `button_font`, `font_color` | Focus and hover must be obvious |
| Body text | `body_font`, `font_color` | Keep line lengths short |
| Metadata | `body_font`, `font_color_secondary` | Use for save slots and stats |
| Warning text | `body_font`, `ui_amber` / `ui_dark_red` | Reserve for caution or danger |

## 6) Inspector-Level Resource Fields

### `Theme` Resource Fields to Populate
| Inspector Section | Field | Suggested Content |
|---|---|---|
| Colors | `default_color` | `ui_text_primary` |
| Colors | `font_color` | `ui_text_primary` |
| Colors | `font_color_hover` | `ui_white` |
| Colors | `font_color_pressed` | `ui_white` |
| Colors | `font_color_disabled` | `ui_text_disabled` |
| Fonts | `font` | `body_font` or per-control override |
| Font Sizes | `font_size` | 14–16 base, overrides by control |
| Styleboxes | `panel` | `panel_style` |
| Styleboxes | `button_normal` | `button_style` |
| Styleboxes | `button_hover` | `button_hover_style` |
| Styleboxes | `button_pressed` | `button_pressed_style` |
| Styleboxes | `button_disabled` | `button_disabled_style` |

## 7) Control-Specific Application Map

| Control Type | Theme Override | Notes |
|---|---|---|
| `Label` | font + color | Use for HUD text, menu text, stats |
| `Button` | font + styleboxes | All primary actions |
| `TextureProgressBar` | fill / tint / stylebox | HP, posture, loading strips |
| `PanelContainer` | panel stylebox | Menus, cards, modal bodies |
| `MarginContainer` | spacing only | No visual styling needed |
| `ColorRect` | overlay color | Modal veil and fade layers |
| `TextureRect` | tint if needed | Icons, silhouettes, emblems |

## 8) Glow and Accent Rules

- Use `ui_cyan_glow` for positive selection or active execution states.
- Use `ui_amber` for warning or reward emphasis.
- Use `ui_dark_red` only when the UI is communicating danger, death, or destructive action.
- Glow should be described or implemented as a small spread bloom, not as a heavy neon effect.

## 9) Resolution and Readability Notes

- Theme sizes should be comfortable at 1280×720 but designed from 1536×864.
- Do not hardcode layout positions in the theme; keep those in scenes.
- Theme should standardize appearance, not layout.
- Ensure font size overrides exist for HUD, modal headings, and large victory titles.

## 10) A-1 Completion Checklist

- [x] Semantic UI tokens defined
- [x] Godot `Theme` resource target identified
- [x] StyleBox family mapped
- [x] Font roles and sizes mapped
- [x] Button state hierarchy documented
- [x] Control-specific application guidance documented
- [x] Glow and accent rules defined
- [x] Inspector-level field structure described

## 11) Handoff Summary

Task A-1 is complete when the implementation team can create `theme.tres` from these mappings without inventing new colors, borders, or state rules. The goal is one shared UI language across all screens.
