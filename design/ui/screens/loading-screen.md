# UI-13 — Loading Screen

## 1) Layout Mockup

```text
Canvas: 1536 × 864

┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│                          RIFTGUN BASTION                                     │
│                                                                              │
│                          loading animation line                              │
│                                                                              │
│                               Tip text                                       │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- Keep the composition minimal so loading feels short and non-intrusive.
- The logo should be the anchor, with the loading line acting as the only active motion element.
- Tip text should sit low enough that it never competes with the logo.
- Leave large amounts of negative space so the screen feels calm rather than dead.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| Background | default | `#0a0a14` | Solid dark backdrop |
| Logo text | default | `#d4a843` | Amber title treatment |
| Logo accent | default | `#40c0ff` | Cyan edge or subtle energy line |
| Loading line | active | `#40c0ff` | Rift-energy streak at bottom or center |
| Loading line glow | active | `#80e0ff` | Soft bloom for motion |
| Tip text | default | `#808080` | Muted support copy |

### Typography
- Logo: 48–64 px, bold condensed.
- Tip text: 14–16 px, regular.
- Status text, if used: 16–18 px, monospace.

### Visual Rules
- The loading screen should be honest and quiet; it exists to bridge scenes, not to entertain.
- Keep the logo treatment consistent with the main menu so the game identity stays stable.
- Motion should be limited to the loading indicator and maybe a subtle background shimmer.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| Screen reveal | begin loading | fade from black | 0.2s | ease-out | Clean entry |
| Loading line sweep | active load state | streak moves left → right and resets | loop | ease-in-out | Main visual motion |
| Tip text cycle | every 3s | tip fades out/in with new copy | 0.25s | ease-in-out | Optional rotating hints |
| Logo pulse | idle | very subtle alpha or glow pulse | 2s loop | ease-in-out | Keep restrained |
| Screen exit | loading complete | fade to gameplay or menu | 0.2s–0.3s | ease-in | Fast handoff |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| Loading backdrop | fullscreen | Solid dark or subtle texture |
| Game logo treatment | variable | Shared with main menu identity |
| Loading indicator strip | 512×32 | Animated rift-energy line |
| Tip text styles | text-only | Theme-driven string layout |

### Implementation Handoff Notes
- Keep this screen lightweight and reusable for both initial loads and room-level loads where appropriate.
- The loading motion should be simple enough to remain readable at a glance.
- Preserve the same logo styling as the main menu for brand continuity.
