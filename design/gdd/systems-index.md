# Systems Index — Riftgun Bastion

## Purpose

Decompose the game concept into discrete systems with dependency ordering, priority tiers, and progress tracking. Used by `/map-systems`, `/design-system`, and `/create-epics`.

## Priority Tiers

| Tier | Scope | When |
|------|-------|------|
| **MVP** | Absolute minimum — greybox movement + one weapon + one enemy + one room | v0.0.2-v0.0.4 |
| **Vertical Slice** | 3-5 min playable demo — full combat loop + 3 enemies + 1 boss + 8 rooms | v0.1.0 |
| **Alpha** | Roguelite meta, multiple stages, full UI | v0.2.0-v0.8.0 |
| **Full Vision** | Localization, accessibility polish, procedural variety | v0.9.0-v1.0.0 |

## System Enumeration

### Foundation Layer — Must build first, everything depends on these.

| ID | System | Category | Priority | Status | Design Doc | Dependencies |
|----|--------|----------|----------|--------|------------|--------------|
| SYS-001 | Player Movement | Core | MVP | Designed | combat-and-movement.md | None |
| SYS-002 | Input System | Core | MVP | Planned | combat-and-movement.md | None |
| SYS-003 | Camera System | Core | MVP | Planned | technical-architecture.md | SYS-001 |
| SYS-004 | Room Bounds & Collision | Core | MVP | Planned | vertical-slice-level.md | None |
| SYS-005 | Game State | Core | MVP | Planned | None | SYS-001, SYS-004 |

### Core Layer — Combat fundamentals, depend on Foundation.

| ID | System | Category | Priority | Status | Design Doc | Dependencies |
|----|--------|----------|----------|--------|------------|--------------|
| SYS-010 | Weapon Controller | Gameplay | Vertical Slice | Designed | combat-and-movement.md | SYS-001, SYS-002 |
| SYS-011 | Projectile System | Gameplay | Vertical Slice | Planned | combat-and-movement.md | SYS-010 |
| SYS-012 | Health Component | Gameplay | Vertical Slice | Planned | combat-and-movement.md | None |
| SYS-013 | Posture Component | Gameplay | Vertical Slice | Designed | combat-and-movement.md | SYS-012 |
| SYS-014 | Execution System | Gameplay | Vertical Slice | Designed | combat-and-movement.md | SYS-013 |
| SYS-015 | Melee Interrupt | Gameplay | Vertical Slice | Designed | combat-and-movement.md | SYS-002, SYS-013 |

### Feature Layer — Enemy, room, pickup systems.

| ID | System | Category | Priority | Status | Design Doc | Dependencies |
|----|--------|----------|----------|--------|------------|--------------|
| SYS-020 | Enemy Brain (FSM) | Gameplay | Vertical Slice | Planned | combat-and-movement.md | SYS-012, SYS-013 |
| SYS-021 | Rift Crawler | Gameplay | Vertical Slice | Designed | combat-and-movement.md | SYS-020 |
| SYS-022 | Rust Rifle Guard | Gameplay | Vertical Slice | Designed | combat-and-movement.md | SYS-020 |
| SYS-023 | Flying Leech | Gameplay | Vertical Slice | Designed | combat-and-movement.md | SYS-020 |
| SYS-025 | Room Controller | Gameplay | Vertical Slice | Planned | vertical-slice-level.md | SYS-004, SYS-020 |
| SYS-026 | Door / Transition System | Gameplay | Vertical Slice | Planned | vertical-slice-level.md | SYS-025 |
| SYS-027 | Pickup System | Economy | Vertical Slice | Planned | game-concept.md | SYS-025 |
| SYS-028 | Spore Warden Boss | Gameplay | Vertical Slice | Designed | combat-and-movement.md | SYS-020 |

### Presentation Layer — UI, feedback, juice.

| ID | System | Category | Priority | Status | Design Doc | Dependencies |
|----|--------|----------|----------|--------|------------|--------------|
| SYS-030 | HUD | UI | Vertical Slice | Planned | None | SYS-012, SYS-013, SYS-010 |
| SYS-031 | Death Screen | UI | Vertical Slice | Planned | None | SYS-005 |
| SYS-032 | Clear Screen | UI | Vertical Slice | Planned | None | SYS-005 |
| SYS-033 | Hit Feedback / Hit Pause | Presentation | Vertical Slice | Planned | combat-and-movement.md | SYS-012 |
| SYS-034 | Screen Shake | Presentation | Vertical Slice | Planned | combat-and-movement.md | SYS-003 |
| SYS-035 | Break-State FX | Presentation | Vertical Slice | Planned | combat-and-movement.md | SYS-013 |

### Alpha Layer — Roguelite meta, additional content.

| ID | System | Category | Priority | Status | Design Doc | Dependencies |
|----|--------|----------|----------|--------|------------|--------------|
| SYS-040 | Rift Cell Economy | Economy | Alpha | Planned | game-concept.md | SYS-027 |
| SYS-041 | Weapon Blueprint Unlock | Progression | Alpha | Planned | game-concept.md | SYS-040 |
| SYS-042 | Passive Module System | Progression | Alpha | Planned | game-concept.md | SYS-040 |
| SYS-043 | Starting Modifiers | Progression | Alpha | Planned | game-concept.md | SYS-040 |
| SYS-044 | Weapon Selection UI | UI | Alpha | Planned | None | SYS-010 |

### Full Vision Layer — Polish, variety, platform.

| ID | System | Category | Priority | Status | Design Doc | Dependencies |
|----|--------|----------|----------|--------|------------|--------------|
| SYS-050 | Room Pool Randomization | Gameplay | Full Vision | Planned | None | SYS-025 |
| SYS-051 | Room Modifiers | Gameplay | Full Vision | Planned | None | SYS-025 |
| SYS-052 | Save System | Persistence | Full Vision | Planned | None | SYS-040, SYS-041, SYS-042 |
| SYS-053 | Main Menu | UI | Full Vision | Planned | None | SYS-052 |
| SYS-054 | Settings (Audio/Video/Keybind) | UI | Full Vision | Planned | None | SYS-002 |
| SYS-055 | Post-Run Stats | UI | Full Vision | Planned | None | SYS-005 |
| SYS-056 | Localization (zh-CN + en) | Meta | Full Vision | Planned | None | None |
| SYS-057 | Audio System | Audio | Full Vision | Planned | None | None |
| SYS-058 | Accessibility Options | Meta | Full Vision | Planned | None | SYS-054 |

## Dependency Map by Layer

```
Layer 5 (Polish):    SYS-033, SYS-034, SYS-035, SYS-057
Layer 4 (Present.):   SYS-030, SYS-031, SYS-032, SYS-044, SYS-053, SYS-054, SYS-055
Layer 3 (Feature):    SYS-020-SYS-028, SYS-040-SYS-043, SYS-050, SYS-051
Layer 2 (Core):       SYS-010, SYS-011, SYS-012, SYS-013, SYS-014, SYS-015
Layer 1 (Foundation): SYS-001, SYS-002, SYS-003, SYS-004, SYS-005
```

## Recommended Design Order

1. SYS-001 Player Movement → gate: greybox movable
2. SYS-002 Input System → gate: responsive buffer
3. SYS-004 Room Bounds → gate: collide and contained
4. SYS-003 Camera → gate: room-locked with look-ahead
5. SYS-005 Game State → gate: start/play/die/clear cycles
6. SYS-010 Weapon Controller → gate: fire and swap
7. SYS-011 Projectile System → gate: spawn, move, hit
8. SYS-012 Health Component → gate: damage, iframe, death
9. SYS-013 Posture Component → gate: buildup, break, recover
10. SYS-014 Execution → gate: trigger, reward
11. SYS-015 Melee Interrupt → gate: close-range pushback
12. SYS-020 Enemy Brain → gate: FSM dispatches per type
13. SYS-021/022/023 Enemy Types → gate: distinguishable behavior
14. SYS-025 Room Controller → gate: lock, clear, unlock
15. SYS-026 Door System → gate: transition between rooms
16. SYS-027 Pickup System → gate: collect and apply
17. SYS-028 Spore Warden → gate: two-phase boss clear
18. SYS-030-SYS-032 HUD/UI → gate: info visible, death/clear states work
19. SYS-033-SYS-035 Polish FX → gate: feedback reads clearly

## Circular Dependency Watch

- SYS-013 (Posture) ↔ SYS-020 (Enemy Brain): Enemy brain needs posture data, posture triggers behavior changes. Resolve by: Posture emits signals; EnemyBrain subscribes. No direct coupling.
- SYS-025 (Room) ↔ SYS-026 (Door): Room clear triggers door open; door transition triggers next room. Resolve by: RoomController owns door state; DoorSystem is a visual/transition layer only.
- SYS-040 (Rift Cells) ↔ SYS-041 (Blueprint Unlock): Cells buy blueprints; blueprints require cells. Resolve by: Cells are spendable currency; blueprints define cost. No circular dependency at data level.

## Progress Tracker

| Milestone | Systems Required | Designed | Implemented | Verified |
|-----------|-----------------|----------|-------------|----------|
| v0.0.2 Greybox Move | SYS-001, SYS-002, SYS-004 | 2 | 0 | 0 |
| v0.0.4 Shooting | +SYS-003, SYS-010, SYS-011 | 0 | 0 | 0 |
| v0.0.5 Combat | +SYS-012, SYS-013, SYS-014, SYS-015 | 0 | 0 | 0 |
| v0.1.0 Vertical Slice | +SYS-020-SYS-035 | 0 | 0 | 0 |
| v1.0.0 Release | +SYS-040-SYS-058 | 0 | 0 | 0 |
