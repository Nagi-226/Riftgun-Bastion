# Technical Architecture - Initial Recommendation

## Engine Recommendation

Use Godot 4 for the vertical slice unless a later feasibility pass proves another runtime is better.

Reasons:

- Native 2D scene system.
- Strong support for CharacterBody2D, Area2D, TileMap, Camera2D, AnimationPlayer, and signals.
- Fast iteration for platformer collision and enemy AI.
- Good fit for generated sprite sheets and layered maps.

## Current Tooling Note

Godot was not found on the system PATH during the initial check. If Godot is installed, document its executable path before implementation starts.

## Proposed Runtime Modules

| Module | Responsibility |
| --- | --- |
| PlayerController | Movement, jump, dash, input buffer |
| WeaponController | Active weapon, fire requests, cooldowns |
| ProjectileSystem | Projectile spawn, movement, hit detection |
| HealthComponent | Health, damage, invulnerability, death |
| PostureComponent | Break-state buildup and recovery |
| EnemyBrain | Per-enemy behavior state machine |
| RoomController | Room locks, enemy waves, exits, clear state |
| PickupSystem | Ammo, cells, temporary upgrades |
| CameraController | Room bounds, look-ahead, shake |
| GameState | Start, playing, dead, clear |

## Data-Driven Config

Once code begins, keep these values outside hardcoded logic:

- Player movement constants.
- Weapon damage, fire rate, recoil, spread, projectile speed.
- Enemy health, posture, attack cooldowns, movement speed.
- Room enemy compositions.
- Drop tables and reward options.

## Suggested Folder Layout

This layout is for the future Godot project inside this folder:

```text
game/
  project.godot
  scenes/
    player/
    enemies/
    weapons/
    rooms/
    ui/
  scripts/
    player/
    enemies/
    combat/
    rooms/
    data/
  assets/
    sprites/
    maps/
    fx/
    audio/
  data/
    weapons/
    enemies/
    rooms/
```

## Prototype Order

1. Greybox player movement.
2. One room with platforms and collision.
3. Pistol shooting and one dummy enemy.
4. Damage, posture, break state, death.
5. Enemy AI for crawler and rifle guard.
6. Room lock and clear gate.
7. Weapon switch and shotgun.
8. Flying enemy.
9. Boss prototype.
10. Generated art import.

## Risks

| Risk | Mitigation |
| --- | --- |
| Scope explosion | Vertical slice only until combat works |
| Asset inconsistency | Use strict Agent Sprite Forge prompts and QC |
| Sluggish movement | Tune with greybox before final art |
| Visual noise | Separate background, props, bullets, and FX |
| Engine not installed | Confirm Godot path or use temporary Canvas prototype |
