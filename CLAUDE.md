# Riftgun Bastion - Project Instructions

## Project Identity

- Type: 2D side-scrolling action shooter.
- Working title: Riftgun Bastion.
- Chinese title: Duan Ceng Qiang Chao.
- Target feel: fast, readable, room-based action with roguelite unlock pressure.
- Engine: Godot 4.
- Language: GDScript 2.0.
- Target canvas: 1536x864.
- Current stage: **v0.0.08 archived — Phase A complete, 架构师 Gate #1 PASS** (2026-07-26, `production/gate-records/gate-01-phase-a.md`). Combat core done: Health / Posture / Execution / Melee / 2 weapons; v0.0.4 遗留四项清零。Next: **Gate #1 已解锁四轨并行**（β Qoder v0.0.09 敌人 / γ Kimi v0.0.13 GameState / α Codex v0.0.21 资产 / δ Codebuddy v0.0.18 HUD）。5-Agent cluster; structure/roadmap per `MASTER-PLAN.md`.

## Production Phase Status

Tracked against CCGS 7-phase pipeline (Solo review mode until v0.1.0).

| Phase | Status | Key Artifacts |
|-------|--------|---------------|
| Phase 1: Concept | 90% | game-concept.md, art-bible.md |
| Phase 2: Systems Design | 60% | combat-and-movement.md, vertical-slice-level.md, systems-index.md |
| Phase 3: Technical Setup | **100%** | ADR-001/002, technical-architecture.md, v0.0.1–0.0.08 runtime (move/dash/shoot/damage/posture/execution/2 weapons), 4 端到端测试全绿 |
| Phase 4: Pre-Production | **35%** | MASTER-PLAN.md, 5-agent guides, UI specs, greybox 战斗闭环 + Gate #1 PASS |
| Phase 5: Production | 0% | Sprint iterations |
| Phase 6: Polish | 0% | Performance, balance, playtesting |
| Phase 7: Release | 0% | Launch |

Next target: **Phase B–E 四轨并行**（Gate #1 已解锁）→ 阶段推进至 **v0.1.0 Vertical Slice**（v0.0.09→v0.0.30 路线图见 `MASTER-PLAN.md` §4）。下次架构师出场：**v0.0.12 Gate #2**。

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

### Codebuddy Owns (UI/UX Implementation — 原 Gemini 视觉域)

> Gemini 3.1 Pro 已离线。既有 UI 视觉规格（`design/ui/`）保留为事实源；Codebuddy（GLM-5.2 + `godot-ui`）按规格**实装**，不重新定义视觉语言。表现层（命中 FX / 顿帧 / 震屏 / 破防）亦归 Codebuddy。

- UI screen implementation per `design/ui/` specs (HUD, menus, overlays, stats, settings).
- Godot Control 节点搭建、数据绑定、`theme.tres` 落地。
- 命中反馈 / 顿帧 / 震屏 / 破防 FX（表现层）。
- UI consistency across all screens（依既有规格）。

> **完整 5-Agent 分工**（含 Kimi 系统集成、Qoder 敌人/工具）见 `MASTER-PLAN.md` §1。

### Claude Code Owns (Planning & Production)

- CCGS production framework application.
- GDDs, systems index, entity registry, UX specs.
- ADRs, control manifest, architecture review.
- Epic/story breakdown, sprint plans, milestone definitions, risk registers.
- Design consistency review, gate checks, scope monitoring.
- Asset specification (prompt templates, QC criteria).
- Cross-agent coordination (5-agent handoffs per `MASTER-PLAN.md` §5).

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

Granular patch plan **v0.0.05 → v0.0.30**（25 迭代 + Major Gate）见 `MASTER-PLAN.md` §4（唯一事实源）。历史全景计划：`C:\Users\FJL03\.claude\plans\reactive-launching-wozniak.md`。下表为里程碑级速览（v0.0.1–v0.0.4 已完成 ✅ Gate PASS）：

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

5-Agent 集群两层 Gate（详见 `MASTER-PLAN.md` §4「Gate 节奏」）：

- **自检 Gate（每版本，executor 自跑）**：`godot --headless --path game --quit-after 120` 零错零警告 + AC 自验，记入交接单。不需要架构师出场。
- **架构师 Gate（阶段边界，Claude Code 出场 6 次）**：v0.0.08 / 12 / 17 / 20 / 23 / 27 — 审 bug / 冗余 / 耦合 / 性能 / 设计一致性 / 跨 Agent 产出，blocker 出 Fix Directive。
- **Major Gate（1 次）**：v0.0.30 全审计 → 晋升 v0.1.0。
- Executor 自报版本完成；架构师 Gate PASS 前不跨阶段。Full protocol/checklists: `production/qa-gates.md`；records: `production/gate-records/`。

## Immediate Production Objective

Phase A 已完成（v0.0.05–08 战斗核心，Gate #1 PASS 2026-07-26）。当前目标是**开四轨并行**：

1. **β Qoder** — v0.0.09 EnemyBrain FSM → 10/11/12 三类敌人 → **v0.0.12 Gate #2**（含 dash iframe 数值复审）。
2. **γ Kimi** — v0.0.13 GameState → 16 拾取 → 17 精英房升级。**顺带回填 `entities.yaml` 全表**（Gate #1 观察项 #1）。
3. **α Codex** — v0.0.21–23 资产批次（Sprite Forge 独占）→ 26/27 Spore Warden Boss。
4. **δ Codebuddy** — v0.0.18 生产 HUD（**需等 γ 轨 v0.0.13 GameState 落地**）→ 19/20 → 28 手感 FX。

各轨 worktree 开发，按版本号在 Gate 合入主干。未清待办见 `gate-01-phase-a.md` §7。
