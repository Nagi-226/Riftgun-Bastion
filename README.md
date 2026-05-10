<p align="center">
  <img src="game/icon.svg" alt="Riftgun Bastion" width="128" height="128">
</p>

<h1 align="center">Riftgun Bastion</h1>
<h3 align="center">断层枪巢 · Duàn Céng Qiāng Cháo</h3>

<p align="center">
  <em>Control an exiled gunner inside a living fortress. Chain fast movement, weapon swaps, break-state executions, and high-impact shooting to clear hostile rooms and defeat biome gatekeepers.</em>
</p>

<p align="center">
  <em>操控一名被放逐的枪手，在每次死亡后都会自我重构的活体堡垒中战斗。连锁快速移动、武器切换、破防处决和高冲击力射击来清空房间，击败生物机械守门人。</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/engine-Godot%204.6.2-478cbf?style=flat&logo=godot-engine&logoColor=white" alt="Godot 4.6.2">
  <img src="https://img.shields.io/badge/language-GDScript%202.0-478cbf?style=flat&logo=godot-engine&logoColor=white" alt="GDScript 2.0">
  <img src="https://img.shields.io/badge/status-pre--alpha-red?style=flat" alt="Pre-Alpha">
  <img src="https://img.shields.io/badge/version-v0.0.4-informational?style=flat" alt="v0.0.4">
  <img src="https://img.shields.io/badge/license-MIT-green?style=flat" alt="MIT License">
</p>

---

## About

**Riftgun Bastion** is a 2D side-scrolling action shooter with roguelite progression. Built with Godot 4, it draws pacing inspiration from Dead Cells while carving its own identity: biomechanical prison aesthetics, break-state combat, and a three-agent AI-assisted development pipeline.

> **Current Stage**: Pre-Alpha (v0.0.4). Core movement, dash, drop-through platforms, and Pulse Pistol shooting are greyboxed. No playable build yet.

### Design Pillars

| Pillar | Description |
|--------|-------------|
| **Fast but readable** | Aggressive movement and shooting without visual noise |
| **Every hit matters** | Strong feedback on bullets, interrupts, executions, and enemy attacks |
| **Rooms are decisions** | Each room asks for positioning, target priority, and risk assessment |
| **Weapons change rhythm** | Each weapon alters range, timing, recoil, and resource pressure |
| **Death teaches** | Failure reveals better routes, weapon choices, and enemy counters |

---

## Roadmap

| Version | Deliverable | Status |
|---------|-------------|--------|
| v0.0.1 | Project skeleton + systems index + ADRs | ✅ Done |
| v0.0.2 | Greybox movement (run, jump, double-jump, coyote time, jump buffer) | ✅ Done |
| v0.0.3 | Dash + drop-through platforms | ✅ Done |
| v0.0.4 | Weapon controller + projectile system + Pulse Pistol | ✅ Done |
| v0.0.5 | Damage + posture + execution + Scatter Breach | 🔧 In Progress |
| **v0.1.0** | **Vertical Slice** — 8 rooms, 3 enemies, 1 boss, 2 weapons, full art | 📋 Planned |
| v0.2.0 | Weapon pair 2 + enemy 4 | 📋 Planned |
| v0.4.0 | Roguelite meta progression (Rift Cells, blueprints, passives) | 📋 Planned |
| v0.8.0 | Complete UI/UX | 📋 Planned |
| **v1.0.0** | **Release** | 📋 Planned |

Full roadmap: [`production/milestones/`](production/milestones/)

---

## Three-Agent Development Pipeline

This project is built by a coordinated team of three AI agents, each with a distinct role:

```
┌─────────────────────────────────────────┐
│            Claude Code                   │
│   Planning · Architecture · QA Gates    │
│   GDDs · ADRs · Sprint Plans · Review   │
└──────────┬────────────┬─────────────────┘
           │            │
     ┌─────▼────┐  ┌────▼──────┐
     │  Codex   │  │  Gemini   │
     │  (VS Code│  │  3.1 Pro  │
     │  + Agent │  │  (Cursor) │
     │  Sprite  │  │           │
     │  Forge)  │  │           │
     └──────────┘  └───────────┘
   Gameplay code   UI visual design
   Asset gen       Layout & color
   Engine work     Animation specs
```

See [`AGENTS.md`](AGENTS.md) for role boundaries and handoff protocols.

---

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Engine | Godot 4.6.2 |
| Language | GDScript 2.0 |
| Physics | CharacterBody2D, Area2D, StaticBody2D |
| Target Canvas | 1536 × 864 (16:9) |
| Assets | Agent Sprite Forge (AI-generated sprites + maps) |
| Project Management | CCGS (Claude-Code-Game-Studios) framework |
| VCS | Git + GitHub |

---

## Project Structure

```
Riftgun Bastion/
├── game/                          # Godot 4 project
│   ├── project.godot
│   ├── scenes/   (player/enemies/weapons/rooms/ui)
│   ├── scripts/  (player/enemies/combat/rooms/data)
│   ├── assets/   (_generated: sprites/maps/fx)
│   └── data/     (weapons/enemies/rooms — .tres Resources)
├── design/                        # Design documents
│   ├── gdd/      (game-concept, combat, levels, systems-index)
│   ├── ui/       (ui-design-master-plan, screen specs)
│   ├── registry/ (entities.yaml)
│   └── art-bible.md
├── docs/architecture/             # ADRs + technical docs
├── production/                    # Project management
│   ├── sprints/
│   ├── milestones/
│   ├── gate-records/  (per-version QA gate results)
│   └── qa-gates.md    (QA protocol)
└── prototypes/                    # Isolated worktrees
```

---

## Getting Started

### Prerequisites

- [Godot 4.6+](https://godotengine.org/download) (standard edition)
- Python 3.10+ with Pillow + numpy (for asset post-processing)

### Open the Project

```bash
git clone https://github.com/Nagi-226/Riftgun-Bastion.git
# Open game/project.godot in Godot 4 Editor
# Press F5 to run the greybox test scene
```

### Controls (current greybox)

| Action | Key |
|--------|-----|
| Move | A/D or ←/→ |
| Jump / Double Jump | Space / W / ↑ |
| Dash | Shift |
| Drop-through platform | Hold S/↓ + Jump |
| Fire Pulse Pistol | Left Mouse / J |

---

## Contributing

This project uses a structured three-agent workflow. If you're contributing as a human developer:

1. Read [`AGENTS.md`](AGENTS.md) for role boundaries.
2. Read [`CLAUDE.md`](CLAUDE.md) for project instructions.
3. Check [`production/qa-gates.md`](production/qa-gates.md) for quality standards.
4. All gameplay values must be data-driven (`.tres` Resources, not hardcoded constants).
5. PRs should reference a milestone or sprint task ID.

---

## License

MIT License — see [`LICENSE`](LICENSE) for details.

Assets under `game/assets/_generated/` are AI-generated via Agent Sprite Forge.

---

## Credits

- **Game Design & Production**: Claude Code (CCGS framework)
- **Gameplay Engineering**: Codex (Godot 4 + Agent Sprite Forge)
- **UI/UX Design**: Gemini 3.1 Pro (Cursor)
- **Framework Reference**: [Claude-Code-Game-Studios](https://github.com/Donchitos/Claude-Code-Game-Studios)
- **Pacing Reference**: Dead Cells (Motion Twin) — no art/characters/names cloned

<p align="center">
  <sub>Built with 🤖 AI collaboration · 2026</sub>
</p>
