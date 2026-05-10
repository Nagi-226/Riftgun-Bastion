# Riftgun Bastion - Project Instructions

## Project Identity

- Type: 2D side-scrolling action shooter.
- Working title: Riftgun Bastion.
- Chinese title: Duan Ceng Qiang Chao.
- Target feel: fast, readable, room-based action with roguelite unlock pressure.
- Engine: Godot 4.
- Language: GDScript 2.0.
- Target canvas: 1536x864.
- Current stage: Sprint 0 — feasibility and v0.0.1 project skeleton.

## Production Phase Status

Tracked against CCGS 7-phase pipeline (Solo review mode until v0.1.0).

| Phase | Status | Key Artifacts |
|-------|--------|---------------|
| Phase 1: Concept | 90% | game-concept.md, art-bible.md |
| Phase 2: Systems Design | 60% | combat-and-movement.md, vertical-slice-level.md, systems-index.md |
| Phase 3: Technical Setup | 55% | technical-architecture.md, ADR-001, ADR-002, ui-design-master-plan.md |
| Phase 4: Pre-Production | 0% | Epics, stories, UX specs, prototype |
| Phase 5: Production | 0% | Sprint iterations |
| Phase 6: Polish | 0% | Performance, balance, playtesting |
| Phase 7: Release | 0% | Launch |

Next target: v0.1.0 (Vertical Slice — 3-5 min playable).

## Engine Path

Godot 4 executable location (to be confirmed):

`C:\Users\FJL03\AppData\Local\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.6.2-stable_win64.exe`

Console executable:

`C:\Users\FJL03\AppData\Local\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.6.2-stable_win64_console.exe`

Winget command aliases:

- `C:\Users\FJL03\AppData\Local\Microsoft\WinGet\Links\godot.exe`
- `C:\Users\FJL03\AppData\Local\Microsoft\WinGet\Links\godot_console.exe`

Installed via `winget install --id GodotEngine.GodotEngine -e` on 2026-05-10. Confirmed version: Godot 4.6.2.

## Directory Structure (CCGS-Aligned)

```
Riftgun Bastion/
├── CLAUDE.md                           # This file
├── AGENTS.md                           # Role boundaries
├── README.md                           # Project overview
├── game/                               # Godot 4 project (Codex domain)
│   ├── project.godot
│   ├── scenes/    (player/enemies/weapons/rooms/ui)
│   ├── scripts/   (player/enemies/combat/rooms/data)
│   ├── assets/_generated/ (player/enemies/boss/weapons/fx/maps)
│   └── data/      (weapons/enemies/rooms)
├── design/
│   ├── gdd/        (game-concept, combat-and-movement, vertical-slice-level, systems-index)
│   ├── art-bible.md
│   ├── ui/         (ui-design-master-plan.md, screens/)
│   └── registry/   (entities.yaml)
├── docs/
│   └── architecture/ (technical-architecture, ADRs, control-manifest)
├── production/
│   ├── sprints/      (sprint-0, sprint-1, ...)
│   ├── milestones/   (milestone-v0.1.0, milestone-v1.0.0)
│   ├── qa-gates.md   (gate protocol + checklists)
│   ├── gate-records/ (per-version gate execution records)
│   ├── epics/
│   ├── playtests/
│   └── session-state/
├── tests/          (unit/integration — Codex domain)
├── tools/          (build scripts)
└── prototypes/     (isolated git worktrees)
```

## Collaboration Contract

### Codex Owns (Implementation)

- Godot 4 project creation and scene scaffolding.
- All runtime modules: PlayerController, WeaponController, ProjectileSystem, HealthComponent, PostureComponent, EnemyBrain, RoomController, PickupSystem, CameraController, GameState.
- Asset generation via Agent Sprite Forge (generate2dsprite + generate2dmap).
- Asset import and scene assembly.
- Unit tests, integration tests, manual smoke tests.
- Performance profiling and tuning.

### Gemini 3.1 Pro Owns (UI Design — Cursor)

- All UI screen visual design (HUD, menus, overlays, stats, settings).
- UI layout, color palette, typography, spacing, animation specs.
- UI asset spec sheets (icons, frames, backgrounds) with exact pixel dimensions.
- UI design system maintenance (see design/ui/ui-design-master-plan.md).
- UI consistency across all screens.

### Claude Code Owns (Planning & Production)

- CCGS production framework application.
- GDDs, systems index, entity registry, UX specs.
- ADRs, control manifest, architecture review.
- Epic/story breakdown, sprint plans, milestone definitions, risk registers.
- Design consistency review, gate checks, scope monitoring.
- Asset specification (prompt templates, QC criteria).
- Cross-agent coordination (Codex ↔ Gemini handoffs).

### Handoff Protocol

Every task from Claude Code to Codex must include:
1. Goal — what to implement.
2. Files/systems affected — new or modified paths.
3. Acceptance criteria — testable conditions.
4. Verification path — manual or automated verification.
5. Asset requirements — sprites/maps needed, if any.

Claude Code does not write gameplay code unless explicitly asked for code review or debugging assistance.

## CCGS Framework Reference

Source: `E:\Open-Source Projects by others\Claude-Code-Game-Studios`

Usage mode:
- Review mode: **solo** (no director gates) until vertical slice is playable.
- Upgrade to **lean** at v0.2.0 (phase-gate reviews only).
- Key templates used: milestone-definition, sprint-plan, ADR, systems-index.

CCGS key docs referenced via `@` in CLAUDE.md:
- `@.claude/docs/directory-structure.md`
- `@.claude/docs/workflow-catalog.yaml`
- `@.claude/docs/templates/`

## Skills Inventory

### Claude Code (this session)

Available from `E:\AISkills\`:

| Skill | Source | Use |
|-------|--------|-----|
| godot-gdscript-patterns | Antigravity_Awesome_skills | GDScript architecture review |
| 2d-games | Antigravity_Awesome_skills | 2D design reference |
| game-design | Antigravity_Awesome_skills | GDD authoring |
| game-art | Antigravity_Awesome_skills | Art bible review |
| karpathy-guidelines | andrej-karpathy-skills | Code simplicity enforcement |
| architecture-diagram-generator | architecture-diagram-generator | System diagrams |
| brainstorming | superpowers | Design discussions |

### Codex (installed, may require restart)

| Skill | Path | Use |
|-------|------|-----|
| generate2dsprite | `C:\Users\FJL03\.codex\skills\generate2dsprite` | Sprite/animation/FX generation |
| generate2dmap | `C:\Users\FJL03\.codex\skills\generate2dmap` | Map/parallax/collision generation |

## Asset Pipeline

Agent Sprite Forge (Codex skills) generates all visual assets:

- Player: idle, run, jump, dash, shoot, hurt, death (body sheets only).
- Enemies: idle, attack, hurt, death.
- Boss: full multi-phase sheets.
- FX: muzzle flashes, projectiles, impacts, break-state glow, death bursts.
- Maps: parallax layers (far/mid/near/foreground), platform strips, hazards, doors, checkpoints, pickups.

QC rules:
- Magenta (#FF00FF) raw backgrounds.
- No edge-touching body sheets.
- Body scale within 10-15% across frames.
- Wide FX strictly separated from body sheets.
- Background layers must be collision-free.

Generated assets land under: `game/assets/_generated/`

## Version Roadmap

Full plan: see plan file at `C:\Users\FJL03\.claude\plans\reactive-launching-wozniak.md`

| Version | Deliverable | CCGS Phase |
|---------|------------|------------|
| v0.0.1 | Project skeleton + systems index + ADRs | Concept / Tech Setup |
| v0.0.2 | Greybox movement | Tech Setup |
| v0.0.3 | Dash + platforms | Tech Setup |
| v0.0.4 | Shooting + projectile system | Tech Setup |
| v0.0.5 | Damage + posture + execution | Tech Setup |
| **v0.1.0** | **Vertical Slice (8 rooms, 3 enemies, 1 boss)** | **Pre-Production** |
| v0.2.0 | Weapon pair 2 + enemy 4 | Production |
| v0.3.0 | Stage 2 + Boss 2 | Production |
| v0.4.0 | Roguelite meta progression | Production |
| v0.5.0 | Stage 3 + room pool randomization | Production |
| v0.6.0 | Full weapon arsenal (8-10) | Production |
| v0.7.0 | Full enemy + boss roster | Production |
| v0.8.0 | Complete UI/UX | Production |
| v0.9.0 | Content complete + polish entry | Production |
| **v1.0.0** | **Release** | **Polish / Release** |

## Non-Negotiable Design Rules

- Do not clone Dead Cells art, characters, names, maps, or animations.
- Use Dead Cells only as pacing and responsiveness reference.
- Build the smallest vertical slice first.
- Keep combat readable: silhouettes, hitboxes, bullets, and hazards must be clear at speed.
- Separate body animations from wide FX in generated assets.
- Keep all gameplay values data-driven once code begins.

## Non-Negotiable QA Gate Rules

Enforced by Claude Code after every Codex version completion.

- **Minor gate (every Δ patch: v0.0.1→v0.0.2, etc.)**: Feasibility check — runs, ACs pass, no crash, no regression, console clean. 5-15 min.
- **Major gate (every Δ minor: v0.0.5→v0.1.0, v0.1.0→v0.2.0, etc.)**: Full audit — bugs, code redundancy, coupling, performance, design consistency, cross-agent output. 30-60 min. Fix directive issued for all blockers.
- Codex self-reports on version completion. Claude Code executes gate before next version unlocks.
- Full gate protocol and checklists: `production/qa-gates.md`.
- Gate records stored in: `production/gate-records/`.

## Immediate Production Objective

Complete v0.0.1 project skeleton, then hand off to Codex for:
1. Godot 4 project creation and folder scaffolding.
2. Greybox PlayerController implementation (v0.0.2-v0.0.3).
3. Shooting + combat systems (v0.0.4-v0.0.5).
4. Full vertical slice assembly (v0.1.0).
