# UI-14 — Accessibility Overlay

## 1) Layout Mockup

```text
Canvas: 1536 × 864

┌──────────────────────────────────────────────────────────────────────────────┐
│                            ACCESSIBILITY                                     │
│                                                                              │
│   High contrast mode      [ toggle ]                                         │
│   Damage flash intensity  [ slider ]                                         │
│   Screen shake scale      [ slider ]                                         │
│   Colorblind preset       [ options ]                                        │
│                                                                              │
│                               [ Apply ] [ Back ]                             │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- Keep this screen structurally close to `Settings` so players immediately understand it as a specialized system panel.
- Group toggles and sliders in a clean vertical stack for readability.
- Leave enough space between each control to make pointer and controller navigation easy.
- Apply and Back remain at the bottom so changes are always consciously confirmed.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| Screen backdrop | default | `#0a0a14` | Dark modal veil |
| Title text | default | `#d4a843` | Amber heading |
| Control panel bg | default | `#1a1a20` | Dark iron surface |
| Control panel border | default | `#8b7355` | Brass edge |
| Toggle on | active | `#40c060` | Strong success green |
| Toggle off | inactive | `#404040` | Dimmed neutral |
| Slider fill | active | `#40c0ff` | Cyan adjuster track |
| Slider handle | active | `#f4f0e8` | High contrast handle for visibility |
| Preset option | default | `#d0d0d0` | Neutral selectable text |
| Preset option | selected | `#40c0ff` | Cyan selected state |
| Apply button | active | `#40c0ff` | Primary action |
| Back button | idle | `#1a1a20` | Secondary action |

### Typography
- Title: 32–40 px, bold condensed.
- Control labels: 16–18 px, regular.
- Option values: 14–16 px, regular or monospace where helpful.
- Helper text: 12–14 px, muted.

### Visual Rules
- This screen should prioritize legibility above all else.
- Make active states unmistakable so users can find the right controls quickly.
- Use the same modal structure as the settings screen to keep the accessibility layer familiar.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| Screen reveal | open accessibility overlay | overlay fade to 90% | 0.25s | ease-out | Simple modal entry |
| Title reveal | screen open | alpha 0 → 1, y +6 px → 0 px | 0.18s | ease-out | Same header treatment as settings |
| Toggle switch | change state | knob slides left/right | 0.12s | ease-out | Clear, tactile feedback |
| Slider drag | value change | fill and handle update live | live | n/a | Keep adjustments immediate |
| Preset selection | choose colorblind mode | selected option glows cyan | 0.1s | ease-out | Emphasize current preset |
| Apply press | confirm changes | quick cyan flash | 0.12s | ease-in | Confirmation remains crisp |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| Accessibility overlay | fullscreen | Modal veil |
| Control panel frame | 960×560 | 9-slice safe |
| Toggle switch style | 64×32 | On/off control resource |
| Slider style set | variable | Track, fill, handle |
| Preset option icons | 24×24 | Optional colorblind indicators |
| Apply button frame | 200×48 | Shared primary CTA |
| Back button frame | 200×48 | Secondary action |

### Implementation Handoff Notes
- Accessibility should sit beside the standard settings system visually, but remain easy to identify as a dedicated usability screen.
- Keep the controls direct and uncluttered, because accessibility settings are most useful when they can be found and changed quickly.
- Use strong text contrast and clear control states to support the screen’s own goals.
