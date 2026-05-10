# Riftgun Bastion — Godot Screen Node Templates

## Purpose

This document provides practical starting node hierarchies for Codex when building the UI screens in Godot. The goal is not to prescribe exact final scenes, but to establish a consistent structure that makes implementation predictable and scalable.

## 1) Shared Screen Template

```text
CanvasLayer
└── Control (root)
    ├── ColorRect / TextureRect (veil or background)
    ├── MarginContainer
    │   └── CenterContainer
    │       └── VBoxContainer / HBoxContainer / GridContainer
    └── Optional transition / feedback nodes
```

### Shared Rules
- Put full-screen overlays on a `CanvasLayer`.
- Keep content anchored through containers rather than hardcoded coordinates.
- Use a root `Control` so resizing stays predictable.
- Keep animation targets separated from layout containers when possible.

## 2) HUD Template

```text
CanvasLayer (HUD)
└── Control
    ├── TopLeftContainer
    │   ├── HPBarRoot
    │   └── PostureBarRoot
    ├── TopRightContainer
    │   ├── WeaponIcon
    │   └── AmmoCounter
    ├── CenterLayer
    │   └── ExecutePrompt
    └── BottomRightContainer
        ├── WeaponSwapHint
        └── RiftCellCounter
```

### Notes
- Use anchored containers for each corner.
- Keep posture bar visibility contextual.
- Center prompt should be isolated so it can pulse independently.

## 3) Death Screen Template

```text
CanvasLayer
└── Control
    ├── ColorRect (veil)
    ├── VBoxContainer (centered)
    │   ├── TitleLabel
    │   ├── DeathSilhouette
    │   ├── StatsList
    │   ├── TryAgainButton
    │   └── ReturnToMenuLabel
```

### Notes
- Stagger stats reveal using a small list of Labels.
- Keep the primary button visually distinct from the secondary action.

## 4) Stage Clear Template

```text
CanvasLayer
└── Control
    ├── ColorRect / ParticleLayer
    ├── VBoxContainer
    │   ├── VictoryTitle
    │   ├── BossDefeatLine
    │   ├── StatsPanel
    │   ├── GradeBadge
    │   └── ContinueButton
```

### Notes
- Put the grade badge in a separate node for easier animation.
- Keep the stats panel as a self-contained card.

## 5) Elite Upgrade Choice Template

```text
CanvasLayer
└── Control
    ├── ColorRect (veil)
    ├── VBoxContainer
    │   ├── TitleLabel
    │   ├── HBoxContainer (cards)
    │   │   ├── UpgradeCard1
    │   │   ├── UpgradeCard2
    │   │   └── UpgradeCard3
    │   └── CountdownContainer
```

### Notes
- Build each card as its own `Control` scene if possible.
- Keep card hover and selection animations local to the card scene.

## 6) Weapon Select Template

```text
CanvasLayer
└── Control
    ├── ColorRect (veil)
    ├── HBoxContainer
    │   ├── SlotPanelLeft
    │   │   └── WeaponRow
    │   └── SlotPanelRight
    │       └── WeaponRow
    └── DeployButton
```

### Notes
- A reusable weapon card scene will reduce duplication.
- Each slot panel should be able to scroll horizontally if needed.

## 7) Pause Menu Template

```text
CanvasLayer
└── Control
    ├── ColorRect (veil)
    └── CenterContainer
        └── VBoxContainer
            ├── PauseTitle
            └── MenuList
                ├── ResumeButton
                ├── RestartRoomButton
                ├── SettingsButton
                └── ReturnToMenuButton
```

### Notes
- Keep the focus state obvious at all times.
- Avoid adding unnecessary subpanels unless needed for clarity.

## 8) Main Menu Template

```text
CanvasLayer
└── Control
    ├── BackgroundLayer
    ├── VBoxContainer (centered upper)
    │   ├── TitleLogo
    │   └── MenuList
    └── Optional footer / build info
```

### Notes
- The menu list should sit below the logo with strong breathing room.
- Background should remain visible and atmospheric.

## 9) Settings Template

```text
CanvasLayer
└── Control
    ├── ColorRect (veil)
    ├── VBoxContainer
    │   ├── TitleLabel
    │   ├── TabBar
    │   ├── ContentArea
    │   │   ├── LeftPanel
    │   │   └── RightPanel
    │   └── FooterButtons
```

### Notes
- This screen benefits from a tab component that can be reused in other menus.
- Keep the content area stable even when tabs change.

## 10) Save Slot Template

```text
CanvasLayer
└── Control
    ├── ColorRect (veil)
    ├── VBoxContainer
    │   ├── TitleLabel
    │   ├── SlotGrid
    │   │   ├── SaveSlotCard1
    │   │   ├── SaveSlotCard2
    │   │   └── SaveSlotCard3
    │   └── ActionRow
```

## 11) Blueprint Unlock Template

```text
CanvasLayer
└── Control
    ├── ColorRect (veil)
    ├── VBoxContainer
    │   ├── TitleLabel
    │   ├── TreeViewport
    │   ├── DetailPanel
    │   └── PurchaseRow
```

## 12) Implementation Handoff Summary

- Build reusable card scenes wherever possible.
- Keep the root structure consistent across screens so transitions feel coherent.
- Favor clean container hierarchies over manual positioning.
- Animate children, not layout roots, unless the whole screen is transitioning.
