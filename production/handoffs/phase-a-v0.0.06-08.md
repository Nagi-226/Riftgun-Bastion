# Handoff — Phase A 剩余版本 v0.0.06 / v0.0.07 / v0.0.08

- **From**: Claude Code (Opus 5, 架构师)
- **To**: Codex (GPT-5.6-sol, 首席玩法工程)
- **Date**: 2026-07-26
- **Baseline**: v0.0.05 自检 Gate PASS，commit `7271b9c`（记录：`production/gate-records/gate-v0.0.05.md`）
- **格式**: CODEX.md §14.7
- **终点**: v0.0.08 完成 → **架构师 Gate #1**（Claude Code 第 1 次正式出场，一次性审计整个 Phase A）

## 本批次的执行契约

- **三版串行，逐版自检 Gate，中途不需要架构师出场**（MASTER-PLAN §4 两层 Gate）。
  自检 Gate = `--import` + `--quit-after 120` 零错零警告 + 该版 AC 自验 + 交接单。
- **v0.0.06 已完整定稿，可直接开工**。v0.0.07 / v0.0.08 为**预发**：动工前用当版实际代码复核一次前提，
  与本文冲突则**报告冲突、不擅改规划**（CODEX.md §4）。
- **每版第一步仍是 Step 0 runtime 基线**，再写代码。
- 不得把后续版本内容提前塞进当前版本（反 Kitchen Sink）。
- 完成不自动跨版：v0.0.06→07→08 逐版自报；**v0.0.08 完成后停下，请求架构师 Gate #1**。

---
---

# Task: v0.0.06 — PostureComponent（SYS-013）

## Goal

敌人拥有第二条「架势」耐力条。持续命中令其递减，归零时进入**有时限、可被下游读取**的破防态；
破防结束后架势只部分回复，使持续压制在节奏上滚雪球。完成后 EnemyBrain（Qoder, SYS-020）、
Break-State FX（Codebuddy, SYS-035）、Execution（v0.0.07）可直接订阅，无需改数据层。

## Current Evidence

- **当前版本 / Gate**：v0.0.05，自检 Gate PASS，`7271b9c`。
- **已有可复用实现**：
  - `game/scripts/combat/health_component.gd` —— **本版组件的形状范本，请照抄其结构**：
    getter-only 公开属性 + 私有字段、`_ready()` 里 null 守卫 `push_error`、
    `.tres` 值拷入本地字段（不原地改 Resource）、单一 mutator 入口、组件绝不自毁。
  - `game/scripts/data/health_data.gd` —— `PostureData` 的形状范本。
  - `game/scripts/combat/projectile.gd:5` —— `posture_damage` 字段**已存在且已由 `configure()`
    从武器 `.tres` 填好**（`pulse_pistol.tres` = 8.0），目前无消费方。本版即消费它，**不要新增传参路径**。
  - `game/tests/v005_health_damage_test.gd` —— 本版测试的写法模板（真实 physics frame，非 mock）。
- **已知遗留（不在本版）**：遗留③ 类型化引用、遗留④ `reload_to_full()` → 均排 v0.0.08。

## 设计裁定（已由项目负责人于 2026-07-26 拍板，不需再确认）

事实源：`design/registry/entities.yaml` → `posture_system` 段（本版新增，已登记）。

| 规则 | 裁定 |
|---|---|
| 方向 | **从 `posture_max` 递减到 0** 触发破防（不是累加到满） |
| 适用对象 | **仅敌人**。玩家没有 posture（GDD：Enemies have health and posture） |
| 与 Health 的关系 | **完全正交，无代码依赖**。同一次命中分别作用于两个组件 |
| 破防中 | `is_broken == true` 供下游读；**组件只发信号，绝不改宿主移动**（signal up, call down） |
| **破防退出** | **部分回复**：`current = break_exit_refill_ratio × posture_max`（默认 0.6）。二次破防更快 → 奖励持续压制 |
| 雪球自限 | 停火后常规 regen 会把架势补回 max，不会永久劣化 |
| Boss 防连破 | **靠单独调高该实体 `.tres` 的 ratio 解决，不加代码分支** |
| 破防中再吃架势伤害 | **拒绝**（`apply_posture_damage()` 返回 `false`），不重复发 `broken` |

## Scope

### Files allowed

**新增**

| 路径 | 内容 |
|---|---|
| `game/scripts/data/posture_data.gd` | `class_name PostureData extends Resource` |
| `game/scripts/combat/posture_component.gd` | `class_name PostureComponent extends Node` |
| `game/data/enemies/test_dummy_posture.tres` | `posture_max = 16.0`，其余取默认 |
| `game/data/enemies/posture_dummy_health.tres` | `max_hp = 240.0`, `starting_hp = 240.0` |
| `game/data/enemies/posture_dummy_posture.tres` | `posture_max = 24.0`，其余取默认 |
| `game/scenes/enemies/PostureDummy.tscn` | 耐打假人（层 5，蓝紫色以区别红色 TestDummy） |
| `game/scripts/enemies/posture_dummy.gd` | 宿主脚本，形状照抄 `test_dummy.gd` |
| `game/tests/v006_posture_break_test.gd` | 本版端到端测试 |

**修改**

| 路径 | 改动 |
|---|---|
| `game/scenes/enemies/TestDummy.tscn` | 挂 `PostureComponent` 子节点（**节点名必须恰为 `PostureComponent`**） |
| `game/scripts/enemies/test_dummy.gd` | DEBUG 文本追加架势行 |
| `game/scripts/combat/projectile.gd` | `_on_body_entered` 追加架势伤害施加 |
| `game/scenes/rooms/Main.tscn` | 放置 PostureDummy + 顶部说明更新为 v0.0.06 测试指引 |
| `design/registry/entities.yaml` | **不动**（架构师已登记完毕） |

### Must preserve

1. **`game/tests/v005_health_damage_test.gd` 一行不改，且必须仍然 PASS。**
   这是本版的回归护栏。若不得不改，先停下报告冲突。
2. `health_component.gd` / `health_data.gd` **不动**。Posture 与 Health 正交。
3. `test_dummy_health.tres` 保持 36/36（改动会打破 v0.0.05 测试）。
4. 组件不 `queue_free()` 自身或宿主；不读写宿主 `velocity` / `position` / 任何移动状态。
5. `WeaponData` / `configure()` 的现有签名不变。

### Explicitly out of scope

- Execution、近战打断、冲刺无敌接线 → **v0.0.07**
- Scatter Breach、武器切换、类型化引用清理、`reload_to_full()` → **v0.0.08**
- 生产级破防辉光 / 顿帧 / 震屏 → **Codebuddy v0.0.28**。本版只允许 **DEBUG 级**表现
  （假人 `Polygon2D.color` 换色 + DEBUG 文本），且必须标注 DEBUG。
- 敌人行为对破防的反应（减速等）→ **Qoder v0.0.09 EnemyBrain**。本版只暴露信号。
- 玩家 posture → **永不实现**（GDD 裁定）。

## 接口契约（下游依赖此形状，签名需严格遵守）

```gdscript
# game/scripts/data/posture_data.gd
extends Resource
class_name PostureData

@export var posture_max: float = 24.0
@export var break_duration_sec: float = 2.0
@export_range(0.0, 1.0, 0.05) var break_exit_refill_ratio: float = 0.6
@export var regen_delay_sec: float = 1.5
@export var regen_rate_per_sec: float = 6.0
```

```gdscript
# game/scripts/combat/posture_component.gd
extends Node
class_name PostureComponent

signal posture_changed(current: float, maximum: float)
signal broken                # 进入破防态
signal break_recovered       # 破防计时结束、已回复

@export var posture_data: PostureData

# 全部 getter-only,外部改动必须经 apply_posture_damage()
var current_posture: float
var max_posture: float
var is_broken: bool
var break_time_remaining: float    # 供 Codebuddy 的破防倒计时条 (SYS-030/035)

func apply_posture_damage(amount: float) -> bool
```

**行为细则**

- `_ready()`：`posture_data == null` → `push_error` 并 return（照抄 HealthComponent）。
  `_max = maxf(posture_data.posture_max, 0.0)`；`_current = _max`；发一次 `posture_changed`。
- `apply_posture_damage(amount)`：
  `amount <= 0.0` 或 `_is_broken` → 返回 `false`，无副作用。
  否则递减并 clamp 到 0、重置 regen 延迟计时、发 `posture_changed`、返回 `true`；
  归零则 `_is_broken = true`、`_break_remaining = break_duration_sec`、发 `broken`（**每次破防恰好一次**）。
- `_physics_process(delta)`（用 physics 而非 idle，与 60 tick 战斗时序一致）：
  - 破防中：递减 `_break_remaining`；≤0 时 `_is_broken = false`、
    `_current = break_exit_refill_ratio * _max`、发 `posture_changed`、发 `break_recovered`。
  - 非破防：递减 regen 延迟；延迟耗尽后按 `regen_rate_per_sec` 回复并 clamp 到 `_max`，值变则发 `posture_changed`。
- **空转优化（明确要求）**：无事可做时（未破防 且 架势已满）调 `set_physics_process(false)`；
  `apply_posture_damage()` 里重新 `set_physics_process(true)`。
  理由：v0.1.0 单房 6+ 敌人，避免满编组件每帧空跑；也顺带消除满架势时的 `posture_changed` 信号刷屏。

**`projectile.gd` 改动形状**（与 health 完全对称，不引入新分支层级）：

```gdscript
func _on_body_entered(body: Node) -> void:
	var health_component := body.get_node_or_null(^"HealthComponent") as HealthComponent
	if health_component != null:
		health_component.apply_damage(damage)
	var posture_component := body.get_node_or_null(^"PostureComponent") as PostureComponent
	if posture_component != null:
		posture_component.apply_posture_damage(posture_damage)
	queue_free()
```

> ⚠️ 架构师备注：这使「按节点名字符串找组件」的耦合点从 1 处变 2 处。**本版接受**（保持与既有模式一致
> 优先于提前抽象），但已登记进 v0.0.08 遗留③清理范围。**不要在本版顺手重构它**（CODEX.md §8 谨慎重构）。

## Acceptance Criteria

1. 5 个调参值**全部**来自 `.tres`；`posture_component.gd` 内无硬编码调参数字。
2. Pulse Pistol 命中使架势减少 `WeaponData.posture_damage`（= 8.0），值取自 `.tres` 而非常量。
3. 架势归零 → `is_broken == true`，`broken` 信号**恰好发一次**。
4. 破防中 `apply_posture_damage()` 返回 `false`、架势保持 0、**不重复发 `broken`**。
5. 经过 `break_duration_sec` → `is_broken == false`，发 `break_recovered`，
   且 `current_posture == break_exit_refill_ratio * max_posture`（0.6 × 24 = 14.4）。
6. **雪球可验证**：PostureDummy 首次破防需 3 发，恢复后第二次破防只需 2 发。
7. 静置超过 `regen_delay_sec` 后架势按 `regen_rate_per_sec` 回复，封顶 `max_posture` 不溢出；
   满架势后 `_physics_process` 关闭且不再发 `posture_changed`。
8. `PostureComponent` 全文无 `queue_free()`；不引用宿主的 velocity / position / 移动状态。
9. `break_time_remaining` 在破防中单调递减且可外部读取。
10. `HealthComponent` 与 `v005_health_damage_test.gd` **未被修改**，v0.0.05 测试仍 PASS。
11. TestDummy 上「破防先于死亡」可观测：第 2 发破防，第 3 发击杀。

## Verification

- **Step 0（强制，写码前）**：`--version` / `--import` / `--quit-after 120`，零 ERROR / WARNING。
- **Targeted test**：新增 `game/tests/v006_posture_break_test.gd`。
  **TDD**：先跑到 exit 1 并确认失败原因是缺 `PostureComponent` / `PostureData` / 假人资源，再实现。
  覆盖 AC 1–9。破防与 regen 计时用真实 `physics_frame` 推进（照抄 v005 的 `_wait_physics_frames`）。
- **回归**：原样重跑 `v005_health_damage_test.gd` → 必须 PASS。
- **Godot headless smoke**：`--import` + `--quit-after 120`，零 ERROR / WARNING。
- **Manual play path**（写进 Main.tscn 顶部说明）：
  1. 对红色 TestDummy 连开 2 发 → 变破防色 + DEBUG 架势 0 → 第 3 发击杀。
  2. 对蓝紫 PostureDummy 开 3 发 → 破防 → **停火**，观察 2 秒后恢复、架势跳到 14.4。
  3. 立刻再开 2 发 → **只需 2 发即再次破防**（雪球）。
  4. 破防后停火 ~3 秒 → 架势回满 24 → 再次破防重新需要 3 发（雪球自限）。

## Assets / UI

- **无美术资产需求**。假人用 `Polygon2D` 灰盒；PostureDummy 用蓝紫色以在灰盒中区别红色 TestDummy。
- **DEBUG UI**：假人上方文本追加 `DEBUG POSTURE: 14 / 24`（破防时显示 `BROKEN 1.4s`）。
  必须标 DEBUG，不得宣称为最终设计。

### 交给 Codebuddy / Qoder 的接口清单（写进交接单）

| 消费方 | 系统 | 依赖 |
|---|---|---|
| Qoder | SYS-020 EnemyBrain | `broken` / `break_recovered` 信号；`is_broken` 只读。**敌人减速由 Brain 实现，不由组件实现** |
| Codebuddy | SYS-035 Break-State FX | `broken` / `break_recovered` 触发辉光进出；`break_time_remaining` 驱动倒计时 |
| Codebuddy | SYS-030 HUD | `posture_changed(current, maximum)` 直接绑架势条 |
| Codex | SYS-014 Execution (v0.0.07) | `is_broken` 作为可处决前提；`break_recovered` 作为处决窗口关闭 |

## Handoff

按 CODEX.md §12 模板提交，Gameplay / Temporary UI / Gate Request 三段分列。
自检 Gate PASS 后**直接开 v0.0.07**，不等架构师。

---
---

# Task: v0.0.07 — Execution + 近身打断 + 冲刺无敌接线（SYS-014 / SYS-015）

> **预发状态**：动工前用 v0.0.06 实际交付复核前提；冲突则报告，不擅改。

## Goal

破防的敌人可被近身处决，处决给出资源回报，形成「压制 → 破防 → 贴身处决 → 拿资源继续进攻」的核心闭环。
同时把已存在但未接线的 `PlayerController.is_dash_invulnerable()` 接入实际受伤判定。

## Current Evidence（动工时复核）

- `PlayerController.is_dash_invulnerable()` 自 v0.0.3 起存在，**至今无消费方**（gate-v0.0.4 已记录）。
- `HealthComponent.set_invulnerable()` 自 v0.0.05 起存在，**至今无消费方**（gate-v0.0.05 偏差 #2 已记录）。
- **玩家目前没有 HealthComponent**，且尚无任何能伤害玩家的实体（敌人从 v0.0.09 才有）。
  → 本版需给 Player 挂 `HealthComponent` + 一个明确标注的 **DEBUG 伤害体**才能手动验证。
- `WeaponController.reload_to_full()` 存在但无调用路径 = 遗留④，**排 v0.0.08，本版不要顺手接**。

## Scope

- **Execution**：新输入 `execute`；触发条件 = 目标 `is_broken == true` **且** 在处决距离内。
  处决即时结算（本版无处决动画，灰盒瞬发），给予奖励，并使目标死亡。
- **奖励**：**弹药回复**（部分，数值走 `.tres`）。
  ⚠️ GDD 写的是「small ammo **or shield**」，但本项目**没有护盾系统**。
  本版只做弹药，**不得自行发明护盾系统**（反 Kitchen Sink）；护盾需求若成立由架构师在 Gate #1 裁定。
  弹药回复用新的部分回复路径，**不要复用 `reload_to_full()`**（那是遗留④，属 v0.0.08）。
- **近身打断（SYS-015）**：短距近战，主要产出**架势伤害**（远高于枪械单发），生命伤害低或为 0。
  用途是紧急起手破防，不是伤害手段。数值走 `.tres`。
- **冲刺无敌接线**：Player 挂 `HealthComponent`；`is_dash_invulnerable()` 的状态驱动
  `HealthComponent.set_invulnerable()`。**避免每帧无条件 set**，只在状态翻转时调用。
- **DEBUG 伤害体**：`Main.tscn` 内一个明确标注 TEMP 的 `Area2D` 伤害区，用于验证玩家可受伤 +
  冲刺穿越时免伤。v0.0.14 真危险物落地后删除。

### Out of scope
Scatter Breach / 武器切换 / 类型化引用清理 / `reload_to_full()`（全部 v0.0.08）；
处决动画与 FX（Codebuddy v0.0.28）；敌人对处决的反应（Qoder v0.0.09+）。

## Acceptance Criteria

1. 未破防的敌人**不可**被处决（输入无效果，不误伤、不误给奖励）。
2. 破防敌人在处决距离内可被处决；超距则不可。
3. 处决使目标死亡，走的是既有 `HealthComponent.died` → 宿主自毁路径，**不新开销毁路径**。
4. 处决给出弹药回复，数值来自 `.tres`；弹药封顶 `max_ammo` 不溢出。
5. 处决窗口随 `break_recovered` 关闭（恢复后不再可处决）。
6. 近战打断的架势伤害显著高于 Pulse Pistol 单发，可在**未破防**敌人身上直接推进破防。
7. Player 拥有 `HealthComponent`，可被 DEBUG 伤害体扣血。
8. 冲刺 iframe 期间玩家不受 DEBUG 伤害体伤害；冲刺结束后恢复可受伤。
9. `set_invulnerable()` 只在状态翻转时调用，不每帧调。
10. v0.0.05 与 v0.0.06 测试**均未修改且仍 PASS**。

## Verification

Step 0 基线 → 新增 `game/tests/v007_execution_test.gd`（TDD 先失败）→ 回归 v005 + v006 →
`--import` + `--quit-after 120` 零错零警告 → 手动路径：打破防 → 贴身处决 → 看弹药回复 → 冲刺穿 DEBUG 伤害体不掉血。

---
---

# Task: v0.0.08 — Scatter Breach + 武器切换 + 遗留③④清理 → 架构师 Gate #1

> **预发状态**：动工前复核前提。**本版是 Phase A 终点，完成后停下请求架构师 Gate #1。**

## Goal

第二把节奏截然不同的武器落地，玩家可切换；同时清掉 v0.0.4 遗留的两项技术债，让 Phase A 以干净的
类型化接口交给 Phase B 的 Qoder（敌人）与 Phase D 的 Codebuddy（HUD）。

## Scope

### 1. Scatter Breach（SYS-011 扩展）

GDD 定位：近距爆发霰弹，**强项是架势伤害与人群控制**，弱点是换弹/冷却窗口。

- 单发发射多枚弹丸，锥形散布；数值（pellet 数、锥角、单丸伤害、单丸架势伤害、换弹时长）全部走 `.tres`。
- **必须与 Pulse Pistol 节奏可辨地不同**：近距高架势输出 vs 中远距稳定输出。
- `WeaponData` 若需扩字段，优先扩展现有 Resource，**不新建平行武器数据类**（CODEX.md §4 复用现有）。
  若判断必须新建，先报告理由再动。

### 2. 武器切换（SYS-010 扩展）

新输入切换两把武器；弹药各自独立记账；切换不得绕过 `fire_interval` 冷却实现连发。

### 3. 遗留③ 类型化引用清理（**范围已扩写，注意**）

原登记的两处：

- `player.get("facing_direction")`（`weapon_controller.gd`）
- `DebugHUD` 里 `_weapon_controller.get("weapon_data")`

**gate-v0.0.05 新增登记的第三处**：

- `projectile.gd` 的 `body.get_node_or_null(^"HealthComponent")` /
  `get_node_or_null(^"PostureComponent")` —— 按**节点名字符串**找组件，
  要求每个可受伤实体的子节点名字精确匹配，属同类「字符串掩盖依赖」。
  v0.0.06 后是 2 处。清理方向由 Codex 依 Godot 4.6 惯例选（group / 显式受伤接口 / 类型化导出引用均可），
  **但必须先做引用扫描与影响分析**（CODEX.md §8），并说明所选方案���理由。

清理**必须**：先全局扫引用 → 先有覆盖该路径的失败测试 → 再改 → 回归全部既有测试。
**禁止**为「清理」删除任何现有行为。

### 4. 遗留④ `reload_to_full()`

Scatter Breach 的换弹是它的天然调用路径。二选一并说明：
**(a)** 接入 Scatter Breach 换弹流程；**(b)** 有证据地明确延期并登记到具体版本。
**禁止为图省事直接删除**（MASTER-PLAN 遗留④原文）。

## Acceptance Criteria

1. 两把武器节奏可辨不同：Scatter Breach 近距架势输出显著更高、有可感知的换弹/冷却窗口。
2. 霰弹全部调参来自 `.tres`；散布可复现（若用随机，随机源可控/可测）。
3. 武器切换后弹药各自独立，切换不能被用来绕过射速冷却。
4. **字符串属性访问与字符串节点名查找在玩法路径中全部消除**，替换方案有引用扫描与理由说明。
5. `reload_to_full()` 有真实调用路径，或有明确的延期登记（含目标版本）。
6. v0.0.05 / v0.0.06 / v0.0.07 测试**全部未修改且仍 PASS**。
7. `--import` + `--quit-after 120` 零 ERROR / WARNING。

## Verification

Step 0 → 新增 `v008_scatter_breach_test.gd`（TDD）→ **全量回归 v005–v007** →
headless 冒烟 → **手动 playtest**（本版必须做，见下）。

## ⚠️ 本版额外要求：真人 playtest（Gate #1 前置）

v0.0.05–07 均未做真人手感验证。Phase A 交付的是**战斗手感本身**，
自动化测试无法判断「压制 → 破防 → 处决」的节奏是否成立。

Gate #1 需要一份**真人游玩观察记录**（不是自动化结果），至少覆盖：

- 两把武器的手感差异是否可感知。
- 破防雪球（0.6 回复比例）在实际操作中是偏易还是偏难。
- 处决距离与破防时长（2.0s）是否够玩家反应并贴身。
- 冲刺 iframe 时长（0.1s）在实战中是否够用。

**这不是可选项**。若无法执行真人 playtest，明确报告为环境阻塞（CODEX.md §8），不得以自动化结果替代。

## Handoff — Gate #1 请求

v0.0.08 自检 Gate 通过后**停止推进**，提交交接单并请求 **架构师 Gate #1**。
Gate #1 的审计范围是**整个 Phase A（v0.0.05–08）**：跨版本 diff、组件间耦合、
冗余与错误抽象、性能、设计一致性，以及供 Phase B/D 消费的接口是否稳定。
按 MASTER-PLAN §5.1 微调 #2，架构师将在**同一次出场内**产出 Gate 结论 + Phase B（v0.0.09–12）交接单。
