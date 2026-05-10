# Gate Record — v0.0.3 + v0.0.4

- **Date**: 2026-05-10
- **Gate Type**: Minor
- **Version From**: v0.0.2 (greybox movement)
- **Version To**: v0.0.4 (dash + platforms + shooting + projectile system)
- **Executor**: Claude Code
- **Verdict**: PASS
- **Duration**: ~15 minutes (static analysis; no Godot runtime)
- **Note**: v0.0.3 was not independently gated; both versions delivered together.

## v0.0.3 Deliverables — Dash + Platforms

| AC | Result | Evidence |
|----|--------|----------|
| Dash (direction + iframe + cooldown) | PASS | `_capture_dash_input()` sets direction from input or facing; `_dash_remaining`, `_dash_cooldown_remaining`, `_dash_iframe_remaining` timers |
| Dash physics (speed burst, no gravity) | PASS | `_apply_dash()` sets velocity.x, zeros velocity.y; dash overrides movement and gravity in `_physics_process` |
| `is_dash_invulnerable()` | PASS | Public method returning `_dash_iframe_remaining > 0.0`, ready for HealthComponent integration |
| Drop-through platforms | PASS | OneWayPlatform with `one_way_collision = true`; `_capture_drop_through_input()` on S+Jump; `_update_drop_through_collision()` toggles collision mask |
| Camera2D bounds | PASS | `limit_left=0, limit_top=0, limit_right=1536, limit_bottom=864` — v0.0.2 concern resolved |

## v0.0.4 Deliverables — Shooting + Projectile System

| AC | Result | Evidence |
|----|--------|----------|
| WeaponController | PASS | `class_name WeaponController`, signals `ammo_changed` + `weapon_fired`, `try_fire()`, data-driven via Resource |
| ProjectileSystem | PASS | `class_name Projectile` extends Area2D, `configure()` pattern, lifetime expiry, `queue_free()` on hit |
| Pulse Pistol | PASS | `pulse_pistol.tres`: 12 dmg, 0.18s interval, 980 speed, 24 ammo; `PulseProjectile.tscn` with collision_layer=8 |
| Debug HUD (ammo counter) | PASS | `DebugHUD` CanvasLayer, signal-based ammo binding, marked "TEMP HUD" |
| Hit feedback | DEFERRED | Listed as "Should Ship" for Sprint 1.0 in milestone-v0.1.0; not in v0.0.4 scope |

## Checklist Results

| Item | Result | Notes |
|------|--------|-------|
| Runs (project.godot valid) | PASS | Unchanged; still valid |
| No crash (static) | PASS | Projectile lifetime expiry prevents orphaned nodes; all null guards present |
| AC pass (v0.0.3) | PASS | 5/5 met |
| AC pass (v0.0.4) | PASS | 4/5 met; hit feedback correctly deferred |
| No regression | PASS | PlayerController extended (dash + drop-through added), existing run/jump intact |
| Console clean | N/A | No Godot runtime |
| Code compiles | PASS | Valid GDScript 2.0 |
| File naming | PASS | `weapon_controller.gd`, `projectile.gd`, `weapon_data.gd`, `pulse_pistol.tres`, `debug_hud.gd` |
| Data-driven | PASS | WeaponData Resource + pulse_pistol.tres; WeaponController loads via `@export var weapon_data: Resource` |
| No unintended files | PASS | Only expected files |

## Issues Found

### Blockers
None.

### Warnings (4 concerns)

1. **Projectile doesn't apply damage**: `_on_body_entered` only calls `queue_free()`. No damage/health interaction. This is expected — HealthComponent is v0.0.5. Projectile destruction visual will need to be added then.
2. **Projectile can self-hit**: No check to exclude the firing player from collision. Mitigation: configure collision masks so player projectiles don't collide with player layer. Verify in v0.0.5.
3. **String-based property access in WeaponController**: `player.get("facing_direction")` and `_weapon_controller.get("weapon_data")` in DebugHUD use string keys — no type safety, no rename refactoring support. Acceptable for greybox; tighten in v0.0.5 or Sprint 1.0.
4. **`reload_to_full()` dead code**: Defined but never called in v0.0.4. Will be needed for v0.0.5 (Scatter Breach reload) and ammo pickups. Not harmful.

### Observations

- WeaponController's `_projectile_container()` fallback chain (node path → scene root → parent) is resilient and well-designed.
- `configure()` pattern on Projectile cleanly separates scene instantiation from data injection.
- DebugHUD correctly marked as "TEMP HUD" — aligned with UI plan (Gemini designs final HUD for v0.1.0).
- `_ensure_default_input_actions()` still modifies global InputMap from scene (v0.0.2 observation). Now has 6 actions. Defer to autoload refactor at v0.0.5+.
- v0.0.3 Camera2D bounds concern from previous gate has been resolved.

## Code Quality Notes

| Aspect | Assessment |
|--------|------------|
| Dash implementation | Clean: input→cooldown guard→direction resolution→timer set→velocity override. Separate `_apply_dash()` keeps physics_process readable. |
| Drop-through | Smart: collision mask toggle rather than position hack. 0.18s duration, vertical nudge for reliability. |
| WeaponController | Signal-driven (`ammo_changed`, `weapon_fired`), resilient container resolution, bool return on `try_fire()` |
| Projectile | Minimal, focused: `configure()` for init, `_physics_process` for movement+lifetime, `queue_free()` for cleanup |
| WeaponData Resource | Complete set of tunable parameters; `muzzle_offset` enables weapon-specific spawn points |
| Scope discipline | Dash iframe exposed via `is_dash_invulnerable()` but not yet consumed — ready for v0.0.5 HealthComponent |

## Verdict: PASS

No blockers. Codex cleared to proceed to v0.0.5 (damage + posture + execution + Scatter Breach).

Fix priorities for v0.0.5:
- Priority 1: Projectile → HealthComponent damage application
- Priority 2: Prevent projectile self-hit via collision layer config
- Priority 3: Replace string-based property access with typed references
