# UI-01 — HUD Godot Implementation Blueprint

## Purpose

This document breaks the HUD screen into an implementation-ready Godot plan. It is intended to guide Codex when building the actual `Control` scene, theme bindings, state updates, and animation hooks.

## 1) Scene Goals

The HUD must:
- stay readable at combat speed
- preserve gameplay visibility
- update instantly when player state changes
- animate smoothly without distracting from action
- scale cleanly from 1280×720 to 3840×2160

## 2) Recommended Scene Structure

```text
CanvasLayer (layer 100)
└── Control (HUDRoot)
    ├── TopLeftAnchor
    │   ├── HPContainer
    │   │   ├── HPBackground
    │   │   └── HPFill
    │   └── PostureContainer
    │       ├── PostureBackground
    │       └── PostureFill
    ├── TopRightAnchor
    │   ├── WeaponIcon
    │   ├── AmmoContainer
    │   │   ├── AmmoIcon
    │   │   └── AmmoLabel
    │   └── OptionalWeaponNameLabel
    ├── CenterAnchor
    │   └── ExecutePrompt
    │       ├── ExecuteIcon
    │       └── ExecuteLabel
    └── BottomRightAnchor
        ├── WeaponSwapHint
        │   ├── SwapIcon
        │   └── SwapLabel
        └── RiftCellCounter
            ├── RiftCellIcon
            └── RiftCellLabel
```

## 3) Node Responsibilities

### `CanvasLayer (layer 100)`
- Keeps HUD above gameplay.
- Avoid placing gameplay-dependent elements inside the world scene.

### `Control (HUDRoot)`
- Root layout node.
- Owns screen anchoring and safe-area behavior.

### `TopLeftAnchor`
- Anchors HP and posture elements to the upper left.
- Use margins rather than fixed x/y positions.

### `TopRightAnchor`
- Holds weapon icon and ammo info.
- Align icon and text on the same baseline where possible.

### `CenterAnchor`
- Hosts the execute prompt.
- Keep separate so pulse/alpha animation does not affect other UI.

### `BottomRightAnchor`
- Holds swap hint and Rift Cell counter.
- Should remain compact and visually quiet.

## 4) Control Type Recommendations

| Element | Suggested Node Type | Notes |
|---|---|---|
| HP background | `TextureRect` or custom `Control` | Use 9-slice or a simple draw path |
| HP fill | `TextureProgressBar` or custom `Control` | Best candidate for smooth value interpolation |
| Posture background | `TextureRect` | Small and lightweight |
| Posture fill | `TextureProgressBar` or custom `Control` | Only visible when active |
| Weapon icon | `TextureRect` | Simple silhouette container |
| Ammo label | `Label` | Use monospace font or theme override |
| Execute prompt | `HBoxContainer` with `TextureRect` + `Label` | Easy to center and pulse as a unit |
| Swap hint | `HBoxContainer` | Keep icon and text aligned |
| Rift Cell counter | `HBoxContainer` | Icon and count should sit tightly together |

## 5) Theme Bindings

### Shared Theme Inputs
- `ui_dark_iron`
- `ui_brass`
- `ui_cyan`
- `ui_cyan_glow`
- `ui_amber`
- `ui_dark_red`
- `ui_text_primary`
- `ui_text_secondary`
- `ui_text_disabled`

### Suggested StyleBox Usage
- HP panel: dark iron fill, brass border.
- Posture bar: thin dark frame with a warm gradient fill.
- Labels: transparent background, text-only.
- Prompt and counters: no heavy framing unless required for readability.

## 6) HUD State Model

### Core Inputs
- `current_hp`
- `max_hp`
- `current_posture`
- `max_posture`
- `current_weapon_id`
- `current_ammo`
- `max_ammo`
- `rft_cells`
- `can_execute`
- `can_swap_weapon`

### HUD Conditions
| Condition | Trigger | Expected UI Reaction |
|---|---|---|
| HP changed | damage or heal | smooth fill tween and brief flash |
| HP critical | below threshold | pulsing critical state |
| Posture active | enemy damaged | posture bar appears |
| Posture broken | break threshold reached | stronger pulse or glow |
| Execute available | broken enemy in range | center prompt appears |
| Ammo low | below threshold | label switches to amber |
| Ammo empty | zero ammo | red warning flash |
| Weapon swap | weapon changed | icon slide animation |
| Rift Cells collected | pickup event | counter bounce |

## 7) Animation Implementation Plan

### HP Bar
- Use tweened value interpolation for visible fill.
- Flash the border red briefly on damage.
- Add a low-HP pulse below 30%.

### Posture Bar
- Keep hidden until the player is actively damaging an enemy.
- Tween toward the current posture value.
- On break, pulse the bar or add a stronger glow.

### Weapon Icon
- Animate out and in when the weapon changes.
- Keep the movement short and snappy.

### Execute Prompt
- Fade and slightly scale in when execute becomes available.
- Maintain a slow pulse while active.
- Hide immediately when the condition is no longer valid.

### Rift Cell Counter
- Use a small scale bounce on pickup.
- Avoid competing with combat feedback.

## 8) Recommended Signals / Hooks

The HUD should respond to gameplay signals rather than polling wherever possible.

### Suggested Events
- `health_changed(current, max)`
- `posture_changed(current, max, visible)`
- `weapon_changed(weapon_id, icon_texture)`
- `ammo_changed(current, max)`
- `rift_cells_changed(count)`
- `execute_state_changed(available)`
- `weapon_swap_state_changed(available)`

## 9) Resolution and Anchoring Notes

- Use top-left, top-right, center, and bottom-right anchors.
- Keep all margins aligned to the 8 px grid.
- Design the HUD to remain readable at both 16:9 and higher resolutions.
- Avoid absolute placement except for very small icon spacing inside a container.

## 10) Asset Bindings Needed for Codex

| UI Element | Required Asset |
|---|---|
| HP fill | `ui_hud_hp_fill.png` |
| HP frame | `ui_hud_hp_frame.png` |
| Posture fill | `ui_hud_posture_fill.png` |
| Posture frame | `ui_hud_posture_frame.png` |
| Weapon icon | weapon silhouette texture |
| Ammo icon | `ui_icon_ammo.png` |
| Execute icon | `ui_icon_execute.png` |
| Weapon swap icon | `ui_icon_weapon_swap.png` |
| Rift cell icon | `ui_icon_rift_cell.png` |
| Numeric font | HUD monospace font resource |

## 11) Implementation Checklist

- [ ] Create HUD `CanvasLayer`
- [ ] Build root `Control` with corner anchors
- [ ] Bind HP bar to health state
- [ ] Bind posture bar to enemy damage state
- [ ] Bind weapon icon to current weapon
- [ ] Bind ammo counter to current ammo
- [ ] Bind execute prompt to broken-enemy state
- [ ] Bind Rift Cell counter to pickup events
- [ ] Add tweens for all major state changes
- [ ] Verify readability against light and dark scenes

## 12) Handoff Summary

The HUD should be built as a single coherent combat instrument panel. It needs strong readability, low motion cost, and clean state transitions. If the first pass can only get one thing right, it should be the clarity and immediacy of health, ammo, and execute feedback.
