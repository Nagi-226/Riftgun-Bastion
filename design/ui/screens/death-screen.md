# UI-02 — Death Screen

## 1) Layout Mockup

```text
Canvas: 1536 × 864

┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│                         ╔════════════════════╗                               │
│                         ║   GUNNER DOWN     ║                               │
│                         ╚════════════════════╝                               │
│                                                                              │
│                         ☠  SILHOUETTE ART  ☠                                │
│                                                                              │
│                 Rooms Cleared: 5 / 8                                         │
│                 Enemies Defeated: 12                                          │
│                 Rift Cells Earned: ✦ 38                                       │
│                                                                              │
│                     ┌──────────────────────────┐                             │
│                     │        TRY AGAIN         │                             │
│                     └──────────────────────────┘                             │
│                                                                              │
│                         Return to Main Menu                                   │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- Center the entire composition to create a calm, readable post-failure pause.
- Keep the title slightly above center so the silhouette can occupy the emotional core.
- Stats should appear as a tidy vertical stack, all left-aligned to the same column.
- Primary action sits below the stats with generous spacing so the restart decision feels deliberate.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| Screen overlay | default | `ui_overlay` | Full-screen dark veil over frozen gameplay frame |
| Title frame | default | `ui_dark_iron` | Very subtle panel, nearly flat |
| Title text | default | `ui_dark_red` | Dark red, slightly desaturated |
| Title glow | default | `ui_dark_red` | Soft crimson haze, low spread |
| Silhouette art | default | `ui_dark_red` | Semi-transparent hero outline, no gore |
| Stat text | default | `ui_text_primary` | Clean, high-contrast body copy |
| Stat labels | default | `ui_text_secondary` | Secondary emphasis only |
| Primary button | idle | `ui_dark_iron` | Dark iron fill with brass border |
| Primary button border | idle | `ui_brass` | Thin industrial frame |
| Primary button | hover/active | `ui_amber` | Amber glow and brighter edge |
| Primary button text | active | `ui_white` | Bright enough to feel decisive |
| Secondary link | idle | `ui_text_secondary` | Text-only, low emphasis |
| Secondary link | hover | `ui_amber` | Minimal glow only |

### Typography
- Title: condensed bold, 40–48 px.
- Stats: monospace or clean sans, 18 px.
- Secondary link: 16 px.

### Visual Rules
- The screen should feel fair and composed rather than punitive.
- Reuse the same dark iron + brass panel language used by the HUD and later choice screens.
- Avoid heavy particle effects; the frozen gameplay frame already carries the weight.
- Use red sparingly so the button remains the most legible focal point after the title.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| Screen fade-in | player death resolves | black 100% → overlay 90% | 0.5s | ease-in-out | Arrive cleanly after death animation completes |
| Title reveal | screen start | alpha 0 → 1, y +8 px → 0 px | 0.22s | ease-out | Slight downward settle gives weight |
| Silhouette reveal | after title | alpha 0 → 1 | 0.18s | ease-out | Keep it understated and readable |
| Stat line reveal | staggered per line | alpha 0 → 1, y +6 px → 0 px | 0.18s each | ease-out | 180–220 ms delay between lines |
| Try Again button | idle pulse | scale 1.00 → 1.04 → 1.00 | 1.4s loop | ease-in-out | Gentle heartbeat, not frantic |
| Button hover | pointer/focus | scale 1.00 → 1.02 | 0.1s | ease-out | Immediate tactile feedback |
| Restart transition | confirm try again | overlay flashes to black | 0.3s | ease-in | Clean handoff into new run |
| Menu transition | confirm main menu | crossfade to menu | 0.45s | ease-in-out | Preserve flow between screens |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| Overlay veil | fullscreen | Semi-transparent black modal layer |
| Title plate | 420×96 | Dark iron plate, optional brass corner detail |
| Death silhouette illustration | 256×256 | Hero outline, centered, semi-transparent |
| Death emblem / skull motif | 128×128 | Optional icon for reuse in menus |
| Primary CTA button frame | 240×48 | 9-slice safe industrial button |
| Secondary link treatment | text-only | No frame needed |
| Stat row template | variable | Fixed-width numeric layout preferred |
| Numeric font resource | n/a | Monospace digits for stable count-up |

### Implementation Handoff Notes
- Keep the screen emotionally steady; the design goal is clarity and encouragement.
- The UI should communicate “try again” immediately without overwhelming the player.
- No gore necessary; silhouette + typography is enough for tone.
