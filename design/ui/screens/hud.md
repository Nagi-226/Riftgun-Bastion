# UI-01 — In-Game HUD

## 1) Layout Mockup

```text
Canvas: 1536 × 864
Safe area: 32 px

┌──────────────────────────────────────────────────────────────────────────────┐
│ [HP BAR 240×20] [POSTURE 160×8]                                             │
│                                                                              │
│                                                      [WEAPON ICON 48×48]    │
│                                                      [AMMO 18px]            │
│                                                                              │
│                              GAMEPLAY AREA                                  │
│                                                                              │
│                     [EXECUTE PROMPT 24px — contextual]                      │
│                                                                              │
│                                                              [SWAP 32×32]   │
│                                                              [RIFT CELLS]    │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- HP bar is locked to the top-left with 16 px inner margin from the safe area.
- Posture bar sits just below the HP bar and only appears while the player is actively damaging an enemy.
- Weapon icon and ammo sit top-right, aligned to the same baseline for fast weapon-state reading.
- Execute prompt floats near screen center, but slightly above the player silhouette, so it never sits directly on top of a muzzle flash.
- Weapon swap hint and Rift Cells stack at bottom-right to keep the top edge clean.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| HUD frame | default | `ui_dark_iron` | Dark iron panel, matte finish |
| HUD border | default | `ui_brass` | Thin brass edge, 2 px visual weight |
| Primary text | default | `ui_text_primary` | Fixed-width numerals, clean sans-serif fallback |
| Secondary text | default | `ui_text_secondary` | Hints and labels only |
| HP fill | healthy | `ui_cyan` | Cyan-tinted health glow for strong readability |
| HP fill | damaged | `ui_dark_red` | Shift toward red on hit, quick flash on impact |
| HP fill | critical | `ui_dark_red` | Strong red with outer pulse |
| Posture fill | building | `ui_amber` | Amber-to-orange gradient |
| Posture fill | broken | `ui_dark_red` | Red-orange break state, more urgent than HP |
| Weapon icon | default | `ui_text_primary` | Cool steel silhouette |
| Weapon icon | swap flash | `ui_cyan` | Short cyan burst on swap |
| Execute prompt | active | `ui_cyan` | Electric blue with soft glow |
| Execute prompt glow | active | `ui_cyan_glow` | 4 px bloom effect |
| Rift Cell count | default | `ui_cyan` | Matching player-energy language |
| Ammo low | warning | `ui_amber` | Amber to preserve attention without panic |
| Ammo empty | critical | `ui_dark_red` | Red flash plus brief shake |

### Typography
- HUD counters: monospace, 18 px, regular weight.
- Execute prompt: condensed sans or bold monospace, 24 px.
- Labels: 12–14 px, secondary text color.

### Visual Rules
- Match the shared UI language: dark iron panel, brass edge, cyan primary accent, amber warning state.
- Use glow sparingly and only on player-facing positive feedback.
- Avoid thick frames; 2 px borders are enough for a high-speed game.
- HUD chrome should feel like a thin instrument panel, not a decorative frame.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| HP bar value change | damage or heal | 100% → new value, border flash red | 0.25s | ease-out | Smooth lerp, no hard jumps |
| HP low pulse | below 30% | scale 1.00 → 1.02 → 1.00 | 0.8s loop | ease-in-out | Subtle only; avoid distress spam |
| HP hit flash | hit taken | border alpha 0 → 1 → 0 | 0.1s | linear | Instant feedback for damage reception |
| Posture appear | first damage on target | alpha 0 → 1, scale 0.96 → 1.00 | 0.12s | ease-out | Track damage focus fast |
| Posture drain | sustained fire | smooth value lerp toward break | 0.2s | ease-out | Keep the bar “alive” and readable |
| Posture break pulse | break state | fill pulse 100% → 115% → 100% | 0.5s loop | ease-in-out | Holds attention until execute or target recovery |
| Execute prompt appear | enemy broken and in range | alpha 0 → 1, scale 0.95 → 1.05 → 1.00 | 0.18s | ease-out | Use a small overshoot for urgency |
| Execute prompt pulse | execute remains valid | scale 1.00 → 1.04 → 1.00 | 0.5s loop | ease-in-out | Short loop only; no aggressive strobing |
| Weapon swap | player swaps weapon | icon slides out 12 px, new icon slides in 12 px | 0.15s | ease-out | Keep the swap feeling immediate |
| Ammo decrement | shot fired | numeric roll-down 1 step | 0.08s | ease-out | No visible delay on firing |
| Rift Cell pickup | cell collected | icon pops 1.00 → 1.18 → 1.00 | 0.2s | ease-out | Tiny celebratory bounce |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| HUD top-left panel background | 240×20 | Dark iron bar with brass trim, 9-slice safe |
| HP fill bar | 240×20 | Gradient fill, rounded corners feel acceptable |
| Posture bar background | 160×8 | Minimal frame, very thin silhouette |
| Posture bar fill | 160×8 | Amber-to-red gradient |
| Weapon icon frame | 48×48 | Optional subtle inner shadow |
| Current weapon silhouette set | 48×48 each | Start with 2 v0.1.0 weapons |
| Ammo icon | 24×24 | Bullet silhouette in cyan/white |
| Execute icon | 32×32 | Lightning / strike symbol |
| Execute prompt label treatment | text-only | No extra panel needed |
| Weapon swap icon | 32×32 | Two-arrow swap mark, steel tone |
| Rift Cell icon | 24×24 | Cyan diamond/crystal silhouette |
| Bottom-right counter micro-panel | 160×28 | Helps align swap hint and cells |
| Numeric font atlas or font resource | n/a | Monospace digits preferred |

### Implementation Handoff Notes
- Keep HUD elements in a single `CanvasLayer` so they stay visually consistent.
- Use anchored containers, not absolute positioning, for resolution resilience.
- Maintain a thin, industrial feel; the HUD should support the combat, not decorate it.
