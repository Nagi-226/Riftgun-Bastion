# QA Gates — Riftgun Bastion

## Purpose

Every version increment triggers a mandatory QA gate. The gate type depends on the version jump.

- **Minor gate (Δ patch)** — v0.0.1→v0.0.2, v0.0.2→v0.0.3, etc. Quick feasibility check.
- **Major gate (Δ minor)** — v0.0.5→v0.1.0, v0.1.0→v0.2.0, etc. Full project audit + auto-fix.

## Gate Execution Protocol

```
Codex completes version → Codex self-reports →
  Claude Code executes QA gate →
    PASS → unlock next version →
    CONCERNS → Codex fixes, re-gate →
    FAIL → block, root-cause, fix, re-gate
```

## Minor Version Gate (Δ Patch)

**Trigger**: Every v0.0.x increment.

**Executor**: Claude Code (QA reviewer role).

**Duration**: 5-15 minutes.

### Minor Gate Checklist

- [ ] **Runs** — `project.godot` opens without errors in Godot 4.6.2 editor.
- [ ] **No crash** — Target scene runs for 60s without crash or freeze.
- [ ] **AC pass** — All acceptance criteria from the version's task card are met.
- [ ] **No regression** — Previously working features still work (smoke check previous version's features).
- [ ] **Console clean** — No unhandled errors or warnings in Godot debugger during smoke test.
- [ ] **Code compiles** — All `.gd` scripts parse without syntax errors.
- [ ] **File naming** — New files follow project conventions (snake_case, correct directory).
- [ ] **Data-driven** — New gameplay values are in `.tres` files, not hardcoded in `.gd`.
- [ ] **Git status** — No unintended files (`.tmp`, `.bak`, test scenes not in tests/) committed.

### Minor Gate Verdicts

| Verdict | Condition | Action |
|---------|-----------|--------|
| **PASS** | All items checked, 0 failures | Unlock next version. Record gate result. |
| **CONCERNS** | 1-2 non-blocking failures | Note concerns. Unlock with caveats. Fix in next version. |
| **FAIL** | 1+ blocking failures (crash, AC not met, regression) | Block. Codex fixes. Re-gate after fix. |

---

## Major Version Gate (Δ Minor)

**Trigger**: Every v0.X.0 increment (v0.1.0, v0.2.0, ... v1.0.0).

**Executor**: Claude Code (full audit role).

**Duration**: 30-60 minutes.

### Major Gate Audit Categories

#### 1. Bug Detection

- [ ] **Runtime errors** — Full playtest coverage of all new systems. Check Godot debugger for errors.
- [ ] **Edge cases** — Test: player at room boundary, 0 ammo, simultaneous kills, rapid weapon swap, death during room transition.
- [ ] **State leakage** — Verify game state resets correctly between runs (no carryover HP, ammo, room state).
- [ ] **Signal disconnection** — Check for orphaned signal connections causing silent failures.
- [ ] **Null reference audit** — Grep for patterns like `$NodeName` without null checks; `get_node()` without validation.

#### 2. Code Redundancy

- [ ] **Duplicate logic** — Search for copy-pasted blocks across `.gd` files (same logic in PlayerController and EnemyBrain, same math in multiple weapons).
- [ ] **Unused code** — Dead functions, unreachable branches, commented-out blocks > 3 lines.
- [ ] **Duplicate constants** — Same magic number appearing in 3+ files without a shared Resource.
- [ ] **Over-engineered patterns** — Unnecessary abstractions (base classes with 1 subclass, signals that have 1 listener, interfaces for single implementations).
- [ ] **Boilerplate creep** — `_ready()` doing nothing, empty `_process()`, unused `@export` vars.

#### 3. Code Coupling

- [ ] **Direct node-path access** — `$"../../SomeNode"` crossing scene boundaries without signals.
- [ ] **Circular dependencies** — Scene A preloads Scene B which preloads Scene A. Check `preload()` cycles.
- [ ] **Tight coupling to concrete types** — `if enemy is RiftCrawler` checks instead of virtual methods or signals.
- [ ] **Godot anti-patterns** — `get_tree().get_nodes_in_group()` called every frame, `_process()` polling when a signal would work.
- [ ] **Singleton abuse** — Autoloads that hold mutable state accessed from 10+ files.

#### 4. Performance

- [ ] **Frame rate** — > 60 FPS on target hardware during heaviest combat scene.
- [ ] **Node count** — No scene with > 500 active nodes; no orphaned nodes accumulating.
- [ ] **_process() cost** — No `_process()` or `_physics_process()` doing heavy work (string ops, array searches, resource loads).
- [ ] **Memory leaks** — Objects not freed after room transitions. Check with Godot profiler.
- [ ] **Draw calls** — TileMap batching working; no excessive individual sprite draw calls.

#### 5. Design Consistency

- [ ] **GDD alignment** — All implemented mechanics match current GDD specs.
- [ ] **Data-driven compliance** — New values in `.tres` files, not hardcoded.
- [ ] **Naming conventions** — Files, nodes, signals, functions follow project conventions.
- [ ] **CCGS phase alignment** — Current implementation matches expected phase deliverables.
- [ ] **Scope boundary** — No features implemented outside current milestone scope.

#### 6. Cross-Agent Audit

- [ ] **Codex output quality** — Code structure, comments, signal usage follow GDScript best practices.
- [ ] **Gemini output (if applicable)** — UI designs are implemented faithfully; no drift from spec.
- [ ] **Asset QC** — Generated sprites pass Agent Sprite Forge QC rules (no edge touches, scale drift < 15%, wide FX separated).

### Major Gate Auto-Fix Protocol

When issues are detected, Claude Code produces a **Fix Directive** for Codex:

```markdown
## Major Gate Fix Directive — v0.X.0

### Blockers (must fix before re-gate)
- [ ] [Issue description + file path + suggested fix]
- [ ] ...

### Warnings (fix in next patch, don't block)
- [ ] [Issue description + file path]
- [ ] ...

### Optimizations (nice-to-have, no urgency)
- [ ] [Issue description]
- [ ] ...
```

Codex executes fixes, then Claude Code re-runs the gate.

### Major Gate Verdicts

| Verdict | Condition | Action |
|---------|-----------|--------|
| **PASS** | 0 blockers, ≤ 5 warnings | Unlock next version. Record gate result. |
| **CONCERNS** | 0 blockers, > 5 warnings | Unlock with warning list. Fix warnings in next version. |
| **FAIL** | 1+ blockers | Block. Issue Fix Directive. Codex fixes. Re-gate. |

---

## Gate Schedule

| Version | Gate Type | Focus |
|---------|-----------|-------|
| v0.0.1 → v0.0.2 | Minor | Project opens, folder structure, no errors |
| v0.0.2 → v0.0.3 | Minor | Movement runs, input buffered, camera follows |
| v0.0.3 → v0.0.4 | Minor | Dash works, platforms solid, no collision bugs |
| v0.0.4 → v0.0.5 | Minor | Shooting accurate, projectiles spawn/despawn |
| **v0.0.5 → v0.1.0** | **Major** | **Full audit: bugs, redundancy, coupling, perf** |
| v0.1.0 → v0.1.1 | Minor | Sprint 1.0 bug fixes |
| v0.1.1 → v0.1.2 | Minor | Sprint 1.1 polish fixes |
| **v0.1.0 → v0.2.0** | **Major** | **Full audit after vertical slice** |
| v0.2.0 → v0.3.0 | Major | Full audit |
| v0.3.0 → v0.4.0 | Major | Full audit (meta systems — high risk) |
| v0.4.0 → v0.5.0 | Major | Full audit |
| v0.5.0 → v0.6.0 | Major | Full audit |
| v0.6.0 → v0.7.0 | Major | Full audit |
| v0.7.0 → v0.8.0 | Major | Full audit |
| v0.8.0 → v0.9.0 | Major | Full audit |
| **v0.9.0 → v1.0.0** | **Major** | **Pre-release full audit** |

---

## Gate Record Template

Each gate execution is recorded in `production/gate-records/`:

```markdown
# Gate Record — [Version Jump]

- **Date**: [YYYY-MM-DD]
- **Gate Type**: [Minor / Major]
- **Version From**: v0.0.X
- **Version To**: v0.0.Y
- **Executor**: Claude Code
- **Verdict**: [PASS / CONCERNS / FAIL]
- **Duration**: [N minutes]

## Checklist Results

| Item | Result | Notes |
|------|--------|-------|
| ... | PASS / FAIL / N/A | ... |

## Issues Found

### Blockers (FAIL items)
[list or "None"]

### Warnings (CONCERNS items)
[list or "None"]

## Fix Directive (if FAIL)
[Fix Directive text or "N/A"]

## Re-Gate (if applicable)
[Re-gate date + result or "N/A"]
```
