# UI-08 — Main Menu

## 1) Layout Mockup

```text
Canvas: 1536 × 864

┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│                         RIFTGUN BASTION                                      │
│                                                                              │
│                 [ New Game ]                                                 │
│                 [ Continue ]                                                 │
│                 [ Settings ]                                                 │
│                 [ Credits ]                                                  │
│                 [ Quit ]                                                     │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

### Placement Notes
- Keep the title upper-center and large enough to carry the identity of the game on its own.
- Stack menu items vertically with enough spacing for controller navigation.
- Leave strong negative space around the menu so the background art can breathe.
- The selected item should be obvious with minimal motion.

## 2) Color / Style Spec

| Element | State | Hex | Treatment |
|---|---|---:|---|
| Background | default | `#0a0a14` | Fortress interior, dark and atmospheric |
| Title text | default | `#d4a843` | Brass-amber logo treatment |
| Title accent | default | `#40c0ff` | Cyan energy edge or inner glow |
| Menu panel bg | default | `#1a1a20` | Dark iron surface |
| Menu panel border | default | `#8b7355` | Brass frame |
| Menu item text | idle | `#d0d0d0` | Neutral readable copy |
| Menu item text | focus | `#f4f0e8` | Brightened active choice |
| Menu item focus glow | active | `#40c0ff` | Cyan accent |
| Disabled item | inactive | `#404040` | Dimmed when no save exists |

### Typography
- Title: 56–72 px, bold condensed or logo-styled treatment.
- Menu items: 20–24 px, medium weight.
- Supporting hints: 14–16 px, muted.

### Visual Rules
- The main menu must feel like an extension of the game world, not a separate app shell.
- Use the same panel hierarchy as in-game overlays so there is no visual language reset.
- Keep the title dominant; the background should support it, not compete with it.

## 3) Animation Keyframes

| Element | Trigger | Keyframes | Duration | Easing | Notes |
|---|---|---|---:|---|---|
| Background reveal | menu loads | slow fade in from black | 0.5s | ease-in-out | Allow atmosphere to settle |
| Title intro | menu loads | alpha 0 → 1, y +10 px → 0 px | 0.3s | ease-out | Should feel weighty and iconic |
| Menu list intro | after title | alpha 0 → 1, stagger 40 ms per item | 0.2s total | ease-out | Gentle polish without delay |
| Focus change | navigation | glow shifts to active item | instant / 0.08s | ease-out | Always responsive |
| Confirm action | select item | button flash and scene transition | 0.15s–0.3s | ease-in | Keep interactions crisp |

## 4) Asset List

| Asset | Pixel Size | Notes |
|---|---:|---|
| Main menu background composite | fullscreen | Fortress interior / parallax ready |
| Title logo treatment | variable | Custom stylized “RIFTGUN BASTION” |
| Menu panel frame | 420×360 | 9-slice safe menu shell |
| Menu item highlight | variable | Cyan focus state |
| Button frame style set | 240×48 | Shared with other menus |
| Fallback icon set | 24×24 | Optional for items like settings/quit |

### Implementation Handoff Notes
- The main menu sets the visual identity for the entire title, so keep it restrained and confident.
- Use the same button language established by the in-game overlays and pause screen.
- Make navigation feel immediate on both mouse and controller input.
