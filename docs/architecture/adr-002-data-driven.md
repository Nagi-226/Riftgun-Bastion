# ADR-002: Data-Driven Gameplay Configuration

## Metadata

- **ADR ID**: ADR-002
- **Status**: Proposed
- **Date**: 2026-05-10
- **Author**: Claude Code (planning)
- **Decider**: Project lead (pending Codex feasibility validation)

## Problem Statement

Gameplay values (movement speeds, weapon damage, enemy health, posture thresholds, drop rates) must be tunable without modifying GDScript source code. This supports:
- Rapid feel-tuning during greybox phase.
- Designer-friendly balance adjustments without programming knowledge.
- Safe experimentation (change values, replay test room, revert if needed).
- Clear separation between logic (in code) and data (in resources).

## Decision

**All gameplay tuning values live in Godot `.tres` Resource files under `game/data/`.**

One `.tres` file per entity or system, organized by category:

```
game/data/
  player/
    movement.tres
    health.tres
  weapons/
    pulse_pistol.tres
    scatter_breach.tres
  enemies/
    crawler.tres
    rifle_guard.tres
    flying_leech.tres
  boss/
    spore_warden.tres
  rooms/
    outer_cell_block.tres
```

Godot `.tres` files are chosen over `.json` because:
1. They are editable in the Godot inspector (GUI) AND as text.
2. They support typed values (`float`, `int`, `Vector2`, `Color`, `PackedScene`).
3. They are loaded natively via `load("res://data/player/movement.tres")`.
4. They support default values, groups, and sub-resources.

## Rationale

### Why not hardcoded constants?

Hardcoding means every balance tweak requires a code edit + engine reload. For greybox iteration (v0.0.2-v0.0.5), values will change dozens of times per session. Data files allow:
- Change value → hot-reload or quick restart → test immediately.
- Diff values between iterations without touching logic.

### Why `.tres` over `.json`?

| Factor | `.tres` | `.json` |
|--------|---------|---------|
| Inspector editing | Yes (native) | No (text only) |
| Type safety | Yes (Godot typed) | No (stringly typed) |
| Scene references | Yes (`PackedScene`) | No (path string) |
| Sub-resources | Yes (nested Resources) | Manual parsing |
| Load API | `load()` / `preload()` | `FileAccess` + manual parse |
| Diff readability | Text-based, readable | Text-based, readable |

`.json` may be used for files that need external tooling (e.g., balance spreadsheets exported to JSON), but `.tres` is the primary format.

## Resource Template Examples

### `player/movement.tres` (Custom Resource: `PlayerMovementData`)

```gdscript
# game/data/player/movement.tres
[resource]
script = preload("res://scripts/data/player_movement_data.gd")
run_acceleration = 1200.0
run_max_speed = 400.0
friction = 800.0
jump_velocity = -600.0
double_jump_velocity = -500.0
gravity = 1200.0
coyote_time_frames = 6
jump_buffer_frames = 6
dash_speed = 800.0
dash_duration = 0.15
dash_cooldown = 1.0
dash_iframe_duration = 0.1
```

### `weapons/pulse_pistol.tres` (Custom Resource: `WeaponData`)

```gdscript
[resource]
script = preload("res://scripts/data/weapon_data.gd")
weapon_id = "pulse_pistol"
display_name = "Pulse Pistol"
fire_mode = 0  # semi_auto
damage = 12.0
fire_rate = 0.25
projectile_speed = 900.0
spread_degrees = 1.5
recoil = 3.0
ammo_per_shot = 1
max_ammo = 24
posture_damage = 8.0
projectile_scene = preload("res://scenes/weapons/projectile_pulse.tscn")
```

### `enemies/crawler.tres` (Custom Resource: `EnemyData`)

```gdscript
[resource]
script = preload("res://scripts/data/enemy_data.gd")
enemy_id = "rift_crawler"
display_name = "Rift Crawler"
health = 40.0
posture_max = 60.0
posture_recovery_rate = 15.0
break_duration = 3.0
move_speed = 150.0
lunge_damage = 15.0
lunge_range = 120.0
lunge_cooldown = 2.0
lunge_telegraph_duration = 0.4
```

## Consequences

### Positive

- Values tunable from Godot inspector without recompilation.
- Resource files act as living documentation of current balance.
- Easy to create variants (e.g., `crawler_elite.tres` extends base).
- `.tres` files are text-based → git diff shows exactly what changed.

### Negative

- Each new value requires a corresponding `@export var` in the Resource script.
- Must maintain both the `.gd` Resource class and the `.tres` data file.
- Runtime changes to loaded Resources persist in the editor unless marked `@export` with `resource_local_to_scene`.

### Neutral

- Decision applies from v0.0.2 onwards; greybox can start with placeholder constants and migrate to `.tres` incrementally.

## Risks

| Risk | Probability | Impact | Mitigation |
|------|------------|--------|-----------|
| Resource class and `.tres` drift out of sync | MEDIUM | MEDIUM | Resource script defines defaults; `.tres` only overrides. Missing fields fall back to script defaults. |
| Over-tuning during playtest | HIGH | LOW | Version control `.tres` files; tag balance snapshots per milestone |

## Validation Criteria

- [ ] At least one weapon loads all values from a `.tres` file.
- [ ] Changing a value in the inspector affects gameplay without script edits.
- [ ] `.tres` files are under version control and produce readable diffs.

## GDD Requirements Addressed

| TR-ID | Requirement | How Addressed |
|-------|------------|---------------|
| TR-DATA-001 | Player movement constants in data | `player/movement.tres` |
| TR-DATA-002 | Weapon damage/rate/spread in data | `weapons/*.tres` |
| TR-DATA-003 | Enemy health/posture/cooldowns in data | `enemies/*.tres` |
| TR-DATA-004 | Room enemy compositions in data | `rooms/*.tres` |
| TR-DATA-005 | Drop tables in data | `rooms/*.tres` (drop_table sub-resource) |

## Dependencies

- **Depends On**: ADR-001 (Godot 4 engine choice — `.tres` is Godot-native).
- **Enables**: All tuning and balance work from v0.0.2 onwards.
