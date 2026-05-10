# Riftgun Bastion — UI Design Master Plan

## Document Purpose

This document is the single-source-of-truth for all UI/UX design work on Riftgun Bastion. It is written for **Gemini 3.1 Pro (Cursor)**, the designated UI design agent. No prior project context is assumed — this document is self-contained.

## Role Boundary

| Agent | Responsibility |
|-------|---------------|
| **Gemini 3.1 Pro (Cursor)** | UI visual design, layout, color, typography, animation, HUD aesthetics, menu screens, UI asset specs |
| **Codex (with Agent Sprite Forge)** | UI asset generation (sprites/icons), Godot Control node implementation, UI script logic |
| **Claude Code** | UI design review, GDD alignment, milestone tracking, acceptance criteria sign-off |

**Rule**: Gemini designs it. Codex builds it. Claude Code reviews it.

---

## 1. Project Context

### 1.1 What Is Riftgun Bastion?

- **Genre**: 2D side-scrolling action shooter with roguelite progression.
- **Engine**: Godot 4.x, GDScript.
- **Canvas**: 1536 × 864 (planning resolution).
- **Target feel**: Fast, aggressive, readable. Momentum under pressure.
- **Reference for pacing**: Dead Cells (speed, hit feedback, room flow). No art/character cloning.

### 1.2 Core Loop (30-second window)

```
Enter Room → Read Enemies/Platforms → Move Aggressively →
Shoot/Dash/Interrupt → Break Enemy Posture → Execute → Collect Rewards →
Choose Next Room → Repeat → Defeat Boss or Die
```

### 1.3 Game States

```
Start → Main Menu → Run Start → [Playing] → Room Clear → ... → Boss → Stage Clear
                                 ↘ Death → Death Screen → Main Menu
```

### 1.4 Visual Identity (from Art Bible)

| Use | Color Family |
|-----|-------------|
| Background depth | dark blue, charcoal, muted green |
| Metal structures | oxidized iron, dirty brass, cold grey |
| Organic corruption | bruised purple, sick green, dark red |
| **Player energy / UI accent** | **cyan, electric blue, white flash** |
| Enemy warning / danger | amber, orange, toxic yellow |
| Critical danger | red-orange |
| UI chrome / HUD frame | dark iron (#1a1a20), brass edge (#8b7355), amber glow |

**Key directive**: Bright attacks/hazards against dark scenery. Strong silhouettes > texture detail. UI must not compete with gameplay readability.

---

## 2. UI Screen Inventory — Full Lifecycle

| Screen ID | Screen Name | Priority | Target Version | Complexity |
|-----------|-------------|----------|---------------|------------|
| UI-01 | In-Game HUD | **P0 — Critical** | v0.1.0 | Medium |
| UI-02 | Death Screen | **P0 — Critical** | v0.1.0 | Low |
| UI-03 | Stage Clear Screen | **P0 — Critical** | v0.1.0 | Medium |
| UI-04 | Room Transition Overlay | P1 — High | v0.1.0 | Low |
| UI-05 | Elite Upgrade Choice | P1 — High | v0.1.0 | Medium |
| UI-06 | Weapon Select (Pre-Run) | P2 — Medium | v0.2.0 | Medium |
| UI-07 | Pause Menu | P2 — Medium | v0.3.0 | Medium |
| UI-08 | Main Menu | P3 — Standard | v0.8.0 | High |
| UI-09 | Settings (Audio/Video/Keybind) | P3 — Standard | v0.8.0 | High |
| UI-10 | Save Slot Management | P3 — Standard | v0.8.0 | Medium |
| UI-11 | Post-Run Stats | P3 — Standard | v0.8.0 | Medium |
| UI-12 | Blueprint Unlock / Meta Progression | P3 — Standard | v0.8.0 | High |
| UI-13 | Loading Screen | P4 — Low | v0.5.0 | Low |
| UI-14 | Accessibility Overlay | P4 — Low | v0.9.0 | Medium |

---

## 3. P0 Screens — Detailed Specification (v0.1.0 Vertical Slice)

### 3.1 UI-01: In-Game HUD

**Purpose**: Persistent combat information. Player must read it instantly without looking away from action.

**Layout Zones** (1536 × 864 canvas):

```
┌──────────────────────────────────────────────────────────────┐
│ [HP BAR ═══════════]              [WEAPON ICON] [AMMO: 24] │  ← Top-Left / Top-Right
│ [POSTURE THIN BAR ▬▬▬]                                      │
│                                                              │
│                                                              │
│                        GAMEPLAY AREA                         │
│                                                              │
│                                                              │
│               [EXECUTION PROMPT: ⚡ EXECUTE ⚡]              │  ← Center (contextual)
│                                                              │
│                                          [WEAPON SWAP ▼]    │  ← Bottom-Right
│                           [RIFT CELLS: ✦ 42]               │  ← Bottom-Right
└──────────────────────────────────────────────────────────────┘
```

**Element Specs**:

| Element | Position | Size | Behavior |
|---------|----------|------|----------|
| HP Bar | Top-left, 16px margin | 240×20px | Smooth drain animation (0.3s). Flash red on damage. Glow cyan when above 30%. Pulse amber when below 30%. |
| Posture Bar (enemy) | Top-center, contextual | 160×8px | Appears only when damaging an enemy. Drains toward center. Full glow on break. Fades after 1s of no damage. |
| Weapon Icon | Top-right, 16px margin | 48×48px | Current weapon silhouette. Swap animation: icon slides out right, new slides in left (0.15s ease-out). |
| Ammo Counter | Top-right, next to weapon icon | Text: 18px font | Format: "CURRENT / MAX". Turns amber at < 25%. Flashes red at 0. |
| Execution Prompt | Center-screen, above player | Text: 24px bold | Appears when within execute range of broken enemy. Subtle pulse-scale animation (1.0 → 1.05, 0.5s loop). Electric blue glow. |
| Rift Cell Counter | Bottom-right, 12px margin | Icon 24px + text 16px | Persistent. +1 bounce animation on collection. |
| Weapon Swap Hint | Bottom-right, above cells | Icon 32px + key hint | Shows swap key. Fades out after 10s of no swap. |

**Color Palette**:

| Element | Primary Color | Glow/Accent |
|---------|---------------|-------------|
| HP Bar fill | #e04040 (dark red) → #ff6060 (bright red) | #ff8080 glow |
| HP Bar bg | #1a1a20 (dark iron) with #8b7355 (brass) border | — |
| Posture Bar fill | #ff8c00 (amber) → #ff4444 (red at break) | #ffaa00 glow on break |
| Ammo text | #d0d0d0 (light grey) → #ffaa00 (amber low) | — |
| Weapon icon | #c0d8f0 (cool steel) | #40c0ff (cyan) swap flash |
| Execution prompt | #40c0ff (electric blue) | #80e0ff glow + 4px spread |
| Rift Cell text | #40c0ff (cyan) | #40c0ff glow |

**Font**: Monospace or condensed sans-serif. Reference: 18px for counters, 24px for prompts, 14px for labels.

**Animation Principles**:
- HUD elements are alive but not distracting.
- Values change with smooth lerp (0.2-0.3s), never hard jumps.
- Damage → brief red flash on HP bar border (0.1s).
- Break state → amber bar pulses at 2Hz until recovery or execution.
- All transitions use `ease-out` or `ease-in-out`. Never linear.

**Godot Implementation Notes for Codex**:
- Use `CanvasLayer` node (layer 100+) to ensure HUD renders above game.
- Use `Control` nodes with anchors (not hardcoded positions) for resolution independence.
- HP bar: `TextureProgressBar` or custom `Control` with `draw_rect()`.
- Weapon icon: `TextureRect`.
- Execution prompt: `Label` with ` modulate` for alpha pulsing.
- Posture bar: show/hide via `visible` + `Tween` for fade.

---

### 3.2 UI-02: Death Screen

**Purpose**: Clear death feedback, show what was earned, prompt restart. Must feel fair, not frustrating.

**Layout**:

```
┌──────────────────────────────────────────────────────────────┐
│                                                              │
│                   ╔════════════════════╗                      │
│                   ║    GUNNER DOWN     ║                      │  ← Title, dark red glow
│                   ╚════════════════════╝                      │
│                                                              │
│                   ☠ DEATH ILLUSTRATION ☠                     │  ← Center, semi-transparent
│                        (hero silhouette)                     │
│                                                              │
│              Rooms Cleared: 5 / 8                            │
│              Enemies Defeated: 12                            │
│              Rift Cells Earned: ✦ 38                        │  ← Stats, fade in staggered
│                                                              │
│                                                              │
│            ┌──────────────────────────┐                      │
│            │      TRY AGAIN           │                      │  ← Primary CTA, pulsing amber
│            └──────────────────────────┘                      │
│                                                              │
│            [ Return to Main Menu ]                           │  ← Secondary, subtle
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

**Visual Treatment**:
- Background: full-screen dark overlay (#0a0a14, alpha 0.9 over frozen gameplay frame).
- Title "GUNNER DOWN": dark red (#c03030), slight downward offset (gravity metaphor).
- Death illustration: hero silhouette in dark red/orange, semi-transparent. No gore — silhouette is enough.
- Stats: 18px font, staggered fade-in (each line +200ms delay).
- "TRY AGAIN" button: amber border glow, pulse animation (1.05 scale, 1.5s loop).
- "Return to Main Menu": text-only, lower opacity, no glow.

**Transition In**: Screen fades from black over 0.5s after death animation plays.

**Transition Out**: On "Try Again", flash to black (0.3s) → load R01. On "Main Menu", crossfade to menu (0.5s).

---

### 3.3 UI-03: Stage Clear Screen

**Purpose**: Celebratory victory moment. Shows run summary. First-time completion triggers special treatment.

**Layout**:

```
┌──────────────────────────────────────────────────────────────┐
│                                                              │
│                                                              │
│              ╔══════════════════════════╗                    │
│              ║   BASTION BREACHED!     ║                    │  ← Cyan/gold glow
│              ╚══════════════════════════╝                    │
│                                                              │
│              ════════════════════════════                    │
│              SPORE WARDEN — DEFEATED                         │  ← Boss name, struck-through
│              ════════════════════════════                    │
│                                                              │
│         ┌─────────────────────────────────────┐             │
│         │  Time:       3:42                   │             │
│         │  Rooms:      8 / 8                  │             │
│         │  Kills:      24                     │             │
│         │  Damage Taken: 142                  │             │
│         │  Rift Cells:  ✦ 120                │             │
│         │  Grade:      A                      │             │  ← Performance grade
│         └─────────────────────────────────────┘             │
│                                                              │
│              ┌──────────────────────────┐                    │
│              │      CONTINUE            │                    │  ← v0.1.0: returns to main
│              └──────────────────────────┘                    │     v0.4.0+: goes to meta shop
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

**Visual Treatment**:
- Background: dark with subtle cyan/gold particle effect (rift energy celebration).
- Title: electric blue (#40c0ff) with gold (#d4a843) accent. Scale-in animation with overshoot (1.0 → 1.15 → 1.0).
- Boss name: struck-through animation (line draws left-to-right over 0.8s).
- Stats panel: dark iron frame, brass border. Stats roll up (numbers count from 0 to final value over 0.5s).
- Performance grade (S/A/B/C/D): large (48px), based on time + damage taken. S = < 3min + < 50 damage. Color-coded: S=gold, A=cyan, B=green, C=amber, D=red.
- "CONTINUE" button: cyan glow pulse.

---

### 3.4 UI-04: Room Transition Overlay

**Purpose**: Brief loading/masking during room transitions. Minimalist.

**Specs**:
- Full-screen black fade out (0.2s) → load next room → black fade in (0.2s).
- Optional: room name text centered during black ("Outer Cell Block — Room 03").
- Room name font: 16px, muted amber (#8b7355), fades in after 0.1s, fades out before reveal.
- Total transition time: < 0.5s.

---

### 3.5 UI-05: Elite Upgrade Choice

**Purpose**: After clearing elite room (R06), present 3 temporary upgrade options.

**Layout**:

```
┌──────────────────────────────────────────────────────────────┐
│                                                              │
│                   CHOOSE YOUR UPGRADE                        │  ← Top-third
│                                                              │
│   ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│   │  ⚡ ICON     │  │  🛡 ICON     │  │  ✦ ICON     │      │
│   │              │  │              │  │              │      │
│   │ +20% DMG    │  │ 15% DR       │  │ +3 AMMO/S    │      │
│   │              │  │              │  │              │      │
│   │ [ SELECT ]  │  │ [ SELECT ]   │  │ [ SELECT ]   │      │
│   └──────────────┘  └──────────────┘  └──────────────┘      │
│                                                              │
│              Time remaining: 15s                             │  ← Bottom, countdown
└──────────────────────────────────────────────────────────────┘
```

**Specs**:
- Three cards, equal size, horizontally centered.
- Card: dark iron bg (#1a1a20), brass border (#8b7355), 280×360px.
- Hover/focus: card lifts (translateY -8px), border glows cyan, subtle scale (1.03).
- Selected: brief white flash (0.1s) → all cards fade → game resumes.
- Timeout: countdown bar along bottom of screen. If timer expires, random upgrade auto-selected.
- Time limit: 15 seconds.
- Player is invulnerable during choice.

---

## 4. P1-P2 Screens — Specification Summary (v0.2.0–v0.3.0)

### 4.1 UI-06: Weapon Select (Pre-Run)

**When**: Before entering the fortress (after meta shop in v0.4.0+).

**Layout**: Two weapon slots, each showing available weapons as a horizontal scrollable row. Selected weapons highlighted with cyan border.

**Specs**:
- Canvas split: left 50% = weapon slot 1, right 50% = weapon slot 2.
- Weapon card: 120×80px, shows icon + name + short stat line (damage, range, fire rate).
- Locked weapons: darkened + lock icon overlay.
- Confirmation: "DEPLOY" button at bottom-center.

### 4.2 UI-07: Pause Menu

**When**: ESC / Start button during gameplay.

**Layout**: Centered overlay with dark semi-transparent bg. Options: Resume, Restart Room, Settings, Return to Main Menu.

---

## 5. P3-P4 Screens — Specification Outline (v0.5.0–v0.9.0)

### 5.1 UI-08: Main Menu

**Mood**: Dark fortress interior. Parallax background (Outer Cell Block art). Title logo centered-upper. Menu items vertical, amber/cyan glow on hover.

**Required elements**:
- Game title logo (RIFTGUN BASTION, custom typography or styled treatment)
- New Game → weapon select → run start
- Continue (if save exists)
- Settings
- Credits
- Quit

### 5.2 UI-09: Settings

**Tabs**: Audio (master/music/SFX sliders), Video (resolution, fullscreen, vsync, brightness), Controls (key rebinding per action), Accessibility (high-contrast mode, damage flash reduction, screen shake scale).

### 5.3 UI-10: Save Slot Management

3 save slots. Each shows: run progress (stage/room), total Rift Cells, playtime, last played date. Delete confirmation dialog.

### 5.4 UI-11: Post-Run Stats

Extended version of Stage Clear stats: damage breakdown by weapon, enemies killed by type, time per room, upgrades collected. Scrollable if content exceeds viewport.

### 5.5 UI-12: Blueprint Unlock / Meta Progression

**Purpose**: Between-run permanent upgrade shop.

**Layout**: Horizontal tree/graph showing weapon blueprints and passive modules. Nodes: locked (dark, lock icon), available (amber glow), purchased (cyan, checkmark). Rift Cell balance shown top-right. Click node → detail panel → purchase confirmation.

### 5.6 UI-13: Loading Screen

Minimal: game logo centered, animated rift energy line at bottom (loading indicator). Tip text rotates every 3s.

### 5.7 UI-14: Accessibility Overlay

High-contrast mode toggle (increases HP/enemy silhouette contrast), screen shake reduction slider, damage flash intensity slider, colorblind mode options (deuteranopia/protanopia/tritanopia presets).

---

## 6. UI Design System

### 6.1 Typography

| Usage | Font Style | Size | Weight |
|-------|-----------|------|--------|
| Title / Logo | Custom or Impact-style condensed | 48-64px | Bold |
| Section headers | Monospace / condensed sans | 24-32px | Bold |
| HUD counters | Monospace (for fixed-width numerals) | 16-20px | Regular |
| Body text | Clean sans-serif | 14-16px | Regular |
| Button labels | Condensed sans | 18-22px | Medium |
| Small labels | Sans-serif | 12-14px | Regular |

**Font recommendation**: Use a monospace font for HUD numeric values (consistent digit width = no layout shift on value change). Use a condensed industrial sans-serif for titles and buttons (matches biomechanical theme).

### 6.2 Color System

```
UI Dark Iron:         #1a1a20  — panels, frames, HUD chrome
UI Brass:             #8b7355  — borders, dividers, accents
UI Amber:             #d4a843  — hover, active, warning
UI Cyan (rift):       #40c0ff  — player energy, selection, primary CTA
UI Dark Red:          #c03030  — death, danger, critical
UI Text Primary:      #d0d0d0  — body text
UI Text Secondary:    #808080  — labels, hints
UI Text Disabled:     #404040  — locked/inactive
UI Success:           #40c060  — upgrades, positive feedback
UI Background Overlay:#0a0a14  — modal backgrounds (alpha 0.85-0.95)
```

### 6.3 Spacing & Layout

- **Grid**: 8px base unit. All margins and padding in multiples of 8.
- **HUD margins**: 16px from screen edges.
- **Card padding**: 16px internal, 24px between cards.
- **Button minimum size**: 200×48px (for clickable targets).
- **Safe area**: 32px inset from all edges for non-HUD elements (overscan safety).

### 6.4 Animation Guidelines

| Type | Duration | Easing | Notes |
|------|----------|--------|-------|
| HUD value change | 0.2-0.3s | ease-out | Smooth lerp, never jump |
| Screen transition | 0.3-0.5s | ease-in-out | Crossfade or fade-to-black |
| Element appear | 0.2-0.3s | ease-out + slight scale | Scale from 0.95 → 1.0 with fade |
| Element disappear | 0.15-0.2s | ease-in | Fade out + slight scale down |
| Card hover | 0.15s | ease-out | Lift + border glow |
| Button hover | 0.1s | ease-out | Background lighten 10% |
| Damage flash | 0.1s | — | Instant red, hold 0.05s, fade 0.05s |
| Value count-up | 0.5-0.8s | ease-out | Numbers roll from 0 to final |

**Golden rule**: UI animation should enhance feedback, never delay player action. No animation longer than 0.5s for interactive elements.

### 6.5 Icon Style

- 2D, clean silhouette, single color + glow.
- Matches the "biomechanical" aesthetic: angular, industrial, slightly worn.
- Standard sizes: 16×16 (inline), 24×24 (small), 32×32 (HUD), 48×48 (weapons), 64×64 (cards).
- Icons needed for v0.1.0: HP heart/cross, Posture shield/break, Ammo bullet, Rift Cell diamond, Execute skull/lightning, Weapon swap arrows.

---

## 7. Technical Constraints (Godot 4 UI)

### 7.1 Godot UI Architecture

- All UI uses Godot's `Control` node system.
- `CanvasLayer` nodes ensure UI renders above gameplay (layers: 100 = HUD, 200 = overlays, 300 = modals, 400 = system).
- Use anchors and containers (`MarginContainer`, `HBoxContainer`, `VBoxContainer`, `CenterContainer`) for resolution independence.
- UI scenes are separate `.tscn` files, not embedded in room scenes.

### 7.2 Resolution Strategy

- Design at 1536×864 (16:9).
- Use `Control.scale` and anchors for different resolutions.
- Minimum supported: 1280×720. Maximum: 3840×2160.
- UI elements anchor to screen edges or center; never hardcode pixel positions.
- Font sizes should scale with `Theme` resource, not hardcoded.

### 7.3 Asset Format

- UI sprites/icons: PNG, transparent background, power-of-2 dimensions (16, 32, 64, 128, 256).
- Background textures: PNG, can be larger (full canvas or tiled).
- Fonts: `.ttf` or `.otf`, imported as `DynamicFont` resource.
- Theme: Single `Theme` resource (`res://assets/ui/theme.tres`) defining all font sizes, colors, and styleboxes.

### 7.4 Performance

- UI must not exceed 2ms render time on minimum spec.
- Avoid `update()` in `_process()` for UI elements — use `Tween` for animations, signals for value changes.
- Limit simultaneous animated UI elements to 10.

---

## 8. UI Asset Deliverables — By Version

### 8.1 v0.1.0 (Vertical Slice) — Minimum UI Assets

| Asset | Description | Format | Size |
|-------|-------------|--------|------|
| HP bar fill texture | Gradient red bar, 4px corner radius | PNG | 240×20 |
| HP bar background | Dark iron frame, 2px brass border | 9-slice PNG | 240×20 |
| Posture bar fill | Gradient amber → red | PNG | 160×8 |
| Weapon icons (×2) | Pulse Pistol silhouette + Scatter Breach silhouette | PNG | 48×48 |
| Ammo icon | Bullet silhouette, cyan/white | PNG | 24×24 |
| Rift Cell icon | Diamond/crystal shape, cyan glow | PNG | 24×24 |
| Execution prompt icon | Lightning bolt, electric blue | PNG | 32×32 |
| Weapon swap icon | Two arrows circular, muted steel | PNG | 32×32 |
| Death screen skull | Stylized skull/cross, dark red | PNG | 128×128 |
| Stage clear emblem | Bastion gate symbol, cyan/gold | PNG | 128×128 |
| Upgrade card frame | 9-slice dark iron + brass border | 9-slice PNG | 280×360 |
| Room transition overlay | Full-screen black, 50% alpha | PNG | 4×4 (tiled) |
| Button normal state | Dark iron fill, brass border | 9-slice PNG | 200×48 |
| Button hover state | Lighter fill, cyan border glow | 9-slice PNG | 200×48 |

### 8.2 v0.2.0–v0.8.0 — Extended UI Assets

| Asset | Target Version |
|-------|---------------|
| Additional weapon icons (×6-8) | v0.6.0 |
| Upgrade icons (×12, generic buff types) | v0.4.0 |
| Main menu background (parallax composite) | v0.8.0 |
| Game title logo (RIFTGUN BASTION) | v0.8.0 |
| Settings icons (audio/video/controls/accessibility) | v0.8.0 |
| Save slot card frame | v0.8.0 |
| Blueprint node icons (locked/available/purchased) | v0.8.0 |
| Meta progression tree connection lines | v0.8.0 |
| Loading screen rift energy animation strip | v0.5.0 |
| Accessibility toggle icons | v0.9.0 |

---

## 9. Design References

### 9.1 Feel References (not to clone — for tone/density only)

| Game | Reference For |
|------|--------------|
| Dead Cells | HUD density, hit feedback speed, room clear feedback |
| Hades | Death screen tone (positive/fair), meta progression UI clarity |
| Hollow Knight | Elegant minimal HUD, atmosphere |
| Katana Zero | Fast screen transitions, stylish overlays |
| Hyper Light Drifter | Pixel UI readability, color-coded HP/ammo |

### 9.2 Anti-References (what to avoid)

- Cluttered fantasy RPG HUDs (too many bars/numbers).
- Mobile-game button grids.
- Over-designed Victorian/Art Nouveau frames (doesn't fit biomechanical).
- Dead Cells direct color palette or font choices.

---

## 10. Acceptance Criteria — By Screen

### UI-01 HUD
- [ ] HP bar visible and readable from 2m away (TV distance test).
- [ ] Posture bar appears, fills, and breaks within 3s of sustained fire.
- [ ] Ammo count updates instantly on fire (no perceptible lag).
- [ ] Execution prompt appears within 0.3s of enemy entering break state.
- [ ] All HUD elements remain readable against light and dark room backgrounds.
- [ ] Weapon swap animation completes in < 0.2s.

### UI-02 Death Screen
- [ ] Death screen appears within 1s of player death animation completing.
- [ ] Stats count up with staggered animation.
- [ ] "Try Again" button restarts run within 2s of click.
- [ ] Player cannot accidentally skip death screen (requires deliberate input).

### UI-03 Stage Clear
- [ ] Clear screen appears within 2s of boss death.
- [ ] Performance grade calculated correctly based on time + damage.
- [ ] Stats count-up animation completes within 2s.
- [ ] "Continue" button works.

### UI-05 Elite Upgrade
- [ ] 3 distinct upgrade cards appear simultaneously.
- [ ] Selection triggers within 0.2s.
- [ ] Timeout auto-selects and game resumes correctly.

---

## 11. Workflow: Gemini → Codex Handoff

For each UI screen, Gemini produces:

1. **Visual mockup** — PNG or ascii layout showing exact element positions.
2. **Color spec** — Hex codes for every element state (normal, hover, active, disabled).
3. **Animation storyboard** — Keyframes, durations, easings.
4. **Asset spec sheet** — List of individual PNGs needed with exact pixel dimensions.
5. **Godot Control node hierarchy** — Recommended node tree structure.

Codex then:
1. Generates UI sprites via Agent Sprite Forge (or Gemini provides them directly).
2. Builds Godot `.tscn` UI scenes with Control nodes.
3. Wires UI scripts (signals, value bindings, Tweens).
4. Smoke-tests against acceptance criteria.

Claude Code reviews final implementation against this document and the GDDs.

---

## 12. Immediate Priority for Gemini

**Start with these 4 screens (v0.1.0 critical path)**:

1. **UI-01: In-Game HUD** — Highest complexity, most states. Define layout, colors, animations first. The HUD sets the visual language for everything else.
2. **UI-02: Death Screen** — Lower complexity. Good warm-up after HUD.
3. **UI-03: Stage Clear Screen** — Medium complexity. Continue the established language.
4. **UI-05: Elite Upgrade Choice** — Card-based UI pattern. Sets the standard for all future selection screens.

**Deliverable format**: For each screen, produce:
- One layout diagram (ASCII or image mockup).
- One color/style spec table.
- One animation spec table.
- One asset list.

Write these directly into `design/ui/screens/` as individual `.md` files (e.g., `design/ui/screens/hud.md`, `design/ui/screens/death-screen.md`).
