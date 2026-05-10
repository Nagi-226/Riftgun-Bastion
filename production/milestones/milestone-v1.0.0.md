# Milestone: v1.0.0 — Release

## Overview

- **Target Date**: TBD (estimated 12-18 months from project start)
- **Type**: Gold / Release
- **Duration**: ~12+ months
- **Number of Sprints**: 20+ (cumulative from v0.0.1)
- **Prerequisite**: v0.9.0 (content complete + polish entry)

## Milestone Goal

Ship Riftgun Bastion as a polished, complete 2D side-scrolling action roguelite. The game must deliver a satisfying core combat loop, meaningful meta progression, multiple distinct biome stages with unique bosses, a full weapon arsenal, and the fit-and-finish expected of a commercial indie release on PC (Steam). Players should be able to complete full runs, unlock content across multiple sessions, and experience minimal bugs or performance issues.

## Success Criteria

- [ ] Complete game loop: enter fortress → clear rooms → defeat bosses → earn meta currency → unlock upgrades → re-enter stronger.
- [ ] All planned stages and bosses fully implemented and balanced.
- [ ] Full weapon arsenal (8-10 weapons) with distinct playstyles.
- [ ] Roguelite meta progression (Rift Cell economy, weapon blueprints, passive modules, starting modifiers) complete.
- [ ] All UI/UX flows complete: main menu, save/load, settings (audio/video/keybind), HUD, post-run stats.
- [ ] Accessibility tier: Basic (configurable controls, readable text, high-contrast mode).
- [ ] Localization: Simplified Chinese + English, all UI strings externalized.
- [ ] 0 S1 (critical) bugs at launch.
- [ ] < 5 S2 (major) bugs at launch.
- [ ] > 60 FPS stable on minimum spec hardware.
- [ ] > 70% unguided completion rate in new player playtests (3+ sessions).
- [ ] Steam store page live with trailer and screenshots.
- [ ] Steam achievements implemented and tested.

## Feature List

### Must Ship (Milestone Fails Without These)

| Feature | Design Doc | Priority | Status |
|---------|-----------|----------|--------|
| Core combat (move/shoot/break/execute) | combat-and-movement.md | MVP | Not Started |
| Full weapon arsenal (8-10 weapons) | TBD weapons GDD | Alpha | Not Started |
| Complete enemy roster (12-15 types) | TBD enemies GDD | Alpha | Not Started |
| Complete boss roster (4-5 bosses) | TBD bosses GDD | Alpha | Not Started |
| All biome stages (4+ stages) | TBD levels GDD | Alpha | Not Started |
| Room-based stage flow with lock/clear | vertical-slice-level.md | MVP | Not Started |
| Roguelite meta progression | game-concept.md | Alpha | Not Started |
| Save system (meta progress persistence) | TBD | Alpha | Not Started |
| Settings (audio, video, keybind) | TBD UX | Alpha | Not Started |
| Main menu + save slot management | TBD UX | Alpha | Not Started |
| HUD + death screen + clear screen | TBD UX | MVP | Not Started |
| Post-run statistics | TBD UX | Full Vision | Not Started |
| Localization (zh-CN + en) | — | Full Vision | Not Started |
| Accessibility options | — | Full Vision | Not Started |
| All art assets final (no placeholders) | art-bible.md | MVP | Not Started |
| Audio (SFX + music) | TBD | Full Vision | Not Started |
| Steam integration (store page, achievements) | — | Full Vision | Not Started |

### Should Ship (Planned but Cuttable)

| Feature | Cut Impact |
|---------|-----------|
| Run modifiers / mutators | Reduces replay variety |
| Daily challenge mode | Reduces post-launch engagement |
| Controller rumble support | Reduces game feel on gamepad |
| Web export (HTML5/WASM) | Reduces platform reach |
| Cloud save (Steam) | Minor convenience loss |

### Stretch Goals (Only if Ahead of Schedule)

| Feature | Value Add |
|---------|----------|
| Boss rush mode | High replay value for skilled players |
| Lore codex / bestiary | Narrative depth |
| Speedrun timer + leaderboard | Community engagement |
| Additional language localizations | Wider market reach |
| Steam Workshop support (custom rooms) | Infinite content |

## High-Level Version Roadmap to v1.0.0

| Version | Key Deliverable | Estimated Sprints |
|---------|----------------|-------------------|
| v0.0.1 | Project skeleton + systems index + ADRs | 1 |
| v0.0.2 | Greybox movement (run/jump/double-jump) | 1 |
| v0.0.3 | Dash + drop-through platforms | 1 |
| v0.0.4 | Shooting + projectile system + Pulse Pistol | 1 |
| v0.0.5 | Damage + posture + execution + Scatter Breach | 1 |
| **v0.1.0** | **Vertical Slice (8 rooms, 3 enemies, 1 boss, full art)** | 2 |
| v0.2.0 | Weapon pair 2 + enemy 4 + weapon select UI | 2 |
| v0.3.0 | Stage 2 + Boss 2 | 2 |
| v0.4.0 | Roguelite meta (Rift Cells, blueprints, passives, modifiers) | 3 |
| v0.5.0 | Stage 3 + room pool randomization + room modifiers | 2 |
| v0.6.0 | Full weapon arsenal (8-10 total) | 2 |
| v0.7.0 | Full enemy + boss roster | 3 |
| v0.8.0 | Complete UI/UX (menu, settings, stats, keybind) | 2 |
| v0.9.0 | Content complete, difficulty tuning, accessibility | 2 |
| **v1.0.0** | **Polish, localization, Steam integration, launch** | 2 |

## Quality Gates (v1.0.0)

| Gate | Threshold | Measurement Method |
|------|-----------|-------------------|
| Crash rate | < 0.5 per hour | Automated crash reporting |
| Frame rate | > 60 FPS on min spec (integrated GPU, 8GB RAM) | Godot profiler + external testing |
| Load time | < 5 seconds (initial), < 2 seconds (room transitions) | Automated timing |
| Input latency | < 100ms (button press to visual response) | High-speed camera / frame counting |
| S1 Critical bugs | 0 open | Bug tracker |
| S2 Major bugs | < 5 open | Bug tracker |
| S3 Minor bugs | < 20 open | Bug tracker |
| Test coverage | > 70% of combat/math code | GUT test framework |
| Memory | < 2GB at peak | Godot profiler |
| Unguided completion | > 70% of new players complete first stage | 3+ playtest sessions |
| Accessibility | Basic tier met | accessibility-requirements.md checklist |
| Localization coverage | 100% UI strings in zh-CN + en | String audit |

## Risk Register

| Risk | Probability | Impact | Mitigation | Owner |
|------|------------|--------|-----------|-------|
| Scope explosion during production | MEDIUM | HIGH | Version-locked milestone definitions; Claude Code scope gate each sprint | Claude Code |
| Performance degradation as content grows | MEDIUM | MEDIUM | Profile at each milestone; maintain performance budget | Codex |
| Asset pipeline bottleneck | MEDIUM | MEDIUM | Generate assets in batches ahead of implementation need | Codex |
| AI-generated assets lack consistency | MEDIUM | HIGH | Strict Agent Sprite Forge QC per batch; maintain style reference board | Codex |
| GDScript maintainability at scale | LOW | MEDIUM | Typed GDScript, modular scenes, unit tests for critical paths | Codex |
| Burnout / solo-dev fatigue | MEDIUM | HIGH | Milestone-based pacing; celebrate each version; scope cut ruthlessly | Team |
| Steam integration complexity | LOW | MEDIUM | Start Steamworks integration at v0.8.0, not v1.0.0 | Codex |
| Localization breakage during UI changes | LOW | MEDIUM | Externalize all strings by v0.8.0; freeze UI before localization pass | Codex |

## Review Schedule

| Milestone | Review Type |
|-----------|-------------|
| v0.1.0 | Vertical slice acceptance (unguided playtest) |
| v0.3.0 | Mid-production review (scope check + balance) |
| v0.5.0 | Roguelite loop review (meta progression feel) |
| v0.7.0 | Content complete audit (all enemies/bosses playable) |
| v0.9.0 | Pre-polish review (performance + accessibility) |
| v1.0.0 RC1 | Release candidate review (full checklist) |
| v1.0.0 | Launch go/no-go |

## Post-Launch

- Monitor crash reports and S1 bugs for v1.0.1 hotfix.
- Evaluate player feedback for v1.1.0 feature prioritization.
- Consider console port feasibility based on PC sales.
