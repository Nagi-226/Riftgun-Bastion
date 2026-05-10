# UI-06 — Weapon Select

## 1) Layout Mockup

```text
Canvas: 1536 × 864

┌──────────────────────────────────────────────────────────────────────────────┐
│                              SELECT LOADOUT                                  │
│                                                                              │
│   SLOT 1                                SLOT 2                               │
│   ┌──────────────────────┐             ┌──────────────────────┐             │
│   │   weapon row         │             │   weapon row         │             │
│   │   card card card     │             │   card card card     │             │
│   └──────────────────────┘             └──────────────────────┘             │
│                                                                              │
│                         [ DEPLOY ]                                           │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- Split the canvas into two equal halves so each weapon slot feels equally important.
- Keep the active card in each row centered in its lane whenever possible.
- Reserve the bottom-center for the deploy button so confirmation is always in one predictable place.
- Locked weapons can sit in the same row, but visually recede behind available choices.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| Screen backdrop | default | `ui_overlay` | Dark modal panel over pre-run background |
| Title text | default | `ui_amber` | Amber industrial heading |
| Slot panel bg | default | `ui_dark_iron` | Dark iron container |
| Slot panel border | default | `ui_brass` | Brass edge, consistent with other UI cards |
| Weapon card bg | default | `ui_dark_panel` | Slightly darker than slot panel for separation |
| Weapon card border | focus | `ui_cyan` | Cyan outline on current selection |
| Weapon card border | locked | `ui_text_disabled` | Dimmed, inactive frame |
| Weapon card text | default | `ui_text_primary` | Clear item name and stat line |
| Weapon card text | locked | `ui_text_disabled` | Reduced opacity / disabled state |
| Deploy button | idle | `ui_dark_iron` | Dark iron fill |
| Deploy button | hover/active | `ui_cyan` | Cyan glow for confirmation |
| Deploy button border | idle | `ui_brass` | Brass frame |

### Typography
- Title: 32–40 px, bold condensed.
- Weapon name: 18–22 px, medium weight.
- Stat line: 14–16 px, regular.
- Deploy button: 18–22 px, medium weight.

### Visual Rules
- Keep the screen tactical and compact; it should feel like pre-combat equipment selection, not a shop.
- Use the same button and panel system as the other UI screens so the player learns one family of controls.
- Weapon cards should read clearly at a glance, especially when a loadout has multiple similar silhouettes.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| Screen reveal | entering weapon select | fade overlay to 88% | 0.25s | ease-out | Quick modal entry |
| Title reveal | screen open | alpha 0 → 1, y +8 px → 0 px | 0.18s | ease-out | Match other modal headers |
| Slot panel reveal | on open | alpha 0 → 1, scale 0.98 → 1.0 | 0.2s | ease-out | Subtle build-in |
| Card hover/focus | selection changes | translateY -8 px, border glow cyan | 0.15s | ease-out | Crisp and responsive |
| Locked card treatment | unavailable item | desaturate + opacity drop | instant | n/a | No animation delay needed |
| Deploy press | confirm loadout | quick flash then fade | 0.12s | ease-in | Immediate start of run transition |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| Weapon select modal overlay | fullscreen | Dark veil for the pre-run screen |
| Slot panel frame | 720×540 each | 9-slice safe, left and right variants can share the same base |
| Weapon card frame | 120×80 | Small selectable card |
| Locked card overlay | 120×80 | Padlock / dimming layer |
| Weapon icon set | 48×48 each | Silhouette icons for each weapon |
| Stat glyphs | 16×16 each | Damage, range, fire rate, etc. |
| Deploy CTA button | 240×48 | Standard industrial button, matches shared CTA size |

### Implementation Handoff Notes
- Reuse the same card border language established by elite choice and other selection screens.
- Keep navigation fast and predictable; the player should be able to confirm a loadout in a few inputs.
- This screen should be easy to extend when more weapons are added later.
