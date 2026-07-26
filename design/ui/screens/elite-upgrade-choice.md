# UI-05 — Elite Upgrade Choice

## 1) Layout Mockup

```text
Canvas: 1536 × 864

┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│                             CHOOSE YOUR UPGRADE                              │
│                                                                              │
│        ┌──────────────┐   ┌──────────────┐   ┌──────────────┐              │
│        │   ⚡ ICON    │   │   🛡 ICON    │   │   ✦ ICON    │              │
│        │              │   │              │   │              │              │
│        │  +20% DMG    │   │  15% DR      │   │  +3 AMMO/S   │              │
│        │              │   │              │   │              │              │
│        │ [ SELECT ]   │   │ [ SELECT ]   │   │ [ SELECT ]   │              │
│        └──────────────┘   └──────────────┘   └──────────────┘              │
│                                                                              │
│                            Time remaining: 15s                               │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- Keep the cards horizontally centered with equal gaps so the choice feels fair.
- The title should sit in the upper third to make room for the three-card decision field.
- Use the bottom countdown as the only persistent urgency element.
- Card content should be simple and legible, with icon, benefit, and action stacked vertically.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| Screen veil | default | `ui_overlay` | Dim the gameplay behind the modal |
| Title text | default | `ui_amber` | Amber headline, reward-like tone |
| Title accent | default | `ui_cyan` | Thin cyan edge or underline |
| Card bg | default | `ui_dark_iron` | Dark iron panel |
| Card border | default | `ui_brass` | Brass frame, 2–3 px visual weight |
| Card hover border | focus | `ui_cyan` | Cyan highlight, more readable than pure white |
| Card selected flash | confirm | `ui_white` | White flash for 0.1s |
| Icon accent | varies | `ui_cyan` / `ui_amber` / `ui_success` | Match upgrade type |
| Upgrade text | default | `ui_text_primary` | Clear and concise |
| Upgrade value | default | `ui_white` | Slightly brighter for emphasis |
| Countdown label | default | `ui_text_secondary` | Low-key urgency |
| Countdown bar | active | `ui_amber` | Amber-to-orange fill |
| Timeout warning | final 3s | `ui_dark_red` | Red edge pulse |

### Typography
- Title: 28–36 px, bold condensed.
- Card benefit text: 22–26 px, bold.
- Supporting text: 14–16 px, regular.
- Countdown: 16–18 px monospace.

### Visual Rules
- Upgrade cards should feel like tactical choices, not loot box rewards.
- Reuse the same dark iron base, brass edge, and cyan hover language established by the HUD and result screens.
- Avoid decorative clutter; the strongest hierarchy is icon → benefit → select.
- Use distinct color coding per upgrade type so fast scanning remains easy.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| Screen reveal | elite room clear | fade in overlay to 0.88 alpha | 0.25s | ease-out | Fast modal entry keeps momentum |
| Title reveal | screen open | alpha 0 → 1, y +8 px → 0 px | 0.18s | ease-out | Minimal delay before choice appears |
| Card reveal | on open | cards stagger in from 0.96 scale to 1.0 | 0.2s each | ease-out | Slightly offset delays for polish |
| Hover/focus | pointer enters card | translateY -8 px, scale 1.00 → 1.03, 4 px cyan glow | 0.15s | ease-out | Feels responsive and premium |
| Selection flash | card chosen | white flash 0.1s then fade cards | 0.12s | linear/ease-out | Make the choice feel locked in instantly |
| Countdown tick | each second | label nudges + bar advances | 1.0s per tick | ease-out | Keep urgency visible without stutter |
| Timeout auto-pick | timer expires | selected card flashes, others fade | 0.18s | ease-in | Automatic decision must feel authoritative |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| Elite upgrade veil | fullscreen | Dark modal overlay |
| Upgrade card frame | 280×360 | 9-slice safe dark iron + brass border |
| Upgrade icon base | 64×64 | Generic slot for type-specific icons |
| Upgrade type icon set | 64×64 each | Lightning, shield, ammo, speed, crit, etc. |
| Select button frame | 240×48 | Compact confirm button, aligned to shared CTA size |
| Countdown bar | 400×12 | Thin urgency strip |
| Countdown icon / marker | 24×24 | Optional timer emblem |
| Hover highlight effect | 1 layer | Cyan glow texture or dynamic stylebox |

### Implementation Handoff Notes
- This screen establishes the card-selection language for future shops and choice overlays.
- Maintain strong visual spacing so the player can decide quickly under pressure.
- Keep the selection feel crisp; do not let the modal overstay its welcome.
