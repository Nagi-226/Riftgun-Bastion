# Milestone: v0.1.0 — Vertical Slice

## Overview

- **Target Date**: TBD (estimated 3-4 sprints from v0.0.1)
- **Type**: Vertical Slice
- **Duration**: ~4-6 weeks (after greybox foundation complete)
- **Number of Sprints**: 2 (Sprint 1.0 + Sprint 1.1)
- **Prerequisite**: v0.0.5 (all foundation combat systems greyboxed)

## Milestone Goal

Deliver a 3-5 minute playable vertical slice that proves the core gameplay loop: move, shoot, break, execute, clear rooms, defeat a boss. This is the first build that looks and feels like the intended game — greybox placeholders are replaced with Agent Sprite Forge assets, and all 8 rooms of the Outer Cell Block are assembled and playable end-to-end.

The vertical slice is the hard gate between Pre-Production and Production. It must be playable by someone who has never seen the game before.

## Success Criteria

- [ ] Player can start from R01 Entry, clear all 8 rooms, defeat Spore Warden, and see a clear screen.
- [ ] Player can die at any point and restart from the beginning.
- [ ] Pulse Pistol and Scatter Breach are both usable and feel distinct.
- [ ] Rift Crawler, Rust Rifle Guard, and Flying Leech are distinguishable by silhouette and behavior within 5 seconds of encounter.
- [ ] Break-state is visible, execution prompt is clear, and execution provides a reward (ammo or shield).
- [ ] Room transitions (enter → lock → clear → unlock → exit) work correctly in all 8 rooms.
- [ ] A skilled first-time tester can complete the vertical slice in under 5 minutes without external guidance.
- [ ] All art assets are generated (Agent Sprite Forge) and imported — no greybox placeholders remain.
- [ ] HUD shows health, posture, weapon, and ammo correctly throughout the run.
- [ ] Death screen and clear screen display and allow restart.

## Feature List

### Must Ship (Milestone Fails Without These)

| Feature | Design Doc | Owner | Sprint Target | Status |
|---------|-----------|-------|--------------|--------|
| Player full movement kit (run/jump/double-jump/dash) | combat-and-movement.md | Codex | v0.0.3 | Not Started |
| Weapon swap + fire (Pulse Pistol + Scatter Breach) | combat-and-movement.md | Codex | v0.0.4 | Not Started |
| Damage + posture + break + execution | combat-and-movement.md | Codex | v0.0.5 | Not Started |
| 3 enemy types with distinct AI | combat-and-movement.md | Codex | Sprint 1.0 | Not Started |
| Spore Warden (2-phase boss) | combat-and-movement.md | Codex | Sprint 1.1 | Not Started |
| Room lock/clear/unlock system | vertical-slice-level.md | Codex | Sprint 1.0 | Not Started |
| 8-room Outer Cell Block layout | vertical-slice-level.md | Codex | Sprint 1.0 | Not Started |
| HUD (HP, posture, weapon, ammo) | TBD UX spec | Codex | Sprint 1.0 | Not Started |
| Death screen + restart flow | TBD UX spec | Codex | Sprint 1.0 | Not Started |
| Clear screen | TBD UX spec | Codex | Sprint 1.1 | Not Started |
| All Agent Sprite Forge assets generated and imported | art-bible.md | Codex | Sprint 1.0-1.1 | Not Started |
| Elite room upgrade choice | game-concept.md | Codex | Sprint 1.0 | Not Started |
| Ammo + Rift Cell pickups | game-concept.md | Codex | Sprint 1.0 | Not Started |
| Full-flow manual smoke test passed | — | Codex | Sprint 1.1 | Not Started |

### Should Ship (Planned but Cuttable)

| Feature | Design Doc | Owner | Sprint Target | Cut Impact | Status |
|---------|-----------|-------|--------------|-----------|--------|
| Hit pause on enemy hit | combat-and-movement.md | Codex | Sprint 1.0 | Reduces combat feel quality | Not Started |
| Screen shake (combat only) | combat-and-movement.md | Codex | Sprint 1.1 | Reduces impact feel | Not Started |
| Wall kick (advanced traversal) | combat-and-movement.md | Codex | Sprint 1.1 | Minor; double-jump is sufficient | Not Started |
| Ammo/health display on pickups | — | Codex | Sprint 1.1 | Visual polish only | Not Started |

### Stretch Goals (Only if Ahead of Schedule)

| Feature | Design Doc | Owner | Value Add |
|---------|-----------|-------|----------|
| Placeholder audio (shoot/hit/death sounds) | — | Codex | Major immersion boost |
| Basic particle FX on muzzle/impact | — | Codex | Visual juice |
| Coyote time + jump buffer tuning UI | — | Codex | Easier tuning |

## Sprint Breakdown

### Sprint 1.0 — Enemy AI + Room System + Core UI

**Goal**: All enemies functional, rooms playable, HUD visible.

| ID | Task | Owner | Depends On | Acceptance Criteria |
|----|------|-------|-----------|---------------------|
| S1-001 | EnemyBrain FSM base class | Codex | SYS-012, SYS-013 | States dispatch correctly for each enemy type |
| S1-002 | Rift Crawler AI | Codex | S1-001 | Approaches, lunges with telegraph, takes damage, dies |
| S1-003 | Rust Rifle Guard AI | Codex | S1-001 | Aims with telegraph, fires straight shot, takes damage |
| S1-004 | Flying Leech AI | Codex | S1-001 | Hovers, dives with telegraph, retreats |
| S1-005 | RoomController | Codex | SYS-004 | Room locks on entry, tracks enemy count, unlocks on clear |
| S1-006 | DoorSystem | Codex | S1-005 | Visual door state (locked/open), room transition trigger |
| S1-007 | PickupSystem | Codex | S1-005 | Ammo pickup restores ammo, Rift Cell pickup increments counter |
| S1-008 | R01-R07 room assembly | Codex | S1-002-S1-004, S1-005 | All 7 pre-boss rooms playable with correct enemies |
| S1-009 | HUD implementation | Codex | SYS-012, SYS-013, SYS-010 | HP bar, posture bar, weapon icon, ammo count visible and correct |
| S1-010 | Death screen + restart | Codex | SYS-005 | Death triggers screen; restart reloads R01 |
| S1-011 | Agent Sprite Forge: player + enemies + FX | Codex | — | All body sheets and FX generated, magenta cleaned, imported |
| S1-012 | Agent Sprite Forge: Outer Cell Block map layers | Codex | — | Parallax background + platform strips generated and placed |
| S1-013 | Elite room upgrade choice | Codex | S1-005 | R06 clear offers 3 temporary upgrade options |

### Sprint 1.1 — Boss + Polish + Verification

**Goal**: Boss playable, full flow polished, vertical slice verified.

| ID | Task | Owner | Depends On | Acceptance Criteria |
|----|------|-------|-----------|---------------------|
| S1-101 | Spore Warden AI (2 phases) | Codex | S1-001 | Phase 1: spore burst + slam. Phase 2: faster + summons crawlers |
| S1-102 | R08 Boss room assembly | Codex | S1-101, S1-011 | Boss room with Spore Warden spawn, phase transition, death |
| S1-103 | Agent Sprite Forge: Spore Warden sheet | Codex | — | Full boss sprite sheet with all attack frames |
| S1-104 | Clear screen | Codex | SYS-005 | Boss death → clear screen with stats → restart option |
| S1-105 | Full balance pass | Codex | All S1.0 tasks | All values tuned for completable 3-5 min run |
| S1-106 | Hit pause + screen shake | Codex | SYS-033, SYS-034 | Hit pause on damage, shake on boss slam |
| S1-107 | Full-flow smoke test | Codex | All | Complete run R01→R08 without bugs |
| S1-108 | Vertical slice acceptance test | Claude Code | S1-107 | Documented playtest report against success criteria |

## Asset Deliverables

### Batch 1 — Characters & FX (Sprint 1.0, Codex via Agent Sprite Forge)

- Hero: idle(4f), run(6f), jump(4f), dash(4f), shoot(4f), hurt(4f), death(4f)
- Pulse Pistol: muzzle flash, projectile loop, impact spark
- Scatter Breach: muzzle cone, pellet projectile, impact
- Break-state glow overlay
- Enemy death burst

### Batch 2 — Enemies (Sprint 1.0)

- Rift Crawler: idle(4f), run-lunge(4f), hurt(2f), death(4f)
- Rust Rifle Guard: idle(4f), aim-shoot(4f), hurt(2f), death(4f)
- Flying Leech: hover(4f), dive(4f), death(4f)

### Batch 3 — Boss & Map (Sprint 1.1)

- Spore Warden: idle, spore-burst, slam, summon, hurt, death
- Outer Cell Block: far bg, mid bg (fortress silhouettes), near bg (prison machinery), foreground overlay
- Platform strips: left, middle, right, broken variant
- Acid hazard strip, door gate, checkpoint pod, ammo pickup, Rift Cell pickup

## Quality Gates

| Gate | Threshold | Measurement |
|------|-----------|-------------|
| Frame rate | > 60 FPS | Godot profiler on target hardware |
| Input latency | < 100ms from press to visual response | Frame-count test |
| Crash rate | 0 crashes during full vertical slice run | Manual test |
| Visual readability | All enemies identifiable by silhouette at 2x player height distance | Manual review |
| Completion rate | Skilled tester completes in < 5 min, < 3 deaths | Unguided playtest |
| Asset QC | No body sheets with edge touches or scale drift > 15% | Agent Sprite Forge QC rules |

## Risk Register

| Risk | Probability | Impact | Mitigation | Owner | Status |
|------|------------|--------|-----------|-------|--------|
| Engine path not confirmed | MEDIUM | HIGH | Resolve as first v0.0.1 task | Claude Code | Open |
| Codex Agent Sprite Forge not loaded after restart | MEDIUM | MEDIUM | Verify skill list at start of asset generation; fallback to manual prompts | Codex | Open |
| GDScript dynamic typing causes runtime bugs | MEDIUM | MEDIUM | Use typed vars, write unit tests for combat math | Codex | Open |
| Boss too hard/easy | HIGH | LOW | Tune health/damage during balance pass; playtest early | Codex | Open |
| Asset generation inconsistent across batches | MEDIUM | MEDIUM | Use strict Agent Sprite Forge prompts; QC each batch before import | Codex | Open |
| Scope creep (adding enemies/weapons before VS done) | MEDIUM | HIGH | Claude Code scope gate; no new features until VS playable | Claude Code | Open |

## Dependencies

### Internal Dependencies

| Feature | Depends On | Owner of Dependency | Status |
|---------|-----------|-------------------|--------|
| All Sprint 1.0 tasks | v0.0.5 combat foundation | Codex | Incomplete |
| Asset generation | Agent Sprite Forge skills loaded | Codex | Unknown |
| Boss AI | EnemyBrain FSM (S1-001) | Codex | Not Started |

### External Dependencies

| Dependency | Provider | Status | Risk if Delayed |
|-----------|---------|--------|----------------|
| Godot 4.x installed | Dev environment | Unknown | Block all implementation |
| Agent Sprite Forge Codex skills active | Codex skill system | Unknown | Block asset generation |
| Python (Pillow, numpy) for sprite post-processing | Dev environment | Unknown | Block asset cleanup |

## Review Schedule

| Checkpoint | What | When |
|-----------|------|------|
| Sprint 1.0 midpoint | Enemies functional, rooms locking correctly | Mid Sprint 1.0 |
| Sprint 1.0 end | All non-boss rooms playable with HUD | End Sprint 1.0 |
| Sprint 1.1 midpoint | Boss functional, assets imported | Mid Sprint 1.1 |
| Vertical slice acceptance | Full unguided playtest + report | End Sprint 1.1 |
