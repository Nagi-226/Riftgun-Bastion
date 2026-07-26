# Gate Record — 架构师 Gate #1（Phase A 全阶段审计 v0.0.05–v0.0.08）

- **Date**: 2026-07-26
- **Gate Type**: **架构师 Gate #1**（MASTER-PLAN §4 六次架构师出场的第 1 次）
- **Scope**: 整个 Phase A —— v0.0.05 Health / v0.0.06 Posture / v0.0.07 Execution / v0.0.08 Scatter Breach
- **Executor**: Codex (GPT-5.6-sol)
- **Auditor**: Claude Code (Opus 5) — **独立复跑，非收单抽查**
- **Verdict**: **PASS** — 无 blocker，无 Fix Directive
- **Next**: 解锁 Phase B–E 四轨并行（MASTER-PLAN §4 并行轨道图）

> **证据边界（十荣十耻 #7）**：下列结果由架构师在本机**亲自复跑**产出，非采信 executor 自报。
> 唯一未由架构师直接验证的是**真人手感 playtest**——那部分依据 Codex 的观察记录，
> 架构师无法代跑，已按其原文转录并标注来源。

## 1. 架构师复跑结果

引擎：`4.6.2.stable.official.71f334935`

| 项 | 命令 | 结果 |
|---|---|---|
| 导入 | `--headless --path game --import` | exit 0，零 ERROR / WARNING |
| v0.0.05 回归 | `--script res://tests/v005_health_damage_test.gd` | `PASS`，exit 0，零 ERROR / WARNING |
| v0.0.06 回归 | `--script res://tests/v006_posture_break_test.gd` | `PASS`，exit 0，零 ERROR / WARNING |
| v0.0.07 回归 | `--script res://tests/v007_execution_test.gd` | `PASS`，exit 0，零 ERROR / WARNING |
| v0.0.08 回归 | `--script res://tests/v008_scatter_breach_test.gd` | `PASS`，exit 0，零 ERROR / WARNING |
| 冒烟 | `--headless --path game --quit-after 120` | exit 0，仅版本行，零 ERROR / WARNING |

四版测试**全部独立复现通过**。Codex 的自报与实测一致，无夸大。

## 2. Must-Preserve 核验（git diff 取证）

| 约束 | 结果 |
|---|---|
| `game/tests/` 下既有测试未被修改 | **PASS** — `git diff HEAD -- game/tests/` 为空，v005/v006/v007 全部零改动 |
| `health_component.gd` / `health_data.gd` 未被改 | **PASS** — diff 为空，Posture 与 Health 保持正交 |
| 组件不自毁 | **PASS** — `posture_component.gd` / `health_component.gd` 全文无 `queue_free()` |

回归护栏成立：v0.0.06–08 三版**没有一次**靠改旧测试来让自己变绿。

## 3. 遗留项清算（v0.0.4 Gate 四项 + gate-v0.0.05 扩写项）

| # | 遗留项 | 状态 | 架构师取证 |
|---|---|---|---|
| ① | 弹道命中调用伤害接口 | ✅ 已清（v0.0.05） | `projectile.gd` |
| ② | 碰撞层防自伤 | ✅ 已清（v0.0.05） | 层 1–6 命名 + mask 19 |
| ③ | 字符串掩盖依赖（含扩写的节点名查找） | ✅ **已清** | 全库扫 `.get("` 与 `get_node_or_null(^"` → **零命中**。替换方案 `CombatComponentFinder` 用 `child is HealthComponent` 类型判定，编译期可查 |
| ④ | `reload_to_full()` 调用路径 | ✅ **已清** | `weapon_controller.gd:41` 真实调用；`v008_scatter_breach_test.gd:71` 覆盖该路径 |

**遗留项全部清零。** Phase A 交给 Phase B/D 的是干净的类型化接口，非字符串耦合。

## 4. 代码审计（Gate #1 本职：bug / 冗余 / 耦合 / 性能 / 设计一致性）

### 4.1 `PostureComponent` — 与交接单契约逐条比对

签名、信号、getter-only 属性**与交接单契约完全一致**，无偏离。行为细则复核：

- `_ready()`：null 守卫 `push_error` 后 return，5 个调参值全部从 `.tres` 拷入私有字段，**无硬编码调参数字** → AC1 PASS。
- `_break_exit_refill_ratio` 用 `clampf(…, 0.0, 1.0)` 收口，`.tres` 填非法值不会炸 → 比契约要求更稳。
- `apply_posture_damage()`：`_is_broken` 时返回 `false` 且无副作用，`broken` 每次破防恰好一次 → AC3/AC4 PASS。
- 空转优化正确：`_ready()` 即 `set_physics_process(false)`；满架势时关闭；`apply_posture_damage()` 重新打开 → AC7 PASS。
- 用 `_physics_process` 而非 `_process`，与 60 tick 战斗时序一致。
- `is_equal_approx` 守卫 regen 信号，避免浮点抖动刷屏。

**无 bug，无冗余，无需 Fix Directive。** 该组件可作为后续组件的第二个参考范式。

### 4.2 `CombatComponentFinder` — 遗留③ 的替换方案评估

`static func` + `child is HealthComponent` 遍历直接子节点。评估：

- **正确解决了问题**：不再要求节点名精确匹配，改名不再静默失效。
- **未过度抽象**：两个 static 函数，无状态，无继承层级，无为单一调用方建通用框架 → 符合 §4 复用现有 / 反错误抽象。
- **性能可接受**：只遍历直接子节点（假人 2–3 个），非递归。v0.1.0 单房 6+ 敌人下每次命中一次浅遍历，无隐患。
- **可选优化（非 blocker）**：若 v0.1.0 后 profiling 显示热点，可在敌人基类上缓存 `@onready` 引用。**当前无证据支持提前优化，不要求改。**

### 4.3 `PlayerCombatController` — Execution / 近战

- 处决走 `health_component.apply_damage(current_hp)` → 复用既有 `died` → 宿主自毁路径，**未新开销毁路径** → AC3(v007) PASS。
- 先查 `is_broken` 再结算，未破防直接 `return false`，不误伤不误给奖励 → AC1(v007) PASS。
- 近战 `melee_posture_damage = 24.0` vs Pulse `posture_damage = 8.0` → **3 倍**，显著更高且 `melee_health_damage = 0.0`，定位准确（起手破防工具，非伤害手段）→ AC6(v007) PASS。
- 用 `get_nodes_in_group(&"enemy")` 而非硬编码路径，与 Godot 惯例一致。
- **`try_execute` / `try_melee_interrupt` 是 public 且自带完整距离与状态校验**，不依赖 `_physics_process` 的输入分支 —— Qoder 的 EnemyBrain 与后续 Boss 可直接调用，接口设计对下游友好。

### 4.4 平台可达性修复 — 架构师独立验算

Codex 报告平台层高超出跳跃能力。**架构师用实际数据独立复算，结论一致**：

- `jump_velocity = -680`，`gravity = 1800` → 理论上升 `680² / (2 × 1800) = 128.4px`
- Floor `y=832`，厚 80 → 顶面 `792`
- PlatformA 改后 `y=700`，厚 32 → 顶面 `684` → 高差 **108px** < 128.4px ✅ 可达
- 改前 `y=650` → 顶面 `634` → 高差 **158px** > 128.4px ❌ **确实不可达**

**这是真 bug，不是操作时机问题**，根因判断正确，修法（下调布局而非改跳跃数值）也正确——保住了已被 v005 回归锁定的移动手感。已由自动回归锁定，不会静默复发。

### 4.5 武器节奏差异 — 数据层核验

| | Pulse Pistol | Scatter Breach |
|---|---|---|
| 单发/丸伤害 | 12.0 | 4.0 × 5 丸 = 20.0 |
| 单发/丸架势 | 8.0 | 6.0 × 5 丸 = **30.0** |
| 射击间隔 | 0.18s | **0.7s** |
| 弹匣 | 24 | **2** |
| 散布 | — | 24° 锥 |

近距全中时架势输出 **30 vs 8（3.75 倍）**，但间隔 3.9 倍、弹匣 1/12 且有 1.1s 换弹窗口 → **节奏可辨地不同**，符合 GDD「近距爆发、强项架势、弱点换弹窗口」定位 → AC1/AC3(v008) PASS。全部调参在 `.tres`。

### 4.6 冲刺无敌接线

`_sync_health_invulnerability()` 在状态未翻转时 early-return，**只在翻转时调 `set_invulnerable()`** → AC9(v007) PASS，未每帧无条件 set。

## 5. 真人 playtest 记录（来源：Codex 观察，架构师无法代跑）

v0.0.08 的强制前置项已执行。Codex 报告：

- Pulse 与 Scatter 手感差异明显。
- 0.6 部分回复后的二次破防难度合适。
- 2.0s 破防窗口足够贴身处决。
- 0.1s iframe 可用；0.15 / 0.20s 为后续调参候选。
- 平台不可达已修复。

**架构师标注**：这是 Phase A 累计的**第 1 次**真人验证（此前 0 次）。上述判断为单人单次主观观察，样本量不足以定案难度曲线，但已足够解除「战斗手感从未被人验证」这一 Gate #1 阻塞条件。

## 6. 架构师裁定：dash iframe 数值

Codex 提出 0.10 / 0.15 / 0.20s 三选并建议 0.15s（与 `dash_duration = 0.15` 对齐），未擅改。

**裁定：维持 0.10s，本阶段不改。** 理由：

1. Phase A **还没有任何会伤害玩家的真实敌人**（敌人 Phase B v0.0.09–12 才落地），当前唯一伤害源是 v0.0.07 的 TEMP DEBUG 伤害体。**在没有真实威胁的环境里调容错窗口，等于对着假数据调参。**
2. 0.10s 已被 v005 回归测试锁定，改动需同步动测试断言 —— 为一个无证据支撑的手感偏好去动回归护栏，不划算。
3. 正确的裁定时机是 **Phase B 三类敌人齐备后**（v0.0.12 Gate #2），届时有真实弹幕与扑咬可测。

**已登记**：dash iframe 数值复审 → **v0.0.12 Gate #2 议题**。Codex 未擅自修改该值，处理方式正确（§2 寻求确认）。

## 7. Issues Found

### Blockers
**无。**

### 非 blocker 观察（不阻塞，登记待办）

1. **`entities.yaml` 全表回填仍未做**（gate-v0.0.05 已登记，本次仍在）。
   `weapons.*`、`enemies.*` 大量占位 `0`，而 `.tres` 已有真实值（Scatter Breach 整把武器在注册表里完全不存在）。
   **归属**：Kimi（Data Steward）。**建议随 Phase C v0.0.13 GameState 派单执行**。
   当前不阻塞：运行时以 `.tres` 为准这一优先级已写入 CODEX.md §5 与注册表 DRIFT NOTICE。

2. **TEMP DEBUG 伤害体仍在 `Main.tscn`**（v0.0.07 引入，用于验证玩家可受伤）。
   按原交接单，v0.0.14 真危险物落地后删除。**已登记，勿遗忘。**

3. **`CombatComponentFinder` 的浅遍历**：见 §4.2，当前无证据要求优化，仅备案。

4. **真人 playtest 样本量 = 1**。建议 Phase B 敌人齐备后（v0.0.12）做第二次，届时才有意义评估难度曲线。

## 8. Verdict: **PASS**

Phase A（v0.0.05–08）四个版本全部交付，**遗留项清零，回归护栏未被动过，四版测试独立复现通过，零错零警告**。代码质量高于本阶段要求：组件正交、接口类型化、public 方法对下游友好、数据全部驱动。

**解锁**：MASTER-PLAN §4 并行轨道图 —— Gate #1 后四轨并行开放。

| 轨 | Agent | 起始版本 | 依赖满足情况 |
|---|---|---|---|
| α | Codex | v0.0.21 资产批 1 | ✅ 依赖 v0.0.08 已达成 |
| β | Qoder | v0.0.09 EnemyBrain FSM | ✅ 依赖 v0.0.05–06 已达成 |
| γ | Kimi | v0.0.13 GameState | ✅ 无硬依赖（玩家 HealthComponent 已于 v0.0.07 挂上） |
| δ | Codebuddy | v0.0.18 生产 HUD | ⚠️ 依赖 v0.0.13 GameState，**需等 γ 轨** |

**下一次架构师出场**：v0.0.12 Gate #2（Phase B 敌人边界），议题含 dash iframe 数值复审。
