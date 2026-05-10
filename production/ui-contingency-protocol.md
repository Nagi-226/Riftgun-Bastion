# UI Contingency Protocol

## Purpose

This protocol defines how Codex temporarily covers Gemini 3.1 Pro UI work when Gemini is unavailable, without mixing ownership between gameplay implementation and UI design.

## Current Incident

- Date: 2026-05-10
- Status: Gemini 3.1 Pro UI optimization line is temporarily offline.
- Temporary owner: Codex
- Scope: stabilize, inspect, document, and implement only UI work needed to keep vertical-slice development moving.
- Return condition: when the project lead says Gemini is back online, Codex stops active UI design work and hands back through the status document.

## Ownership During Contingency

### Codex May Do

- Read and summarize existing Gemini UI specs.
- Build minimal Godot UI scenes needed by current gameplay versions.
- Implement UI logic that binds to gameplay data.
- Create placeholder UI controls that follow existing theme docs.
- Add handoff notes, implementation status, and open questions.
- Generate UI assets later through Agent Sprite Forge only if required by a task.

### Codex Must Not Do

- Redesign the established UI visual language unless the user explicitly asks.
- Replace Gemini's UI master plan as the source of truth.
- Expand UI scope beyond the current gameplay milestone.
- Mark a visual design final without Gemini or user review.
- Mix gameplay implementation notes into UI design files unless the file is an implementation handoff.

## UI Source Of Truth Order

When implementing temporary UI, Codex should follow documents in this order:

1. `design/ui/ui-design-master-plan.md`
2. `design/ui/ui-theme-blueprint.md`
3. `design/ui/godot-theme-inspector-spec.md`
4. `design/ui/godot-theme-structure.md`
5. `design/ui/godot-screen-node-templates.md`
6. `design/ui/screens/*.md`
7. `design/ui/hud-handoff-checklist.md`
8. `design/ui/ui-implementation-handoff.md`

## Handoff Back To Gemini

Before handing UI back, Codex must update `design/ui/gemini-ui-status.md` with:

- Files changed by Codex.
- UI features implemented.
- Visual compromises or placeholders.
- Gameplay data dependencies.
- Open questions for Gemini.
- Suggested next UI task.

Gemini should resume from `design/ui/gemini-ui-status.md` first, then inspect changed files.

## Separation Rule

Codex keeps two workstreams in reports:

- **Gameplay track**: movement, weapons, projectiles, enemies, rooms, combat.
- **Temporary UI track**: HUD, menus, overlays, UI theme, visual polish.

Each final status update must list these tracks separately until Gemini resumes.
