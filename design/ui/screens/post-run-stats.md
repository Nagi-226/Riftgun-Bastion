# UI-11 — Post-Run Stats

## 1) Layout Mockup

```text
Canvas: 1536 × 864

┌──────────────────────────────────────────────────────────────────────────────┐
│                              RUN SUMMARY                                     │
│                                                                              │
│   ┌──────────────────────────────┐   ┌───────────────────────────────────┐  │
│   │ Total time                   │   │ Damage by weapon                  │  │
│   │ Rooms cleared                │   │ Enemies by type                   │  │
│   │ Rift Cells earned            │   │ Time per room                     │  │
│   │ Grade                        │   │ Upgrades collected                │  │
│   └──────────────────────────────┘   └───────────────────────────────────┘  │
│                                                                              │
│                             [ Continue ]                                    │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- Split the content into a compact summary column and a wider detail column so the screen can expand without losing structure.
- Keep the core summary at the left and detailed breakdowns on the right for scanability.
- The continue button should remain isolated at the bottom to mark the end of the results pass.
- If content grows, the right column should become scrollable rather than forcing the entire layout to compress.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| Screen backdrop | default | `#0a0a14` | Dimmed celebration-style overlay |
| Title text | default | `#40c0ff` | Cyan run-report heading |
| Summary panel bg | default | `#1a1a20` | Dark iron card |
| Detail panel bg | default | `#14141a` | Slightly deeper surface |
| Panel border | default | `#8b7355` | Brass frame across both columns |
| Metric label | default | `#808080` | Secondary metadata |
| Metric value | default | `#f4f0e8` | High-contrast numeric text |
| Highlight stat | default | `#d4a843` | Accent for grades or key totals |
| Continue button | idle | `#1a1a20` | Shared industrial button |
| Continue button | active | `#40c0ff` | Cyan pulse for confirmation |

### Typography
- Title: 32–40 px, bold condensed.
- Core metrics: 18–20 px, monospace or clean sans.
- Detail headings: 16–18 px, bold.
- Detail text: 14–16 px, regular.

### Visual Rules
- The post-run screen should feel analytical but still part of the game’s diegetic UI family.
- Use strong column separation so the summary remains readable even with denser data.
- Keep the continuing action easy to spot once the player has finished reviewing the run.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| Screen reveal | after clear/death flow | fade overlay to 88% | 0.3s | ease-out | Gentle transition into stats view |
| Summary count-up | on reveal | numbers roll from 0 to final values | 0.5s–0.8s | ease-out | Same feedback language as victory screen |
| Detail section reveal | after summary | staggered lines fade in | 0.18s each | ease-out | Keeps dense info readable |
| Scroll appearance | if content exceeds viewport | scrollbar fades in subtly | instant / 0.1s | ease-out | Only present when needed |
| Continue press | confirm | quick cyan flash | 0.12s | ease-in | End-of-run confirmation should be immediate |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| Run summary overlay | fullscreen | Modal background |
| Summary panel frame | 420×520 | 9-slice safe |
| Detail panel frame | 720×520 | 9-slice safe, scroll-ready |
| Metric icon set | 24×24 | Time, kills, damage, cells, grade |
| Continue CTA button | 240×48 | Shared industrial button |
| Scrollbar style | variable | Theme-based if needed |

### Implementation Handoff Notes
- This screen extends the stage clear language into a fuller report format.
- Keep it structured enough to add more analytics later without redesigning the layout.
- The summary should be readable immediately; the detail column should reward deeper inspection.
