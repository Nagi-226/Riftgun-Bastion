# ADR-001: Godot 4 as Game Engine

## Metadata

- **ADR ID**: ADR-001
- **Status**: Proposed
- **Date**: 2026-05-10
- **Author**: Claude Code (planning)
- **Decider**: Project lead (pending Codex feasibility validation)

## Engine Compatibility

| Engine | Domain | Knowledge Risk | References |
|--------|--------|---------------|------------|
| Godot 4.x | 2D Rendering, Physics, Input, Audio, UI | LOW | Godot 4 docs (stable) |
| Godot 4.x | TileMap, AnimationPlayer, Signals | LOW | Built-in 2D toolset |

## Problem Statement

Riftgun Bastion needs a 2D game engine that supports:
- Native 2D side-scroller physics (platformer collision, room-based cameras).
- Fast iteration for greybox prototyping and combat tuning.
- Signal-based decoupled architecture (modular PlayerController, EnemyBrain, RoomController).
- Asset pipeline compatibility with Agent Sprite Forge (sprite sheets, parallax layers, tilemaps).
- Data-driven gameplay configuration (Resource files, JSON, or similar).

## Decision

**Use Godot 4.x as the game engine.**

Primary language: **GDScript 2.0** (designed for Godot, fastest iteration).
Fallback: C# via .NET if performance-critical systems demand it.

## Rationale

Godot 4 provides the best out-of-box fit for this project:

1. **Native 2D scene system**: CharacterBody2D, Area2D, TileMap, Camera2D, AnimationPlayer are first-class citizens with dedicated 2D coordinate space — no 3D-to-2D workarounds.

2. **Signal architecture**: Godot's signal system naturally supports the decoupled module architecture in our design (e.g., PostureComponent emits `posture_broken`, EnemyBrain subscribes, ExecutionSystem subscribes). No external event bus needed.

3. **Resource system for data-driven design**: `.tres` (text-based Resource) files allow all gameplay values to live outside code, editable in the Godot inspector or as text. This directly satisfies the data-driven requirement.

4. **Fast iteration**: Scene hot-reload, built-in animation player, and tilemap editor reduce the edit-test loop compared to code-only engines.

5. **Agent Sprite Forge compatibility**: The `generate2dmap` skill explicitly targets Godot 4 with `side_scroll_mode` for parallax layers and `engine_target: Godot 4`.

6. **Known ecosystem**: Godot has a large community, MIT license, and active MCP server ecosystem (Gopeak, Coding-Solo/godot-mcp) for potential future AI-assisted development.

## Alternatives Considered

| Alternative | Pros | Cons | Rejection Reason |
|-------------|------|------|-----------------|
| **Unity 2D** | Large ecosystem, C# performance | 2D is retrofitted onto 3D, heavier editor, licensing uncertainty | Godot's 2D is native; Unity adds complexity without benefit for this scope |
| **GameMaker** | Purpose-built for 2D | Proprietary, limited data-driven config, weaker signal/decoupling patterns | Less flexible for the modular architecture we need |
| **Custom Canvas (HTML5/JS)** | Zero engine dependency, fast web export | No built-in physics, tilemap, or animation tools; would need to build everything | Too much engine-building before any gameplay; risks killing momentum |

## Consequences

### Positive

- 2D-native engine reduces boilerplate and workarounds.
- Signal system naturally supports our decoupled module architecture.
- `.tres` Resource files enable inspector-based tuning without code changes.
- Agent Sprite Forge's Godot 4 output mode integrates directly.
- MIT license, no revenue share, no editor fees.

### Negative

- GDScript is dynamically typed; large codebases can become harder to refactor without discipline.
- Godot 4.x is still receiving breaking changes in minor versions; version pinning is required.
- C# support requires .NET SDK installation; we default to GDScript to avoid this dependency.

### Neutral

- Team must learn Godot's node/scene/resource patterns if unfamiliar.
- MCP server integration (for AI-assisted development) requires additional setup at v0.2.0+.

## Risks

| Risk | Probability | Impact | Mitigation |
|------|------------|--------|-----------|
| Godot not installed on dev machine | MEDIUM | HIGH | Confirm path as first v0.0.1 task; document in CLAUDE.md |
| GDScript dynamic typing leads to runtime bugs | MEDIUM | MEDIUM | Use typed variables (`: int`, `: float`) wherever possible; write unit tests for combat math |
| Breaking changes in Godot 4.x minor update | LOW | MEDIUM | Pin engine version; check changelog before upgrading |

## Migration Plan

N/A — this is a greenfield project. No migration needed.

If engine change becomes necessary during v0.0.x greybox phase (unlikely): the modular architecture minimizes surface area for rewrite. Only PlayerController and CameraController would need porting.

## Validation Criteria

- [ ] Godot 4 executable path confirmed and documented in CLAUDE.md.
- [ ] `game/project.godot` created and opens without errors.
- [ ] Greybox room with CharacterBody2D + platforms runs at 60 FPS.
- [ ] Codex confirms GDScript iteration speed is acceptable.

## GDD Requirements Addressed

| TR-ID | Requirement | How Addressed |
|-------|------------|---------------|
| TR-ENGINE-001 | 2D side-scrolling physics | CharacterBody2D + TileMap |
| TR-ENGINE-002 | Data-driven gameplay values | `.tres` Resource files |
| TR-ENGINE-003 | Agent Sprite Forge integration | side_scroll_mode → Godot 4 target |
| TR-ENGINE-004 | Signal-based decoupled modules | Godot built-in signals |

## Dependencies

- **Depends On**: None (foundational ADR).
- **Enables**: ADR-002 (Data-Driven Config), ADR-003 (Room System).
- **Blocks**: All v0.0.2+ implementation tasks until engine path confirmed.
