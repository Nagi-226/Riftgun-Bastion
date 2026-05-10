# Riftgun Bastion — UI Implementation Handoff

## Purpose

This document converts the UI master plan into an implementation-ready handoff for Codex. It summarizes the expected work sequence, the required deliverables, and the constraints that should remain stable while the UI is built in Godot.

## 1) Recommended Build Order

### Phase 1 — Vertical Slice UI
1. In-Game HUD
2. Death Screen
3. Stage Clear Screen
4. Elite Upgrade Choice
5. Room Transition Overlay

### Phase 2 — Play Loop Support
1. Weapon Select
2. Pause Menu
3. Loading Screen

### Phase 3 — Meta and System UI
1. Main Menu
2. Settings
3. Save Slot Management
4. Post-Run Stats
5. Blueprint Unlock
6. Accessibility Overlay

## 2) Required Godot Structure

### Scene Organization
- Each screen should be its own `.tscn` file.
- HUD and overlays should live in `CanvasLayer` nodes.
- Modal screens should not be embedded directly into gameplay scenes.
- Use shared style resources whenever possible.

### Node and Layout Expectations
- Prefer `Control`-based scenes.
- Use `MarginContainer`, `VBoxContainer`, `HBoxContainer`, `CenterContainer`, and `GridContainer` where appropriate.
- Anchor to edges or center instead of hardcoding pixel coordinates.
- Keep resolution handling compatible with 1280×720 through 3840×2160.

## 3) Shared Resources to Build First

1. `res://assets/ui/theme.tres`
2. Default button frame set
3. Default panel frame set
4. Modal veil overlay
5. Shared HUD numeric font
6. Shared title/display font
7. Shared icon slot / placeholder styles

## 4) Behavioural Rules

### Animation
- Use Tweens or signals rather than per-frame polling when possible.
- Keep transitions short and responsive.
- Use smooth value interpolation for bars and counters.

### Readability
- HUD must be legible from a TV distance.
- Menu states must be obvious at a glance.
- Critical states should not rely on subtle color differences alone.

### Performance
- Keep animated UI elements under control.
- Avoid unnecessary redraw loops.
- Do not overcomplicate the first pass with feature-rich effects.

## 5) Screen-Specific Implementation Targets

### HUD
- Health bar with damage flash and critical state.
- Posture bar with contextual visibility.
- Weapon icon and ammo counter.
- Execute prompt with pulse animation.
- Rift cell counter and weapon swap hint.

### Death Screen
- Death title and silhouette illustration.
- Staggered stats reveal.
- Primary retry CTA.
- Secondary main menu option.

### Stage Clear
- Victory title.
- Struck-through boss name.
- Summary stats with count-up.
- Grade badge.
- Continue CTA.

### Elite Upgrade Choice
- Three-card decision layout.
- Hover/focus lift.
- Selection flash.
- Countdown and timeout fallback.

### Room Transition Overlay
- Quick fade-out / fade-in mask.
- Optional room name text.

### Later Screens
- Weapon select rows.
- Pause menu stack.
- Main menu identity screen.
- Settings tabs and sliders.
- Save slot cards.
- Post-run analytics.
- Blueprint tree.
- Loading indicator.
- Accessibility toggles.

## 6) Handoff Checklist for Codex

Before implementing each screen, confirm:
- The relevant screen spec file exists in `design/ui/screens/`.
- The asset list is understood.
- The shared UI theme tokens are applied.
- The screen follows the shared panel/button language.
- The interaction states are clear: idle, hover, focus, active, disabled.
- Any animation can be built with Godot’s `Tween`, theme, or simple state changes.

## 7) Constraints That Should Stay Stable

- Canvas planning resolution: 1536 × 864.
- UI chrome palette: dark iron, brass, cyan, amber, red.
- Minimum readability standard: no UI element should rely on tiny or low-contrast text for core information.
- Motion should enhance feedback, not delay play.
- All UI should remain visually cohesive across screens.

## 8) Final Note

The objective is to build a UI family, not a collection of unrelated screens. If a new screen needs to be added later, it should inherit from the same language defined here rather than introducing a new one.
