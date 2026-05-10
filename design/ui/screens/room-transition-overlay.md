# UI-04 — Room Transition Overlay

## 1) Layout Mockup

```text
Canvas: 1536 × 864

┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│                          ┌────────────────────────┐                          │
│                          │ Outer Cell Block       │                          │
│                          │ Room 03                │                          │
│                          └────────────────────────┘                          │
│                                                                              │
│                                                                              │
│                            [BLACK FADE OVERLAY]                              │
│                                                                              │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- The overlay should feel invisible most of the time and only exist to protect load timing.
- Room name sits centered with enough negative space to avoid competing with the fade.
- Keep the text small and muted so the transition remains fast and utilitarian.
- If the room name is omitted, the overlay should still function as a pure fade.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| Screen overlay | fade out/in | `ui_overlay` | Full-screen black fade, 0.2s each direction |
| Room name panel | default | `ui_dark_iron` | Very subtle dark iron plate, optional only if text needs contrast |
| Room name text | default | `ui_brass` | Muted amber, low emphasis |
| Divider / accent | default | `ui_text_disabled` | Optional thin line or micro ornament |

### Typography
- Room name: 16 px, regular or medium weight.
- Subtitle or room number: 14 px, secondary text if needed.

### Visual Rules
- Keep the transition minimalist and functional.
- Reuse the same black-dominant modal language used by other overlays, but strip away decoration.
- This screen should never feel like a “screen” the player has to read for long.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| Fade out | room complete | gameplay → black | 0.2s | ease-in | Immediate masking for the load |
| Room name in | mid-fade | alpha 0 → 1 | 0.1s | ease-out | Optional; only show if room text exists |
| Room name out | before reveal | alpha 1 → 0 | 0.1s | ease-in | Clear the center before the next room appears |
| Fade in | new room ready | black → gameplay | 0.2s | ease-in-out | Keep total transition under 0.5s |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| Full-screen fade layer | fullscreen | 1x1 or 4x4 black tile is enough |
| Optional room name plate | 360×56 | Minimal dark plate, only if readability demands it |
| Room name text style | n/a | Small muted amber label treatment |

### Implementation Handoff Notes
- Prefer a single `CanvasLayer` overlay with a tweened `modulate.a` for fade control.
- Keep the logic generic so it can also support future boss transition or stage intro variants.
