# UI-07 — Pause Menu

## 1) Layout Mockup

```text
Canvas: 1536 × 864

┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│                            [ PAUSED ]                                        │
│                                                                              │
│                      ┌──────────────────────────┐                            │
│                      │ Resume                    │                            │
│                      │ Restart Room              │                            │
│                      │ Settings                  │                            │
│                      │ Return to Main Menu       │                            │
│                      └──────────────────────────┘                            │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- Center the menu stack so it reads as a deliberate interruption rather than a full screen change.
- Keep the paused gameplay visible behind the veil so the player retains spatial context.
- The current focus should be obvious without needing a separate cursor-heavy UI treatment.
- Menu spacing should support quick resume first, destructive actions last.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| Pause veil | default | `#0a0a14` | Semi-transparent modal overlay over frozen gameplay |
| Pause title | default | `#d0d0d0` | Neutral, calm label |
| Menu panel bg | default | `ui_dark_iron` | Dark iron card |
| Menu panel border | default | `ui_brass` | Brass edge, matching other menu surfaces |
| Menu item text | idle | `ui_text_primary` | Clear and readable |
| Menu item text | focus | `ui_white` | Brighter selection state |
| Focus accent | active | `ui_cyan` | Cyan border/glow for the current choice |
| Destructive item | idle | `ui_text_secondary` | Lower emphasis for safe contrast |
| Destructive item | focus | `ui_amber` | Amber rather than red to avoid panic |

### Typography
- Pause title: 28–32 px, bold condensed.
- Menu items: 18–22 px, medium weight.
- Secondary hints: 14–16 px, muted.

### Visual Rules
- Keep the pause menu calmer than gameplay overlays; it is a control surface, not a dramatic event.
- Reuse the same panel and button language so the player immediately recognizes the interaction model.
- Avoid overly large framing; the menu should be usable at a glance, then dismissed quickly.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| Pause fade-in | game paused | overlay alpha 0 → 0.85 | 0.18s | ease-out | Fast, quiet interruption |
| Title reveal | pause opens | alpha 0 → 1, y +6 px → 0 px | 0.15s | ease-out | Minimal motion |
| Menu panel reveal | on open | alpha 0 → 1, scale 0.98 → 1.0 | 0.18s | ease-out | Small build-in for readability |
| Focus change | navigation | border glow shifts to current item | instant / 0.08s | ease-out | Focus must always feel immediate |
| Resume | confirm resume | overlay fades back to gameplay | 0.12s | ease-in | Return control quickly |
| Menu exit | select any other option | fade to black or target scene | 0.2s–0.3s | ease-in-out | Keep context switch clean |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| Pause veil | fullscreen | Semi-transparent modal overlay |
| Pause panel frame | 420×320 | 9-slice safe industrial card |
| Menu item highlight bar | variable | Cyan focus strip or border effect |
| Menu item icons | 24×24 each | Optional, if needed for later polish |
| Pause title treatment | text-only | Shared typography with other modal headers |

### Implementation Handoff Notes
- This menu should be low-friction and easy to exit.
- Use the same panel system as the rest of the UI, but keep the tone quieter than reward or failure screens.
- Preserve gameplay context by keeping the frozen scene visible beneath the overlay.
