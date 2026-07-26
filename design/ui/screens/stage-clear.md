# UI-03 — Stage Clear Screen

## 1) Layout Mockup

```text
Canvas: 1536 × 864

┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│                         ╔══════════════════════════╗                         │
│                         ║   BASTION BREACHED!     ║                         │
│                         ╚══════════════════════════╝                         │
│                                                                              │
│                         SPORE WARDEN — DEFEATED                              │
│                                                                              │
│                 ┌─────────────────────────────────────┐                      │
│                 │ Time:          3:42                 │                      │
│                 │ Rooms:         8 / 8                │                      │
│                 │ Kills:         24                   │                      │
│                 │ Damage Taken:  142                  │                      │
│                 │ Rift Cells:    ✦ 120                │                      │
│                 │ Grade:          A                   │                      │
│                 └─────────────────────────────────────┘                      │
│                                                                              │
│                    ┌──────────────────────────┐                              │
│                    │        CONTINUE          │                              │
│                    └──────────────────────────┘                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- Keep the celebration centered to feel ceremonial but still compact.
- Title sits top-center; the boss defeat line sits directly beneath it as a strong narrative anchor.
- Stats panel is vertically centered so the eye moves cleanly from title to outcome to score.
- Continue button should land lower than the stats with enough breathing room to avoid accidental activation.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| Background overlay | default | `ui_overlay` | Darkened run frame with subtle particle haze |
| Title text | default | `ui_cyan` | Electric blue victory headline |
| Title accent | default | `ui_amber` | Brass highlight on frame edges |
| Title glow | default | `ui_cyan_glow` | Clean cyan bloom |
| Boss defeat text | default | `ui_text_primary` | Neutral, readable, slightly elevated |
| Strikethrough line | default | `ui_brass` | Brass/iron hybrid tone |
| Stats panel bg | default | `ui_dark_iron` | Dark iron card |
| Stats panel border | default | `ui_brass` | Brass edge for a reward feel |
| Stat labels | default | `ui_text_secondary` | Secondary supporting text |
| Stat values | default | `ui_white` | Light neutral for clarity |
| Grade S | default | `ui_amber` | Gold |
| Grade A | default | `ui_cyan` | Cyan |
| Grade B | default | `ui_success` | Green |
| Grade C | default | `ui_amber` | Amber |
| Grade D | default | `ui_dark_red` | Red |
| Continue button | idle | `ui_dark_iron` | Dark fill |
| Continue button | active | `ui_cyan` | Cyan pulse and brighter border |

### Typography
- Victory title: 44–56 px, bold condensed.
- Boss defeat line: 24–28 px, medium weight.
- Stats: 18 px monospace or clean sans.
- Grade letter: 48 px, extra bold.

### Visual Rules
- Make the result feel earned, not cluttered.
- Reuse the same dark iron + brass card structure so the victory screen feels like part of one UI family.
- The stats panel should feel like a reward ledger, not a spreadsheet.
- Keep the celebration effects subtle enough to preserve the game’s hostile tone.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| Screen reveal | boss death resolves | fade overlay from 1.0 to 0.85 opacity | 0.45s | ease-in-out | Let particles linger behind the panel |
| Title intro | screen start | scale 1.00 → 1.12 → 1.00, alpha 0 → 1 | 0.28s | ease-out | Small overshoot gives impact |
| Boss defeat line | after title | line strike draws left → right | 0.8s | ease-out | A readable “defeated” gesture |
| Stats count-up | on reveal | numbers 0 → final value | 0.5s–0.8s | ease-out | Roll values cleanly, no jitter |
| Grade reveal | after stats start | scale 0.9 → 1.0, alpha 0 → 1 | 0.2s | ease-out | Make the performance letter pop |
| Continue button | idle pulse | scale 1.00 → 1.04 → 1.00 | 1.3s loop | ease-in-out | Visible but not loud |
| Confirm continue | button press | quick cyan flash then fade | 0.15s | ease-in | Transition should feel decisive |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| Stage clear overlay layer | fullscreen | Dimmed run frame with light particle haze |
| Victory title plate | 460×96 | Cyan/gold framed plate |
| Defeat line strikethrough | variable | Animated line object or texture strip |
| Stats panel frame | 480×320 | 9-slice safe card frame |
| Performance grade badge | 96×96 | Large badge, color varies by rank |
| Continue CTA button | 240×48 | 9-slice industrial button |
| Reward sparkle strip | 512×64 | Optional subtle celebratory FX |
| Numeric font resource | n/a | Count-up digits should remain stable |

### Implementation Handoff Notes
- The screen should feel triumphant but still aligned with the prison/biomechanical world.
- Keep the victory language strong and simple; avoid a generic fantasy treasure-room vibe.
- Design for future expansion into more detailed post-run stats without changing the layout language.
