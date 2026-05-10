# Riftgun Bastion — UI Theme Blueprint

## Purpose

This document turns the UI master plan into a reusable theme system for implementation. It exists to keep all HUD, overlay, menu, and meta screens visually consistent while still allowing each screen to express its own function.

## 1) Theme Identity

### Core Look
- Dark industrial surfaces
- Brass edging and muted metal framing
- Cyan as the primary player-facing accent
- Amber for hover, warning, and reward emphasis
- Red reserved for critical danger and failure states

### Visual Character
- Tactical, readable, biomechanical, and restrained
- Panels should feel like instruments built into a fortress, not decorative fantasy UI
- Motion should communicate state change, never draw attention away from play

## 2) Shared Surface Language

### Panel Hierarchy
| Level | Usage | Surface | Border | Notes |
|---|---|---|---|---|
| L1 | HUD strips, small counters | `#1a1a20` | `#8b7355` | Thin, low-profile, high-readability surfaces |
| L2 | Menu cards, selection cards | `#1a1a20` | `#8b7355` | Same base material, slightly stronger framing |
| L3 | Modal overlays | `#0a0a14` over scene | `#8b7355` or cyan focus | Screen-dimming layer with clear focus structure |
| L4 | System dialogs | `#14141a` or `#1a1a20` | amber/red/cyan as needed | Highest emphasis for confirmation states |

### Border Rule
- Use brass borders for default structure.
- Use cyan borders only for the active or selected state.
- Use red borders only for destructive or critical danger states.

### Surface Rule
- Never use pure black for content panels.
- Keep all content panels slightly lifted from the background using dark iron values.
- Preserve enough contrast for TV-distance readability.

## 3) Typography System

| Usage | Font Direction | Size Range | Weight | Notes |
|---|---|---:|---|---|
| Title / logo | condensed industrial display | 48–72 px | bold | Main menu and victory screens |
| Section header | condensed sans or monospace | 24–40 px | bold | Modal titles and screen headings |
| HUD counters | monospace | 16–20 px | regular | Fixed-width numerals preferred |
| Body text | clean sans-serif | 14–16 px | regular | Instructions, metadata, descriptions |
| Button labels | condensed sans | 18–22 px | medium | Clear, compact, high legibility |
| Small labels | clean sans-serif | 12–14 px | regular | Only for secondary metadata |

### Typography Rules
- Prefer fixed-width digits wherever values may animate.
- Keep headings short and forceful.
- Do not mix more than two font families across the UI set.

## 4) Color Tokens

| Token | Hex | Usage |
|---|---:|---|
| `ui_dark_iron` | `#1a1a20` | Default panel surface |
| `ui_dark_panel` | `#14141a` | Secondary panel depth |
| `ui_brass` | `#8b7355` | Frame borders, dividers, structural accents |
| `ui_amber` | `#d4a843` | Hover, active warning, reward emphasis |
| `ui_cyan` | `#40c0ff` | Player energy, selection, primary CTA |
| `ui_cyan_glow` | `#80e0ff` | Bright glow and bloom accent |
| `ui_dark_red` | `#c03030` | Death, danger, critical states |
| `ui_text_primary` | `#d0d0d0` | Main readable text |
| `ui_text_secondary` | `#808080` | Labels, hints, metadata |
| `ui_text_disabled` | `#404040` | Locked or inactive content |
| `ui_success` | `#40c060` | Positive progression states |
| `ui_overlay` | `#0a0a14` | Modal veil / screen dimming |
| `ui_white` | `#f4f0e8` | Strong highlight and confirmation text |

## 5) State Language

### Default
- Dark iron panel
- Brass border
- Primary text in light grey

### Hover / Focus
- Cyan border or cyan glow
- Slight lift or scale up
- Optional brighter text treatment

### Active / Selected
- Cyan glow stronger than hover
- White flash for confirm events
- Short motion feedback only

### Warning / Critical
- Amber for caution
- Red for death, damage, or destructive actions
- Keep warning states brief and legible

### Disabled / Locked
- Desaturate surface and text
- Reduce opacity rather than hiding entirely
- Preserve layout stability even when content is unavailable

## 6) Layout Rules

### Grid
- 8 px base grid
- All padding and spacing should align to 8 px increments

### Safety Margins
- 16 px for HUD edges
- 32 px for non-HUD screen edges
- Larger center-screen spacing for modal cards and titles

### Density
- HUD: compact, immediate, and low-profile
- Menus: balanced, centered, and breathable
- Meta screens: denser, but still structured by columns and card groups

## 7) Motion Rules

| Motion Type | Duration | Behavior |
|---|---:|---|
| Value update | 0.2–0.3s | Smooth lerp, never jump |
| Screen transition | 0.3–0.5s | Fade or crossfade |
| Hover feedback | 0.1–0.15s | Small lift + glow |
| Appear animation | 0.2–0.3s | Fade in with slight scale |
| Disappear animation | 0.15–0.2s | Fade out with slight shrink |
| Damage flash | 0.1s | Instant, then fade |
| Count-up / tally | 0.5–0.8s | Roll numbers cleanly |

### Motion Rule
- If the animation slows decision-making, it is too long.
- Interactive states should never wait longer than the player expects.

## 8) Shared Asset Taxonomy

### Required Common Assets
- Dark iron panel frame
- Brass border frame
- Cyan hover glow variant
- Amber warning variant
- Red critical variant
- Standard button base
- Standard button hover state
- Standard button pressed state
- Modal veil overlay
- Generic icon slot / frame

### Icon Language
- Single-color silhouette first
- Subtle glow second
- 16, 24, 32, 48, 64 px sizes only where needed
- Avoid realistic illustration detail

## 9) Screen-to-System Mapping

| Screen Family | Primary Surface | Primary Accent | Notes |
|---|---|---|---|
| HUD | L1 panel strips | Cyan | Must stay out of the way of combat |
| Death / Clear screens | L3 modal + L4 panels | Red / Cyan / Amber | Emotive but restrained |
| Elite / Weapon Select | L2 cards | Cyan / Amber | Fast decision surfaces |
| Main Menu | L2/L3 mix | Amber / Cyan | Brand identity screen |
| Settings / Save / Meta | L2/L4 panels | Cyan + amber | Functional system screens |

## 10) Implementation Handoff Notes

- Build one Godot `Theme` resource around these tokens.
- Use the same button and card style across all UI scenes.
- Keep the border hierarchy consistent so every screen feels part of one product.
- Treat cyan as the player’s “current focus” language.
- Treat amber as “attention required” language.
- Treat red as “danger or irreversible action” language.
