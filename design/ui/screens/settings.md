# UI-09 — Settings

## 1) Layout Mockup

```text
Canvas: 1536 × 864

┌──────────────────────────────────────────────────────────────────────────────┐
│                                  SETTINGS                                    │
│                                                                              │
│   [ Audio ] [ Video ] [ Controls ] [ Accessibility ]                       │
│                                                                              │
│   left panel / options list                 right panel / preview or notes   │
│                                                                              │
│                               [ Apply ] [ Back ]                             │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- Use a tabbed layout so each settings category stays clearly grouped.
- Keep the active tab visually stronger than the rest, but still aligned to the shared UI system.
- Reserve space for a right-side detail panel so future options can expand without reorganizing the screen.
- Apply and Back should remain at the bottom-center for predictable confirmation flow.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| Screen backdrop | default | `#0a0a14` | Dimmed modal over background |
| Settings title | default | `#d4a843` | Amber heading |
| Tab bar bg | default | `#1a1a20` | Dark iron strip |
| Tab border | default | `#8b7355` | Brass edge |
| Active tab | focused | `#40c0ff` | Cyan highlight and brighter text |
| Inactive tab text | idle | `#808080` | Secondary emphasis |
| Option panel bg | default | `#14141a` | Slightly deeper than tab bar |
| Option panel border | default | `#8b7355` | Consistent brass frame |
| Slider fill | active | `#40c0ff` | Cyan value track |
| Toggle on | active | `#40c060` | Success green |
| Toggle off | inactive | `#404040` | Dimmed control state |
| Apply button | active | `#40c0ff` | Primary confirmation |
| Back button | idle | `#1a1a20` | Secondary action |

### Typography
- Title: 32–40 px, bold condensed.
- Tabs: 18–22 px, medium weight.
- Labels: 14–16 px, regular.
- Values / keybinds: 16–18 px, monospace where numeric stability matters.

### Visual Rules
- The settings screen should feel like a tool panel, not a website form.
- Use the same card and button language as the rest of the UI, but let sliders and toggles carry most of the interaction load.
- Keep spacing generous so multiple input types remain readable.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| Screen reveal | open settings | overlay fade to 90% | 0.25s | ease-out | Calm modal entrance |
| Title reveal | screen open | alpha 0 → 1, y +6 px → 0 px | 0.18s | ease-out | Match other modal headers |
| Tab switch | change category | underline / highlight slides to new tab | 0.12s | ease-out | Fast but visible |
| Control hover | pointer over item | border brightens + slight lift | 0.1s | ease-out | Light tactile feedback |
| Slider drag | value change | track updates smoothly | live | n/a | No extra delay |
| Apply press | confirm changes | quick cyan flash then return | 0.12s | ease-in | Confirms save without drama |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| Settings overlay | fullscreen | Modal veil |
| Settings panel frame | 1000×620 | 9-slice safe, supports tabs and side panel |
| Tab button frame | 180×48 | Shared tab style |
| Slider track and handle | variable | Theme-based Control resources |
| Toggle switch icons | 32×32 | On / off states |
| Apply button frame | 200×48 | Primary confirmation |
| Back button frame | 200×48 | Secondary action |

### Implementation Handoff Notes
- This screen needs to be extensible because controls and accessibility are likely to grow.
- Keep tab states and focus states consistent with the rest of the UI family.
- Favor clarity over decorative detail; settings are for adjustment, not atmosphere.
