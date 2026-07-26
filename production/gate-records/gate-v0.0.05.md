# Gate Record — v0.0.05

- **Date**: 2026-07-26
- **Gate Type**: **自检 Gate（版本级，executor 自跑）** — 非架构师 Gate
- **Version From**: v0.0.4 (shooting + projectile system)
- **Version To**: v0.0.05 (HealthComponent + 弹道伤害接线 + 碰撞层防自伤)
- **SYS**: SYS-012 Health Component
- **Executor**: Codex (GPT-5.6-sol)
- **Receipt Check**: Claude Code (Opus 5) — 收单抽查，**非独立架构师审计**
- **Verdict**: **PASS**（自检层）
- **Commit**: `7271b9c`
- **架构师 Gate 状态**: **未请求、未执行**。下次架构师出场仍为 **v0.0.08 Gate #1**（MASTER-PLAN §4）。

> **本记录的证据边界（十荣十耻 #7）**：下列 PASS 由 executor 实跑产出并由架构师抽查文件核对，
> **不等价于**架构师 Gate 的全面审计（bug / 冗余 / 耦合 / 性能 / 设计一致性 / 跨 Agent 一致性）。
> 该全面审计排在 v0.0.08 Gate #1，届时一次性覆盖 v0.0.05–08 整个 Phase A。

## 强制 Step 0 — Runtime 基线（补 gate-v0.0.4 的 runtime 证据缺口）

`gate-v0.0.4.md` 明确记录「no Godot runtime / static analysis only」。该缺口**已在本版本清除**。

| 步骤 | 命令 | 结果 |
|---|---|---|
| 版本确认 | `godot --version` | `4.6.2.stable.official.71f334935` |
| 基线导入 | `--headless --path game --import` | exit 0，项目初始化 DONE，零 ERROR / WARNING |
| 基线冒烟 | `--headless --path game --quit-after 120` | exit 0，仅输出版本行，零 ERROR / WARNING |

Step 0 在任何功能代码写入**之前**完成 —— 证明基线干净，后续错误可归因于本版本改动。

## Deliverables — AC 对照

| AC | Result | Evidence |
|----|--------|----------|
| HealthComponent 可复用、数据驱动 | PASS | `scripts/combat/health_component.gd` + `scripts/data/health_data.gd`；`max_hp`/`starting_hp` 于 `_ready()` 从 `health_data` 读入本地字段 |
| 扣血 / 无敌拒伤 / 归零 / 单次死亡信号 | PASS | `apply_damage()` 单一入口，`_is_dead` 守卫保证 `died` 只发一次；返回 bool 表示是否实际生效 |
| 组件不自毁，宿主决定生命周期 | PASS | `health_component.gd` 全文无 `queue_free()`；`test_dummy.gd:14` 宿主响应 `died` 后自毁 |
| 弹道命中调用伤害接口（**遗留①**） | PASS | `projectile.gd:31` `health_component.apply_damage(damage)`，`damage` 经 `configure()` 从武器 `.tres` 传入 |
| 碰撞层防自伤（**遗留②**） | PASS | 层 1–6 命名于 `project.godot:31-38`；Player 主体 + FloorSensor → 层 3；PulseProjectile 层 4 / mask 19 (=层 1+2+5) |
| 数值全部数据驱动 | PASS | `data/enemies/test_dummy_health.tres` 36/36；`data/weapons/pulse_pistol.tres` damage 12 |
| 端到端可验证 | PASS | `game/tests/v005_health_damage_test.gd` |

## Verification — 实跑结果

**TDD 顺序已遵守**：实现前测试 exit 1，明确报缺 `TestDummy.tscn` / `HealthData` / `HealthComponent` / 敌人 HP 数据资源；实现后转 PASS。

| 项 | 结果 |
|---|---|
| Final `--import` | exit 0，全局类注册 DONE，零 ERROR / WARNING |
| Final `v005_health_damage_test.gd` | `v0.0.05 health damage test: PASS`，exit 0 |
| Final `--quit-after 120` | exit 0，仅版本行，零 ERROR / WARNING |

**自动测试覆盖面**（`v005_health_damage_test.gd`，`SceneTree` 内跑真实 physics frame + 注入输入）：

- `.tres` 提供 max/starting HP；初始 HP 状态信号；受伤信号；`died` 恰好一次。
- 无敌拒伤且 HP 不变；`HealthComponent` 死亡后自身仍 valid。
- 玩家弹道穿过 Player 主体**及 FloorSensor**，不自毁。
- Pulse Pistol 每发按 `.tres` 扣 12 HP（36 → 24 → 12）；第三发归零后宿主自毁。
- **回归**：落地、左右移动、跳跃、二段跳、冲刺 iframe、单向平台落地 / 下穿关 mask / 恢复 mask。

**未做**：真人手感 playtest。移动与战斗链路已过物理帧与输入注入验证，但不替代真人对操作手感的判断。累计到 v0.0.08 Gate #1 前补一次。

## Deviations from Spec

| # | 偏差 | 判定 |
|---|---|---|
| 1 | 额外把 Player 的 `FloorSensor` 从默认层 1 迁至层 3 | **接受，且属必要**。该 Area2D 原在 World 层，会经 `area_entered` 提前销毁己方弹道，不改则 AC「弹道穿过自身」不成立。测试已锁该行为（`v005_health_damage_test.gd:69`）。 |
| 2 | `is_invulnerable` / `set_invulnerable()` 已实现但**未接** `PlayerController.is_dash_invulnerable()` | **接受**。接线本就归 v0.0.07（MASTER-PLAN §4）。不算提前也不算遗漏。 |
| 3 | `posture_damage` 保留在 `WeaponData` / `Projectile` 但无消费方 | **接受**。v0.0.06 消费。未提前塞入 05，符合反 Kitchen Sink。 |

## Issues Found

### Blockers
无。

### 未被 executor 报告的漂移（2 项，非 blocker，已进待办）

1. **`design/registry/entities.yaml` 与 `.tres` 已漂移未报**
   注册表停留在 `version 0.0.1 / last_updated 2026-05-10`，`weapons.pulse_pistol.damage`、
   `enemies.*.health` 等**全部为 `0`**，而运行时 `.tres` 已有真实值（36 HP / 12 伤 / 8 架势）。
   CODEX.md §5 明确要求「两者漂移时必须报告」，本次交接单未提及。
   **归属**：注册表数据管家 = Kimi（MASTER-PLAN §2）；本次由架构师先行补登 Posture 段（见 v0.0.06 交接单），
   全表回填列入 Kimi 首次派单（建议随 v0.0.13 GameState）。

2. **`projectile.gd:29` 按节点名字符串查组件，未登记进遗留③**
   `body.get_node_or_null(^"HealthComponent")` 要求每个可受伤 body 的子节点**名字**恰好是 `HealthComponent`，
   与 `player.get("facing_direction")` 属同一类「字符串掩盖依赖」耦合（CODEX.md §5 类型纪律），
   但遗留③只登记了属性访问，未含节点名查找。
   v0.0.06 加 `PostureComponent` 会把这处耦合**翻倍**。
   **处置**：已扩写进 **v0.0.08 遗留③清理范围**，见 v0.0.06–08 交接单。

### Observations

- `HealthComponent` 用 getter-only 属性（`current_hp` / `max_hp` / `is_invulnerable`）配私有字段，
  对外只读、改动必经 `apply_damage()` / `set_invulnerable()`。这是本项目组件的**参考范式**，
  `PostureComponent` 应照抄该形状。
- `.tres` 值在 `_ready()` 拷进本地字段而非原地改 Resource —— 避免了 Godot 中同路径 Resource 实例
  被多个节点共享导致的串号 bug。多个敌人共用一份 `.tres` 是安全的。
- `HealthComponent` 与 `PostureComponent` 之间**无需**代码依赖（`systems-index.md` 的
  SYS-013 → SYS-012 依赖是设计排序，不是代码耦合）。保持正交。
- 测试用真实 `physics_frame` 与 `Input.action_press` 而非 mock，且带完整移动回归段 ——
  质量高于本阶段要求，值得作为后续版本测试的模板。

## Verdict: PASS（自检层）

无 blocker。Codex 按 MASTER-PLAN §4 两层 Gate 节奏，**自检 Gate 通过即解锁 v0.0.06**，
不需等架构师 Gate。下一版本交接单见 `production/handoffs/phase-a-v0.0.06-08.md`。

**结转 v0.0.08 Gate #1 的审查项**：
- 遗留③（含本次新增的节点名字符串查找）、遗留④ `reload_to_full()` 接线。
- Phase A 整体：组件间耦合、Projectile 命中路径的分支复杂度、真人手感 playtest。
