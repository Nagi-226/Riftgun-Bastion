# Gemini UI Status

## Snapshot

- Date: 2026-05-10
- Gemini state: temporarily offline
- Temporary UI owner: Codex
- Handoff mode: maintain and implement only what is needed for current gameplay milestones

## Last Known UI Progress

The UI design line has produced a broad specification set under `design/ui/`.

### Complete Or Implementation-Ready References

- `ui-design-master-plan.md` defines the UI lifecycle, screen priorities, P0 screen details, palette, typography, animation rules, and ownership.
- `ui-theme-blueprint.md` defines the shared visual language: dark iron panels, brass borders, cyan player energy, amber warnings, and red critical states.
- `godot-theme-inspector-spec.md` maps semantic UI tokens to a future Godot `Theme` resource.
- `godot-theme-structure.md` defines the expected theme resource structure.
- `godot-screen-node-templates.md` gives practical Godot Control node layouts for HUD and screen implementation.
- `ui-implementation-handoff.md` defines Codex-facing build order and implementation constraints.
- `hud-handoff-checklist.md` defines HUD acceptance criteria.
- `ui-asset-inventory.md` tracks likely UI asset needs.

### Screen Specs Present

- `screens/hud.md`
- `screens/death-screen.md`
- `screens/stage-clear.md`
- `screens/room-transition-overlay.md`
- `screens/elite-upgrade-choice.md`
- `screens/weapon-select.md`
- `screens/pause-menu.md`
- `screens/main-menu.md`
- `screens/settings.md`
- `screens/save-slot-management.md`
- `screens/post-run-stats.md`
- `screens/blueprint-unlock.md`
- `screens/loading-screen.md`
- `screens/accessibility-overlay.md`

## Current UI Implementation State In Godot

- No production UI scene has been implemented yet.
- `game/scenes/rooms/Main.tscn` contains only a temporary greybox instruction `Label` for movement testing.
- No `res://assets/ui/theme.tres` exists yet.
- No HUD scene exists yet.

## Temporary Codex UI Plan

Codex should not start full UI polish during v0.0.4 unless needed. For the next gameplay tasks:

1. Keep the existing greybox instruction label for immediate testing.
2. If v0.0.4 needs ammo visibility, create a minimal temporary debug HUD scene or label.
3. Do not treat temporary debug UI as final Gemini-designed HUD.
4. Record any created UI files in this document before Gemini resumes.

## Open Questions For Gemini On Return

- Should the first implemented HUD use a text-first debug pass or jump directly to styled bars/panels?
- Which font assets should be used for the final HUD numeric font and title font?
- Should Codex create `theme.tres` before implementing HUD, or should Gemini finalize visual tokens first?
- Which P0 screen should be visually polished first after gameplay v0.0.5: HUD, Death Screen, or Stage Clear?

## Codex Temporary UI Change Log

- 2026-05-10: Created this status file and `production/ui-contingency-protocol.md`.
- 2026-05-10: Added temporary Godot debug HUD for v0.0.4 ammo visibility:
  - `game/scenes/ui/DebugHUD.tscn`
  - `game/scripts/ui/debug_hud.gd`
  - Integrated into `game/scenes/rooms/Main.tscn`
  - Status: debug-only, not final HUD visual implementation.
  - Reason: v0.0.4 Pulse Pistol needs immediate ammo feedback while Gemini UI line is offline.
