# Riftgun Bastion - Role Boundaries

> **⬆ 集群升级 2026-07-25**：本项目已从 3-Agent 升级为 **5-Agent 集群**。集群结构 / 模型分工 / 系统归属 / 路线图的**唯一事实源为根目录 `MASTER-PLAN.md`**（§1 分工表、§2 系统矩阵、§4 路线图）；本文以下**角色边界原则**（交接协议、越界红线、冲突解决）继续有效，但成员名单以 MASTER-PLAN 为准。**Gemini 已离线**，其 UI 视觉域实装移交 **Codebuddy**（依 `design/ui/` 现有规格 + `godot-ui` 技能，非重新设计视觉语言）。

## Universal Behavior Rules

All agents (Claude Code / Codex / Kimi / Qoder / Codebuddy) must follow `AGENTS十荣十耻通用准则.md` (Ten Honors Ten Shames, v1.1): verify before writing, seek confirmation when ambiguous, reuse existing patterns, test proactively, minimal diffs, root-cause debugging, and the four-question pre-commit self-check. Violating any rule = halt and report.

## Purpose

Keep the five agents' work separated so the project does not drift into overlapping edits or conflicting plans. Cluster membership and per-agent system ownership: see `MASTER-PLAN.md` §1–§2.

## Five-Agent Cluster

> 完整分工表见 `MASTER-PLAN.md` §1。下为速览：

```
Claude Code (Opus 5)   ── 架构师 / 规划 / QA Gate / 跨 Agent 协调
   ├─ Codex     (GPT5.6-sol，固定)                     首席玩法工程 + 资产（战斗/伤害/架势/处决、Boss、sprite/map 独占）
   ├─ Kimi Code (kimi-k3，固定)                        系统集成 + 数据/文档（+实现增援）
   ├─ Qoder     (Qwen3.8max｜可切 DeepSeek v4 / Kimi)  特性/敌人 + 工具（敌人 FSM、房间/门、装配、测试）
   └─ Codebuddy (GLM-5.2｜可切 DeepSeek v4 / Kimi)     UI/UX 实装 + 表现层（HUD/画面、命中 FX、theme.tres）
```

（Gemini 3.1 Pro 已离线；UI 视觉规格 `design/ui/` 保留为事实源，实装移交 Codebuddy。）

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

## UI/UX Track — Codebuddy 实装（原 Gemini 3.1 Pro 视觉域，Gemini 已离线）

> Gemini 3.1 Pro 已离线。UI **视觉设计规格**（`design/ui/`，14 屏 + 12 支撑文档）作为既有事实源保留；**实装**移交 Codebuddy（GLM-5.2，`godot-ui` 技能），**不重新定义视觉语言**。表现层（命中 FX / 顿帧 / 震屏 / 破防）亦归 Codebuddy。以下条目描述该域职责范围（历史 Gemini 措辞保留作参考）：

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
3. Visual conflicts: `design/ui/` specs are authoritative for UI (implemented by Codebuddy); art-bible.md for non-UI.
4. Scope conflicts: Claude Code (producer role) enforces milestone boundaries.
