# UI-12 — Blueprint Unlock / Meta Progression

## 1) Layout Mockup

```text
Canvas: 1536 × 864

┌──────────────────────────────────────────────────────────────────────────────┐
│                              BLUEPRINT TREE                                  │
│                                                                              │
│   [ Locked ]──[ Available ]──[ Purchased ]──[ Locked ]                     │
│      │             │              │               │                        │
│   [ Locked ]──[ Available ]──[ Available ]──[ Purchased ]                  │
│                                                                              │
│                       Detail panel / purchase confirmation                   │
│                                                                              │
│                            Rift Cells: ✦ 120                                │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- Use a horizontal graph so progression feels like a system to be navigated, not a wall of items.
- Keep the tree and the detail panel separate so selecting a node does not obscure the structure.
- The currency readout should stay visible at all times in the upper or lower corner.
- Purchased and available nodes should be visually distinct enough to scan instantly.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| Screen backdrop | default | `#0a0a14` | Dark modal background |
| Title text | default | `#d4a843` | Amber heading |
| Tree connection lines | default | `#8b7355` | Brass-toned routing lines |
| Locked node | inactive | `#404040` | Dimmed with lock icon |
| Available node | ready | `#d4a843` | Amber glow and focus |
| Purchased node | complete | `#40c0ff` | Cyan checkmark state |
| Detail panel bg | default | `#1a1a20` | Dark iron card |
| Detail panel border | default | `#8b7355` | Brass frame |
| Purchase button | active | `#40c0ff` | Cyan CTA |
| Insufficient funds | blocked | `#ff4444` | Red warning state |
| Currency text | default | `#40c0ff` | Player-energy accent |

### Typography
- Title: 32–40 px, bold condensed.
- Node labels: 14–16 px, regular.
- Detail title: 20–24 px, bold.
- Purchase price: 16–18 px, monospace or clean sans.

### Visual Rules
- The blueprint screen should feel like a tactical tech tree, not a fantasy talent board.
- Maintain a strong node / line / panel hierarchy so the graph remains readable at a glance.
- Locked nodes should still be visible enough to foreshadow future builds without creating clutter.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| Screen reveal | open meta shop | overlay fade to 90% | 0.3s | ease-out | Quick modal entry |
| Tree reveal | on open | nodes and lines fade in staggered | 0.2s | ease-out | Gives the system a sense of depth |
| Node hover | pointer enters | node lifts slightly and glows | 0.12s | ease-out | Clear focus feedback |
| Node select | click node | detail panel slides in or updates | 0.18s | ease-out | Detail changes should be crisp |
| Purchase confirm | buy blueprint | node flashes cyan and checks in | 0.15s | ease-in | Reward state must feel immediate |
| Insufficient funds | blocked purchase | red nudge or flash | 0.1s | ease-out | Strong but brief warning |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| Blueprint overlay | fullscreen | Modal veil |
| Tree node frames | 64×64 | Variants for locked / available / purchased |
| Connection line strip | variable | Reusable graph line material |
| Detail panel frame | 480×420 | 9-slice safe |
| Purchase button frame | 220×48 | Shared CTA style |
| Lock / check icons | 24×24 | Node state markers |
| Currency icon | 24×24 | Rift cell diamond |

### Implementation Handoff Notes
- The progression tree should be easy to expand in both width and depth.
- Reuse the same brass/cyan contrast language so the meta layer still feels connected to the run UI.
- Keep node states unmistakable so players can plan routes without hover dependence.
