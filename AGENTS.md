# Riftgun Bastion - Role Boundaries

## Purpose

Keep Codex, Claude Code, and Gemini work separated so the project does not drift into overlapping edits or conflicting plans.

## Three-Agent Architecture

```
┌─────────────────────────────────────────────────┐
│                 Claude Code                      │
│   Planning, design docs, architecture,           │
│   production management, quality review          │
└────────┬──────────────────────┬─────────────────┘
         │                      │
    ┌────▼──────┐        ┌──────▼─────┐
    │   Codex   │        │  Gemini    │
    │   (VS Code│        │  3.1 Pro   │
    │   + Agent │        │  (Cursor)  │
    │   Sprite  │        │            │
    │   Forge)  │        │            │
    └───────────┘        └────────────┘
    Gameplay code         UI visual design
    Asset generation      Layout & color
    Engine integration    Animation specs
    Testing & tuning      Asset specs
```

## Codex Track

Codex should focus on implementation and technical proof:

- Build the game runtime (Godot 4, GDScript).
- Implement mechanics (PlayerController, WeaponController, EnemyBrain, etc.).
- Wire generated assets into the engine.
- Create automated or manual smoke tests.
- Validate performance and feasibility.
- Generate sprites and maps via Agent Sprite Forge (generate2dsprite + generate2dmap).

Codex should **not**:
- Expand game scope without updated planning docs.
- Design UI layouts or visual style (that's Gemini's domain).
- Override architecture decisions without ADR updates.

### Codex Skills

| Skill | Path | Use |
|-------|------|-----|
| generate2dsprite | `C:\Users\FJL03\.codex\skills\generate2dsprite` | Sprite/animation/FX generation |
| generate2dmap | `C:\Users\FJL03\.codex\skills\generate2dmap` | Map/parallax/collision generation |

## Gemini 3.1 Pro Track (Cursor)

Gemini is the UI design specialist:

- Design all UI screens (HUD, menus, overlays, stats, settings).
- Define layout, color palette, typography, spacing for every UI element.
- Specify animation keyframes, durations, and easing curves.
- Produce UI asset specs (icons, frames, backgrounds) with exact pixel dimensions.
- Ensure visual consistency across all screens.
- Maintain the UI design system (colors, fonts, spacing grid, icon style).

Gemini should **not**:
- Write Godot code or implement UI logic (that's Codex's domain).
- Change gameplay mechanics or add features.
- Modify non-UI design documents.

### Gemini Reference Documents

- `design/ui/ui-design-master-plan.md` — Complete UI specification and work plan.
- `design/art-bible.md` — Visual direction and palette.
- `design/gdd/combat-and-movement.md` — Combat HUD requirements.
- `design/gdd/game-concept.md` — Core loop and game states.

### Gemini Output Location

All screen design specs go to: `design/ui/screens/`

### Temporary Gemini Outage Protocol

If Gemini 3.1 Pro is unavailable, Codex may temporarily cover UI implementation support under `production/ui-contingency-protocol.md`.

Temporary Codex UI work must:

- Follow the existing `design/ui/` specs instead of redesigning the UI language.
- Stay limited to the current gameplay milestone.
- Mark debug UI as temporary.
- Update `design/ui/gemini-ui-status.md` before Gemini resumes.
- Report UI work separately from gameplay work.

## Claude Code Track

Claude Code should focus on planning and CCGS workflow:

- Turn concepts into GDDs.
- Convert GDDs into epics and stories.
- Produce ADRs for major technical choices.
- Maintain sprint plans, milestones, and gate checks.
- Review design consistency and risk across all three agents.
- Coordinate handoffs between agents.

### QA Gate Enforcement (Claude Code Owns)

After every Codex version completion, Claude Code executes a mandatory QA gate:

- **Δ Patch (v0.0.x)**: Minor gate — quick feasibility check. See `production/qa-gates.md` checklist.
- **Δ Minor (v0.x.0)**: Major gate — full audit (bugs, redundancy, coupling, performance, design). Auto-fix directive produced for all blockers.

Gate protocol:
1. Codex self-reports version completion.
2. Claude Code executes the appropriate gate.
3. PASS → unlock next version. FAIL → Fix Directive → Codex fixes → re-gate.

Claude Code should **not**:
- Rewrite implementation code unless explicitly asked (exception: producing Fix Directives for gate failures).
- Design UI visuals directly (delegate to Gemini).
- Generate game assets (delegate to Codex).

## Handoff Protocol

### Claude Code → Codex

Each implementation task must have:
- Goal.
- Files or systems affected.
- Acceptance criteria.
- Test or manual verification path.
- Asset requirements, if any.

### Claude Code → Gemini

Each UI task must have:
- Screen name and purpose.
- Required elements and states.
- Integration points (what gameplay data drives this screen).
- Reference to relevant GDD sections.
- Target version milestone.

### Gemini → Codex

Each UI screen design must have:
- Visual mockup or layout diagram.
- Color spec table (hex codes per element per state).
- Animation storyboard (keyframes, durations, easings).
- Asset spec sheet (PNGs with exact dimensions).
- Recommended Godot Control node hierarchy.

### Codex → Claude Code

Each completed task must have:
- What was implemented.
- Deviations from spec (if any).
- Test results or manual verification path.
- Known issues or follow-up tasks.

## Conflict Resolution

1. Design conflicts: Claude Code (creative-director role) arbitrates against GDDs.
2. Technical conflicts: Codex validates feasibility; Claude Code updates ADRs.
3. Visual conflicts: Gemini's design spec is authoritative for UI; art-bible.md for non-UI.
4. Scope conflicts: Claude Code (producer role) enforces milestone boundaries.
