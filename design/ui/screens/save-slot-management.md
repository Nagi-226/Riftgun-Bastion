# UI-10 — Save Slot Management

## 1) Layout Mockup

```text
Canvas: 1536 × 864

┌──────────────────────────────────────────────────────────────────────────────┐
│                            SAVE SLOTS                                        │
│                                                                              │
│   ┌──────────────┐  ┌──────────────┐  ┌──────────────┐                     │
│   │ Slot 1       │  │ Slot 2       │  │ Slot 3       │                     │
│   │ Stage/Room   │  │ Stage/Room   │  │ Stage/Room   │                     │
│   │ Rift Cells   │  │ Rift Cells   │  │ Rift Cells   │                     │
│   │ Playtime     │  │ Playtime     │  │ Playtime     │                     │
│   │ Last Played  │  │ Last Played  │  │ Last Played  │                     │
│   └──────────────┘  └──────────────┘  └──────────────┘                     │
│                                                                              │
│                            [ Delete ] [ Back ]                               │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- Present the three slots side-by-side so the player can compare them quickly.
- Keep each slot card visually consistent even if the content differs.
- Put the destructive action at the bottom with lower emphasis than the primary slot selection.
- Leave enough room for a confirmation dialog to appear without reflowing the page.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| Screen backdrop | default | `#0a0a14` | Dark modal background |
| Title text | default | `#d4a843` | Amber heading |
| Slot card bg | default | `#1a1a20` | Dark iron card |
| Slot card border | default | `#8b7355` | Brass frame |
| Slot card focus | active | `#40c0ff` | Cyan highlight |
| Slot card empty | inactive | `#404040` | Dimmed frame and text |
| Slot labels | default | `#d0d0d0` | Clear metadata lines |
| Empty slot text | default | `#808080` | Muted placeholder state |
| Delete button | idle | `#1a1a20` | Secondary action frame |
| Delete button | warning | `#d4a843` | Amber focus before confirmation |
| Confirm delete | danger | `#ff4444` | Final destructive state |

### Typography
- Title: 32–40 px, bold condensed.
- Slot name: 20–24 px, medium weight.
- Metadata lines: 14–16 px, regular.
- Confirmation prompt: 16–18 px, bold for clarity.

### Visual Rules
- Treat save data as important run history, not as a utility list.
- The slot cards should echo the same frame language as loadout and reward screens.
- Use caution with red; reserve it for actual deletion confirmation, not browsing.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| Screen reveal | open save slots | overlay fade to 88% | 0.25s | ease-out | Stable modal entry |
| Slot cards reveal | on open | staggered alpha 0 → 1 | 0.2s each | ease-out | Gentle sequencing |
| Slot hover | pointer enters | lift + cyan border glow | 0.15s | ease-out | Familiar selection feedback |
| Empty slot focus | hover empty | border brightens from gray to cyan | 0.12s | ease-out | Keeps empty slots readable |
| Delete confirm | choose delete | warning flash + confirm dialog scale in | 0.15s | ease-out | Clear destructive step |
| Delete commit | confirmed | slot fades out then refreshes | 0.2s | ease-in | Avoid abrupt disappearance |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| Save slot overlay | fullscreen | Modal veil |
| Slot card frame | 360×420 | 9-slice safe for three-column layout |
| Slot metadata icon set | 24×24 | Stage, cells, time, date |
| Empty slot placeholder icon | 48×48 | Optional lock / blank marker |
| Delete confirmation dialog | 420×180 | Shared warning modal style |
| Delete button frame | 200×48 | Secondary-to-danger action |

### Implementation Handoff Notes
- This screen should feel durable and readable, with metadata presented as a compact ledger.
- Preserve the shared card language so the player can move from selection screens to storage management without relearning the layout.
- Confirm destructive actions explicitly and clearly.
