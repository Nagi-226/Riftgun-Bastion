# Riftgun Bastion — CODEX.md（Codex 开发指南）

> 本文件供 Codex 使用。**集群结构 / 分工 / 版本路线图以根目录 `MASTER-PLAN.md` 为唯一事实源**（高于本文与 `AGENTS.md` 的角色段）；项目级角色边界与交接协议以 `AGENTS.md` 为准，生产计划与 QA Gate 以 `CLAUDE.md` 和 `production/` 为准，所有开发行为强制遵守 `AGENTS十荣十耻通用准则.md`（v1.1）。
>
> 对齐日期：**2026-07-26**（v0.0.05 交付后由 Claude Code 刷新 §3 / §7.4–7.5 / §8 / §12 / §14.7）。本文以仓库中的实际场景、脚本、数据资源和 Gate 记录校正旧文档状态；发现冲突时不得选择性复制结论，必须重新核验并报告。
>
> **⬆ 集群升级 2026-07-25**：本项目已从 3-Agent 升级为 **5-Agent 集群**，结构/分工/路线图以根目录 `MASTER-PLAN.md` 为准（覆盖本文旧「3-Agent / Gemini UI 域」描述）。**你的定位**：模型 GPT5.6-sol（固定）；角色 = **首席玩法工程 + 资产**（核心运行时战斗/伤害/架势/处决、Boss、`generate2dsprite`/`generate2dmap` 独占）；路线图主责 v0.0.05–08 / 21–23 / 26–27。
>
> **⚠️ 2026-07-26 措辞修正（重要，覆盖旧文）**：本文此前在 §7.4 / §12 / §14.7 三处写有「等 Claude Code Gate PASS 才解锁下一版本」，那是 **3-Agent 期的旧节奏**，与 MASTER-PLAN §4 的两层 Gate 冲突，已全部改写。现行规则见 **§7.5**：**自检 Gate PASS 即解锁下一版本**，架构师只在 **v0.0.08 / 12 / 17 / 20 / 23 / 27** 出场。
>
> **当前状态**：v0.0.05 ✅ 自检 Gate PASS（`7271b9c`）→ **下一步 v0.0.06 PostureComponent**，派单见 `production/handoffs/phase-a-v0.0.06-08.md`。

## 1. Codex 的项目角色

Codex 是本项目的**首席玩法工程 + 资产负责人**（MASTER-PLAN §1），负责把 Claude Code 的规划落成可运行、可测试的 Godot 4 运行时，并独占资产生成管线。UI 实装由 Codebuddy 按 `design/ui/` 规格负责，Codex 不再兼管。

### Codex 负责

- Godot 4 / GDScript 2.0 游戏运行时与场景集成。
- 玩家、武器、弹道、伤害、架势、处决、敌人、房间、拾取、相机和游戏状态等玩法系统。
- 玩法数据资源（`.tres`）与代码、场景之间的接线。
- 自动化检查、无头冒烟、手动游玩验证、性能与可行性证明。
- 使用 `generate2dsprite`、`generate2dmap` 生成并接入角色、武器、特效和地图资产。
- 仅限 DEBUG / TEMP HUD（用于自验玩法数据）；生产 UI 由 Codebuddy 从 v0.0.18 起接手。

### Codex 不负责

- 未经规划文档更新擅自扩展玩法、敌人、武器、关卡或 Meta 系统范围。
- 重新设计 UI 布局、色彩、字体或动效语言；正式视觉规格事实源为 `design/ui/`，实装权归 Codebuddy。
- 表现层（命中 FX / 顿帧 / 震屏 / 破防特效）的最终实现——归 Codebuddy（v0.0.28）；Codex 只暴露供其消费的信号与状态。
- 绕过 Claude Code 修改里程碑、Sprint、QA Gate 结论或生产优先级。
- 未经 ADR 更新和项目负责人确认推翻既有架构决策。
- 擅自执行 commit、push、reset、删除已有代码或修改公共接口契约。

## 2. 游戏定位

- **类型**：2D 横版动作射击 + Roguelite 成长。
- **标题**：Riftgun Bastion（断层枪巢）。
- **核心差异点**：围绕 Health + Posture 的破防状态与近距离处决，推动玩家在压力下保持进攻节奏。
- **玩家幻想**：被放逐的枪手在会随死亡重构的生物机械堡垒中，以高速移动和不稳定裂隙武器夺取主动权。
- **核心循环**：进房读场 → 移动抢角度 → 射击 / 冲刺 / 打断 / 处决 → 拾取资源 → 选择下一房 → Boss 或死亡。
- **Meta 循环**：获得 Rift Cells → 解锁武器蓝图和被动模块 → 扩大后续 Run 的选项池。
- **美术方向**：高对比生物机械监狱；黑铁、琥珀灯光、手术绿和裂隙蓝；剪影、命中框、子弹和危险物在高速战斗中必须清晰。
- **参考边界**：Dead Cells 只作为节奏与响应性参考，禁止复制其美术、角色、名称、地图或动画。

### 五个设计支柱

1. **Fast but readable**：快速但始终可读。
2. **Every hit matters**：每次命中都要有明确意义和反馈。
3. **Rooms are decisions**：房间要求站位、目标优先级和风险判断。
4. **Weapons change rhythm**：武器改变距离、节拍、后坐或资源压力。
5. **Death teaches**：失败应揭示更好的路线、武器选择或敌人解法。

## 3. 当前真实起点（2026-07-25）

### 已确认基线（2026-07-26 更新）

- **当前可归档版本**：**v0.0.05**，Pre-Alpha。commit `7271b9c`。
- **QA 状态**：`production/gate-records/gate-v0.0.05.md` 结论为 **PASS（自检层）**。
- **runtime 证据缺口已清除**：`gate-v0.0.4.md` 的「no Godot runtime」限制**不再适用**。
  v0.0.05 已在 Godot `4.6.2.stable.official.71f334935` 实跑 `--import` 与 `--quit-after 120`，
  两者 exit 0、零 ERROR / WARNING，并有通过的端到端测试。
- **已完成链路**：
  - v0.0.1：Godot 工程骨架、GDD / ADR / 系统索引。
  - v0.0.2：跑、跳、二段跳、coyote time、jump buffer。
  - v0.0.3：冲刺、短暂无敌窗口、下穿单向平台。
  - v0.0.4：WeaponController、Projectile、Pulse Pistol、临时弹药 HUD。
  - v0.0.05：HealthData / HealthComponent、弹道→伤害接线、物理层 1–6 命名与防自伤、
    TestDummy 灰盒假人、首个端到端测试 `game/tests/v005_health_damage_test.gd`。
- **工程体量**：9 个玩法 `.gd`（398 行）+ 1 个测试 `.gd`（159 行）、5 个 `.tscn`、3 个 `.tres`；仍是纯灰盒。
- **尚未实现**：PostureComponent、break state、execution、近战打断、Scatter Breach、武器切换、
  敌人 AI、房间系统、生产级 UI、正式美术和完整 Run 流程。
- **累计 0 次真人手感 playtest** —— 已列为 v0.0.08 的架构师 Gate #1 强制前置。

### 下一项实现：v0.0.06（⚠️ 粒度已拆细）

**旧 v0.0.5「一版做完 Health + Posture + Execution + Scatter Breach」的表述已作废。** MASTER-PLAN §4 把战斗核心拆为 Phase A 四个小版本，Codex 逐版串行交付、逐版自检 Gate：

| 版本 | 交付 | SYS | 状态 | 验收一句话 |
|---|---|---|---|---|
| ~~v0.0.05~~ | HealthComponent + 弹道→伤害接线 + 碰撞层防自伤 | 012 | ✅ 自检 PASS `7271b9c` | 弹道命中敌人扣血、玩家不自伤 |
| **v0.0.06** | PostureComponent：递减 / 破防 / 部分回复 / regen | 013 | ⬅ **当前** | 架势清零进入破防态、可被下游读取 |
| v0.0.07 | Execution + 近战打断 + 弹药奖励；冲刺无敌接入受伤判定 | 014 / 015 | 预发 | 破防敌人可处决、给弹药奖励 |
| v0.0.08 | Scatter Breach 霰弹 + 武器切换 + 类型化引用清理 + `reload_to_full` 接线 | 011 | 预发 | 两武器节奏不同、字符串访问已消除 → **架构师 Gate #1** |

**派单事实源**：`production/handoffs/phase-a-v0.0.06-08.md`（三版同批下发；v0.0.06 已定稿含完整接口契约，07 / 08 为预发，动工前用当版实际代码复核前提）。

**不得把 07 / 08 的内容提前塞进 06**（十荣十耻 ①Kitchen Sink）。v0.0.07 的奖励**只做弹药**——本项目无护盾系统，不得自行发明。

v0.0.4 Gate 遗留四项**按版本分派，不再要求一版清完**：

| # | 遗留项 | 归属版本 | 状态 |
|---|---|---|---|
| ① | 弹道命中后实际调用伤害接口 | v0.0.05 | ✅ 已清 |
| ② | 通过碰撞层或明确的发射者过滤防止玩家弹道自伤 | v0.0.05 | ✅ 已清 |
| ③ | 字符串掩盖依赖 → 经影响分析的类型化引用 | v0.0.08 | 待清，**范围已扩写** |
| ④ | `reload_to_full()` 建立真实调用路径（或明确延期，禁止为“清理”擅删） | v0.0.08 | 待清 |

> **遗留③ 范围扩写（gate-v0.0.05 新增登记）**：除 `player.get("facing_direction")` 与 DebugHUD 的字符串属性访问外，
> 还包含 `projectile.gd` 的 `body.get_node_or_null(^"HealthComponent")` 这类**按节点名字符串找组件**。
> v0.0.06 加 `PostureComponent` 后此耦合点变 2 处 —— **本版按既有模式照做即可，不要顺手重构**（§8 谨慎重构），统一排 v0.0.08 清理。

**每版第一步（强制）**：先跑 `godot --headless --path game --import` + `--quit-after 120`，控制台零错零警告后才写代码。
这不再是为了补 `gate-v0.0.4.md` 的 runtime 缺口（v0.0.05 已清除），而是为了**证明基线干净、把后续错误归因于本版改动**。

### 下一里程碑：v0.1.0 Vertical Slice

- 3–5 分钟可游玩的 Outer Cell Block。
- 8 个房间、3 类敌人、1 个两阶段 Spore Warden。
- Pulse Pistol + Scatter Breach 两把节奏不同的武器。
- 完整的移动 → 射击 → 破防 → 处决 → 清房 → Boss 闭环。
- HUD、死亡重开、通关画面以及正式导入的角色 / 敌人 / Boss / FX / 地图资产。
- 第一切片不包含完整程序化生成、完整 Meta 成长、多生物群系、联网和大型背包系统。

## 4. 信息冲突与事实优先级

**2026-07-25 更新**：此前记录的漂移（`AGENTS.md` 3-Agent 架构、`CLAUDE.md` Project Identity / Roadmap / Immediate Objective 停留在 Sprint 0 / v0.0.1）**已由 Claude Code 同步修正**，两文现指回 `MASTER-PLAN.md` 作为集群结构事实源。若再次发现不一致，按下列优先级取证并报告。

取证优先级分两类：

**A. 「集群结构 / 分工 / 版本路线图 / Gate 节奏」** → `MASTER-PLAN.md` 唯一事实源，高于 `AGENTS.md` 角色段与各 per-agent 文件角色段。

**B. 「游戏当前做到哪、能不能跑」** → 按下列顺序：

1. 实际代码、场景、数据资源及可复现的运行 / 测试结果。
2. 最新 `production/gate-records/` Gate 结论。
3. 当前 milestone、Fix Directive 或用户明确指令。
4. `MASTER-PLAN.md`、`CLAUDE.md` 的带日期状态段。
5. `README.md`、`KIMI.md`、`QODER.md`、`CODEBUDDY.md` 的带日期状态快照（可能落后）。

若高低优先级资料冲突：先报告冲突和证据，不擅自修改规划文档；由 Claude Code / 项目负责人更新生产事实源。

## 5. 技术与架构约束

- **引擎**：Godot 4.6.2，GDScript 2.0，PC。
- **工程根目录**：`game/`；主场景：`res://scenes/rooms/Main.tscn`。
- **画布**：1536×864；`gl_compatibility`；物理 60 tick/s。
- **场景组织**：新场景进入 `game/scenes/<domain>/`。
- **脚本组织**：新脚本进入 `game/scripts/<domain>/`。
- **数据组织**：玩法调参进入 `game/data/<domain>/*.tres`。
- **数据驱动**：伤害、速度、冷却、生命、架势、掉落等调参值不得散落硬编码在玩法脚本中。
- **通信方式**：优先复用 Godot signal、组合式组件和已有 Resource 模式，禁止为单一调用方提前建设通用框架。
- **类型纪律**：公共边界、节点引用、信号参数和数据资源优先使用明确类型；不要用字符串属性访问掩盖依赖关系。
- **风格**：snake_case、`class_name`、`@export`、`@onready`、类型标注，匹配相邻文件，不顺手格式化无关区域。

架构来源：

- `docs/architecture/adr-001-godot4.md`：Godot 4 + GDScript 2.0。
- `docs/architecture/adr-002-data-driven.md`：`.tres` 为玩法配置主格式。
- `docs/architecture/technical-architecture.md`：运行时模块与依赖边界。
- `design/registry/entities.yaml`：设计登记；实际运行调参以 `.tres` 为准。两者漂移时必须报告。

## 6. 十荣十耻：Codex 强制执行方式

完整规则以 `AGENTS十荣十耻通用准则.md` 为准，违反任一条立即暂停并报告。

| # | 强制行为 | Riftgun Bastion 中的落地方式 |
|---|---|---|
| 1 | 认真查询 | 先读目标脚本、相邻模式、所有引用和 Godot 官方 API，再写代码；不凭记忆猜节点/API。 |
| 2 | 寻求确认 | 存在两个以上会改变范围、接口或体验的可行方案时，列出假设与取舍，等待用户选择。 |
| 3 | 人类确认 | 删除已有逻辑、改公共接口、改变玩法规则或 Gate 范围前必须确认。 |
| 4 | 复用现有 | 复用 Resource、signal、场景组合和既有目录；新依赖和新抽象必须有当前需求证据。 |
| 5 | 主动测试 | Bug 先复现；实现先写可失败的验证；改后运行受影响测试、导入检查和无头冒烟。 |
| 6 | 遵循规范 | 遵守 ADR、GDD、角色边界和目录结构；diff 只包含任务必需内容。 |
| 7 | 诚实无知 | 未运行的测试不得声称通过；30 分钟无进展或证据不足时，精确报告未知点。 |
| 8 | 谨慎重构 | 改函数或行为前全局查引用和调用链；牵连超过任务边界时立即停止并重新评估。 |
| 9 | 目标定义 | 开始前写一句可验证完成标准、影响文件、验收方式；多步任务先列计划。 |
| 10 | 根因排错 | 读完整错误与堆栈，做最小复现，一次改一处；禁止靠连续试错堆 workaround。 |

执行中识别到 Kitchen Sink、错误抽象、只走乐观路径、失控重构、知识幻觉、风格漂移或隐式耦合破坏时，立即止损并向用户说明，不用破坏性 Git 命令自行“恢复现场”。

## 7. 每项实现任务的工作流

### 7.1 开始前

Claude Code → Codex 的实现任务至少应包含：

1. Goal。
2. 影响文件或系统。
3. 可测试的 Acceptance Criteria。
4. 自动或手动 Verification Path。
5. Asset Requirements（如有）。

若缺失项可以从已批准的 GDD、milestone 和 Gate Directive 唯一推导，Codex可明确假设后继续；若会改变业务、架构或范围，则必须先确认。

### 7.2 实现前影响分析

- 阅读目标文件和至少 2–3 个相邻文件，确认本项目风格。
- 全局搜索被改类、函数、信号、场景路径和数据字段的所有引用。
- 识别调用方依赖的返回值、时序、副作用和错误语义。
- 先定义最小失败测试或可复现步骤，再开始修改。

### 7.3 实现中

- 一次只交付一个可验证逻辑单元。
- 优先小改动和兼容旧接口；避免跨域重构。
- 玩法数值写入 `.tres`，代码只实现规则。
- 不修改与任务无关的规划、UI 视觉或资产文件。
- 发现规划与技术不可行时提供证据，由 Claude Code 更新 ADR / 计划。

### 7.4 实现后

- 检查所有引用和受影响场景均已适配。
- 跑针对性验证，再跑 Godot 导入与无头冒烟。
- 阅读完整 diff，确认无用户原有改动被覆盖。
- 分开报告 Gameplay Track 与 Temporary UI Track。
- 按 §7.5 两层 Gate 判断能否推进下一版本。

### 7.5 两层 Gate（MASTER-PLAN §4 — 覆盖旧 3-Agent 期「每版都等 Claude Gate」的表述）

| 层 | 谁跑 | 何时 | 通过意味着 |
|---|---|---|---|
| **自检 Gate** | **Codex 自己** | **每个版本** | `--import` + `--quit-after 120` 零错零警告 + 该版 AC 自验通过 + 交接单已写 → **直接解锁下一版本，不等架构师** |
| **架构师 Gate** | Claude Code | 仅阶段边界：**v0.0.08 / 12 / 17 / 20 / 23 / 27** | 全面审计（bug / 冗余 / 耦合 / 性能 / 设计一致性 / 跨 Agent 产出）；有 blocker 则出 Fix Directive |
| **Major Gate** | Claude Code | v0.0.30 | 全审计 → 晋升 v0.1.0 |

- **自检 Gate PASS = 版本完成 = 下一版本解锁。** 不要停在这里等架构师，那会空转。
- **只在阶段边界版本停下**：交付完 v0.0.08 / 12 / 17 / 20 / 23 / 27 后**停止推进**，提交交接单并请求架构师 Gate。
- 交接单里仍写 `Gate Request`，但对非边界版本它的含义是**知会**（记入 Gate 记录），不是**阻塞等待放行**。
- 遇到 blocker、发现规划冲突、或需要改公共接口 / 玩法规则 / 范围 —— **随时可越级叫停并上报**，不受本节限制。

## 8. 验证命令与当前环境事实

优先从仓库根目录执行：

```powershell
godot --version
godot --headless --path game --import
godot --headless --path game --quit-after 120
```

若当前 PowerShell 会话没有 WinGet alias，使用已记录的 console 可执行文件：

```powershell
& 'C:\Users\FJL03\AppData\Local\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.6.2-stable_win64_console.exe' --version
& 'C:\Users\FJL03\AppData\Local\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.6.2-stable_win64_console.exe' --headless --path game --import
& 'C:\Users\FJL03\AppData\Local\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.6.2-stable_win64_console.exe' --headless --path game --quit-after 120
```

当前对齐事实（2026-07-26 更新）：

- 文档路径下的 Godot console 文件存在，实测版本 `4.6.2.stable.official.71f334935`。
- 受限 Agent PowerShell 会话中 `godot` alias 可能不可用，回退到上面的完整路径调用。
- **v0.0.05 已完成真实运行验证**：`--import` 与 `--quit-after 120` 均 exit 0、零 ERROR / WARNING，
  端到端测试 `game/tests/v005_health_damage_test.gd` PASS。因此当前工程**可以**写成「运行验证已通过」。
- `gate-v0.0.4.md` 的 PASS 证据范围仅为静态分析，但其覆盖的系统已由 v0.0.05 的 runtime 冒烟与回归测试补证。
- **仍然欠缺的是真人手感 playtest（累计 0 次）** —— 自动化测试跑通 ≠ 手感成立，这两者不可互相替代。

无头测试的跑法（沿用 v0.0.05 的形状，`SceneTree` 脚本 + 真实 physics frame，非 mock）：

```powershell
& '<godot_console.exe>' --headless --path game --script res://tests/v006_posture_break_test.gd
```

涉及输入、动画、手感、碰撞或完整流程的功能不能只靠无头启动证明，必须附手动验证步骤和观察结果。

## 9. UI 边界（Codebuddy 主责，Codex 仅 DEBUG）

**2026-07-25 变更**：Gemini 3.1 Pro 已离线，UI 视觉规格 `design/ui/`（14 屏 + 12 支撑文档）**保留为事实源**，**实装权移交 Codebuddy**（自带 `godot-ui` 技能），生产 UI 从 v0.0.18 起交付。`production/ui-contingency-protocol.md` 与 `design/ui/gemini-ui-status.md` 转为历史文档，不再是 Codex 的接管依据。

Codex 在 UI 上的**唯一保留权限**：为自验玩法数据而维护明确标记的 **DEBUG / TEMP** 显示。

- 不实现生产 HUD、菜单、结算或设置画面（= Codebuddy 的 v0.0.18–20 / 28）。
- 不重新定义视觉语言，不把 DEBUG UI 宣称为最终设计。
- DEBUG UI 需要读取的玩法数据，通过**信号 + 类型化接口**暴露，供 Codebuddy 后续直接复用（避免其重写数据层）。
- 最终报告仍把 UI/DEBUG 工作与 Gameplay Track 分开列出。

当前实现只有 `DebugHUD.tscn` 和弹药文字，属于 DEBUG UI；生产 HUD 尚未开始。**注意**：`DebugHUD` 的字符串属性访问属 v0.0.4 Gate 遗留③，排在 v0.0.08 清理。

## 10. 资产生成与接入

Codex 可使用：

| Skill | 用途 |
|---|---|
| `generate2dsprite` | 玩家、敌人、Boss、武器、动画与 FX |
| `generate2dmap` | 远 / 中 / 近景、前景、平台、危险物与碰撞辅助 |

仓库外素材中转目录：

```text
E:\Github Project\Nagi_Games\Game materials\Riftgun Bastion\
```

资产接入规则：

- 从中转目录**复制**到 `game/assets/_generated/<domain>/`，保留原片；不得移动或删除中转原件。
- 原片背景使用 `#FF00FF`；身体图不触边；跨帧身体缩放漂移不超过 10–15%。
- 宽幅 FX 与身体 sprite sheet 分离；背景层不得携带碰撞。
- 先灰盒验证玩法与规格，再批量生成正式资产，避免用美术掩盖机制问题。

## 11. Git 与提交规则

- 默认不 commit、push、reset、rebase 或删除用户文件；只有用户明确授权才执行。
- 工作区可能包含其他 Agent 或用户的未提交改动，必须保留并绕开。
- 提交前回答四问：
  1. **范围**：diff 中每个文件是否都是当前任务必须？
  2. **影响**：所有调用方是否检查且兼容？
  3. **覆盖**：所有引用本次改动的测试是否运行并通过？
  4. **差异**：是否能解释每一行改动？
- 任何一问不能回答都不得提交。
- 经用户授权提交时，commit message 末尾追加：`自检: ①②③④ 通过`。

## 12. Codex → Claude Code 完成交接模板

每次版本或任务完成必须提供：

```markdown
## Gameplay Track
- Implemented:
- Files / systems:
- Acceptance criteria:
- Verification run and exact result:
- Deviations from spec:
- Known issues / follow-ups:

## Temporary UI Track
- Implemented or unchanged:
- TEMP placeholders:
- Gameplay data dependencies:
- 供 Codebuddy 接手的信号 / 类型化接口清单:

## Gate Request
- Target version:
- Recommended gate type:
- Evidence ready for Claude Code:
```

不把“代码已写完”等同于“版本完成”：只有 **AC 自验通过 + runtime 冒烟零错零警告 + 交接单齐全**，才算该版完成。

完成后按 §7.5 判断去向：

- **非阶段边界版本**（如 v0.0.06 / 07）→ 自检 Gate PASS **即解锁下一版本，直接开工**，交接单作知会。
- **阶段边界版本**（v0.0.08 / 12 / 17 / 20 / 23 / 27）→ **停止推进**，请求架构师 Gate，等 PASS 再跨阶段。

## 13. 关键文档速查

| 需求 | 事实源 |
|---|---|
| **集群结构 / 分工 / v0.0.05–30 路线图 / Gate 节奏** | **`MASTER-PLAN.md`（唯一事实源）** |
| Agent 角色边界与交接 | `AGENTS.md` |
| 强制行为准则 | `AGENTS十荣十耻通用准则.md` |
| 生产管线、QA Gate 协议 | `MASTER-PLAN.md` §4、本文 §7.5、`CLAUDE.md`、`production/qa-gates.md` |
| 当前 Gate 结论 | `production/gate-records/`（最新：`gate-v0.0.05.md`） |
| **当前派单（v0.0.06–08）** | **`production/handoffs/phase-a-v0.0.06-08.md`** |
| Posture / 破防规则裁定 | `design/registry/entities.yaml` → `posture_system` 段（2026-07-26 已裁定） |
| 游戏概念与范围 | `design/gdd/game-concept.md` |
| 战斗、移动与敌人规格 | `design/gdd/combat-and-movement.md` |
| 垂直切片房间 | `design/gdd/vertical-slice-level.md` |
| 系统清单 | `design/gdd/systems-index.md` |
| 引擎与数据驱动决策 | `docs/architecture/adr-001-godot4.md`、`docs/architecture/adr-002-data-driven.md` |
| 技术模块边界 | `docs/architecture/technical-architecture.md` |
| 数值登记 | `design/registry/entities.yaml`；运行时以 `.tres` 为准 |
| UI 视觉与屏幕规格 | `design/ui/`（事实源，实装归 Codebuddy） |
| ~~Gemini 离线应急~~（已作废，仅存档） | `production/ui-contingency-protocol.md`、`design/ui/gemini-ui-status.md` |
| 其余 Agent 的角色与能力档案 | `KIMI.md`、`QODER.md`、`CODEBUDDY.md` |
| v0.1.0 验收范围 | `production/milestones/milestone-v0.1.0.md` |

## 14. GPT-5.6-sol 能力画像与 Claude Code 调度建议

本章供架构师 Claude Code（当前协作配置：**Opus 5**，2026-07-25 由 Opus 4.8 切换，知识截止 2026-05）安排任务时参考。它描述的是**本项目中的 Codex 执行能力和适用边界**，不是不同厂商模型之间的营销排名。

### 14.1 型号与证据边界

- 当前 Codex 会话由宿主环境标识为 **GPT-5.6-sol**。
- OpenAI 随本地 `openai-docs` 技能提供的型号指南将 `gpt-5.6-sol` 定位为 GPT-5.6 家族中面向最困难、质量优先的编码和推理工作流的旗舰层。
- 本地指南说明 GPT-5.6 支持 `none`、`low`、`medium`、`high`、`xhigh`、`max` 等 reasoning effort；实际会话采用哪个档位由宿主配置决定，Codex 不应自行声称当前档位。
- 本地指南给出的参考上限约为 1.05M context、128K maximum output，但该指南明确要求以在线文档为准。因此这些数值只能用于理解量级，**不能作为本项目的硬 SLA 或派单承诺**。
- 2026-07-25 本次对齐时，OpenAI 官方手册与 Developer Docs 的在线读取均被本机外部审批服务 `503 Service Unavailable` 阻断；下述能力说明来自当前会话可用工具、本地官方指南副本和已完成的仓库工作，不宣称完成了实时官网复核。
- 没有取得可核验的 GPT-5.6-sol 对 Opus 4.8 / **Opus 5**、SWE-bench 或其他公开基准的当前官方分数，因此禁止在项目文档中虚构胜率、百分比领先或绝对排名。架构师 2026-07-25 换用 Opus 5 **不改变本项目的角色分工**：分工依据是工具独占能力（`generate2dsprite` / `generate2dmap`）与职责边界，不是模型排名。

待联网恢复后优先复核：

- `https://developers.openai.com/codex/codex-manual.md`
- `https://developers.openai.com/api/docs/guides/model-guidance?model=gpt-5.6`
- `https://developers.openai.com/api/docs/guides/model-guidance?model=gpt-5.6#prompting-best-practices`

### 14.2 项目内能力评级

以下评级是**任务调度评级**，表示在工具和验收条件齐全时的适配程度，不是标准化模型跑分。

| 能力维度 | 调度评级 | Codex 的优势表现 | 在本项目中的典型任务 |
|---|---|---|---|
| 仓库级代码理解 | 很强 | 可联合读取脚本、场景、Resource、GDD、ADR、Gate 和 Git 状态，识别文档与实现漂移 | 判断真实版本基线、影响分析、系统接线审计 |
| 多文件实现 | 很强 | 能在既有目录和风格内完成跨脚本 / 场景 / 数据资源的最小闭环，并保留用户未提交改动 | Health/Posture、武器、敌人 FSM、RoomController |
| Agentic 工具执行 | 很强 | 能搜索、编辑、运行命令、读取结果、追踪长任务并基于证据继续迭代 | Godot 导入、无头冒烟、引用扫描、差异校验 |
| 复杂推理与约束保持 | 很强 | 适合同时处理验收条件、架构边界、数据驱动、角色权限和安全限制 | v0.0.5 组件契约、执行系统状态机、跨系统边界 |
| 根因调试 | 很强 | 倾向先读完整错误和调用链、构造最小复现、一次修改一个变量并回归验证 | GDScript 运行错误、碰撞层、自伤、信号时序 |
| 代码审查与回归分析 | 很强 | 能把 diff 与调用方、测试、Gate 要求逐项对应，优先发现行为回归和隐式耦合 | Fix Directive 落地前分析、Codex 自审、Gate 修复 |
| 结构化长任务执行 | 很强 | 能维护计划、阶段状态、未知项和最终交接，不因上下文较长就省略验证边界 | 版本实现、技术债批次、垂直切片子系统 |
| GDScript / Godot 集成 | 强 | 适合 Godot scene/node/signal/Resource 组合、类型化 GDScript 和 headless 验证 | PlayerController、WeaponController、组件化战斗系统 |
| 测试与技术证明 | 强 | 能设计针对性测试、冒烟路径、手动验证清单和性能检查，并诚实区分“未运行”与“失败” | v0.0.x 自验、可行性 spike、性能基线 |
| 多模态与资产接入 | 强（工具依赖） | 在图像生成 / 读取工具可用时，可把资产规格、生成、QC、切片和 Godot 导入串成闭环 | `generate2dsprite`、`generate2dmap`、碰撞辅助 |
| UI 工程实现 | 强 | 能按既有设计规格实现 Control 节点、数据绑定、状态和响应式约束 | HUD、Death Screen、Stage Clear 的 Godot 接线 |
| UI 原创视觉设计 | 非主责 | 模型具备布局和视觉层级判断，但本项目权责上服从 `design/ui/` 设计事实源，实装权归 Codebuddy | 仅做规格可行性反馈和 DEBUG UI，不重设视觉语言 |
| 生产架构与范围决策 | 顾问级 | 能做技术可行性、依赖和风险分析，但不拥有 ADR、Sprint 或 scope 的最终决定权 | 向 Claude 提交技术证据、替代方案和影响评估 |

### 14.3 最值得发挥的优势

#### A. 从规格到可运行闭环

Codex 的核心价值不是只生成一段 GDScript，而是把一个任务完整落成：

```text
验收条件
  → 查现有实现与所有引用
  → 设计最小兼容改动
  → 修改脚本 + 场景 + .tres 接线
  → 跑针对性验证 + Godot 冒烟
  → 检查 diff 与回归面
  → 给 Claude Code 提交 Gate 证据
```

因此，Claude Code 应优先把**边界清楚、需要真实落地和技术证明**的任务交给 Codex，而不是只让 Codex输出代码片段。

#### B. 在脏工作区中保持最小差异

Codex 会把已有未提交改动视为用户或其他 Agent 的工作，先识别所有权，再只修改任务范围内文件。适合多人 / 多 Agent 并行后的集成修复、局部功能补齐和 Gate Directive 落地。

#### C. 跨层影响分析

Godot 功能常同时跨越 `.gd`、`.tscn`、`.tres`、collision layer、signal 和 UI 数据绑定。Codex 擅长在改接口前搜索调用方和资源引用，并检查签名不变但行为发生变化的隐式耦合。

#### D. 证据驱动的持续执行

对于“实现并验证”型任务，Codex 能在安全范围内持续推进，不会只给方案后停下；同时会把沙箱、审批服务、缺失运行时或未执行测试明确区分为环境阻塞，而不是误报为代码失败。

#### E. 长上下文综合与文档漂移识别

Codex 适合同时消化 GDD、ADR、Gate、Agent 指南与实现代码，建立事实优先级。例如本次识别出 `CLAUDE.md` 的 v0.0.1 状态落后于实际 v0.0.4，并通过代码和 Gate 记录校正，而不是机械复制最新修改时间的文档。

#### F. 结构化输出与严格契约

Codex 对明确的 success criteria、输出格式、权限边界和停止条件响应较好。任务越能说明“什么算完成、如何证明、哪些不可动”，越容易稳定地产出可 Gate 的结果。

### 14.4 Claude Code → Codex 推荐派单范围

#### 直接交给 Codex 实现

- 已有 GDD / ADR 支撑、边界明确的玩法功能。
- 一个版本内的 Godot 脚本、场景和 Resource 接线。
- Bug 复现、根因定位、修复、测试与回归闭环。
- QA Gate Fix Directive 中可验证的代码级 blocker。
- 技术 spike：碰撞、性能、输入延迟、场景组织、资源加载可行性。
- 自动 / 手动测试工具、冒烟路径和技术验证报告。
- 为 UI 暴露玩法侧信号与类型化接口（UI 实装本身归 Codebuddy）。
- 已批准规格下的 sprite / map 生成、QC 和引擎导入。

#### 先由 Claude Code 定义，再交给 Codex

- 会改变核心玩法规则、数值哲学或垂直切片范围的需求。
- 同时牵动多个一级系统且存在两种以上合理架构的改造。
- 新的全局服务、Autoload、跨场景生命周期或存档架构。
- 需要新 ADR、调整 milestone、改变 Gate 标准的工作。
- 敌人 / Boss 行为尚未给出可测试状态机和数值边界的任务。
- 需要在“快速原型”和“长期架构”之间做产品取舍的任务。

#### 不应交给 Codex 单独决定

- 是否扩展 v0.1.0 范围。
- 是否重写既有架构或废弃公共接口。
- UI 视觉语言、色板、排版和动效风格定案。
- 未经用户确认的 Git 提交、推送、历史改写或文件删除。
- 缺乏 GDD 依据的业务规则补完。

### 14.5 5-Agent 协作切面（2026-07-25 起）

| 工作阶段 | Claude Code（Opus 5） | Codex（GPT-5.6-sol） | Kimi（kimi-k3） | Qoder（Qwen3.8max） | Codebuddy（GLM-5.2） |
|---|---|---|---|---|---|
| 概念与范围 | 主责：GDD、里程碑、优先级、风险 | 技术可行性反馈 | 文档一致性核对 | — | 视觉可行性反馈 |
| 架构 | 主责：ADR、系统边界、跨版本一致性 | 原型验证、接口影响分析 | GameState / 数据登记边界 | FSM 结构建议 | UI 节点结构 |
| 实现 | 验收条件与协调 | 主责：战斗核心、Boss | 主责：GameState / 拾取 / 升级；Codex 饱和时第一实现增援 | 主责：敌人 AI / 房间 / 装配 | 主责：HUD / 画面 / FX |
| 资产 | 规格、批次和范围 | **主责且独占**：生成、QC、导入 | — | — | `theme.tres` / UI 资源 |
| 自验 | 定义 Gate 预期 | 主责：目标测试、冒烟、手动路径 | 集成测试 | 测试脚手架 | 视觉一致性预检 |
| QA Gate | 主责：独立审查、PASS / FAIL、Fix Directive | 提供证据并修复 blocker | 同左 | 同左 | 同左 |

关键分离原则：**Claude 定义「为什么做、做到什么程度、何时算过 Gate」；Codex 负责「战斗核心与资产如何以最小改动做成并证明」；`design/ui/` 规格定义「正式 UI 应该如何呈现」，Codebuddy 负责把它实装。** 完整分工见 `MASTER-PLAN.md` §1–§2。

### 14.6 任务复杂度路由

| 任务形态 | 推荐路由 | 原因 |
|---|---|---|
| 单模块、AC 明确、现有模式可复用 | Claude 直接派给 Codex | Codex 可独立完成实现与验证闭环 |
| 跨脚本 / 场景 / Resource，但业务规则不变 | Claude 给定接口边界后派给 Codex | 适合 Codex 的跨层接线与影响分析 |
| 跨多个核心系统且接口方案不唯一 | Claude 先做 ADR / 方案裁决，再派 Codex | 避免 Codex 越权选择产品或长期架构 |
| Gate 失败且有完整错误 / 复现 | 直接派给 Codex 修复，再由 Claude re-gate | 根因调试与回归验证是 Codex 强项 |
| 只有“感觉不好”而无复现与指标 | Claude 先定义体验目标，Codex建立测量和调参闭环 | 防止凭感觉盲改 |
| UI 实装（规格已在 `design/ui/`） | 派给 **Codebuddy**，不派 Codex | Codebuddy 持 `godot-ui`，且与表现层 FX 耦合 |
| 玩法侧需要暴露给 UI 的数据 / 信号 | 派给 Codex | 属于玩法接口而非 UI 实现 |
| 新资产批次 | Claude 给规格，**Codex 独占**生成与导入 | 资产管线只在 Codex 手上，避免多头产出 |

### 14.7 给 Codex 的最佳任务格式

GPT-5.6-sol 更适合目标导向、成功标准明确、重复规则较少的任务。Claude Code 派单时建议使用：

```markdown
# Task: <短标题>

## Goal
<完成后玩家或系统能做到什么>

## Current Evidence
- 当前版本 / Gate：
- 已有实现：
- 已知错误或遗留：

## Scope
- Files / systems allowed:
- Must preserve:
- Explicitly out of scope:

## Acceptance Criteria
1. <可观察行为>
2. <边界 / 错误行为>
3. <数据驱动或兼容要求>

## Verification
- Targeted test:
- Godot headless smoke:
- Manual play path:

## Assets / UI
- Required assets or spec links:
- 需交给 Codebuddy 的 UI / FX 接口约束:

## Handoff
- Report implemented files, deviations, exact test results, known issues.
- 自检 Gate PASS 后：非边界版本直接推进下一版；边界版本（08/12/17/20/23/27）停下请求架构师 Gate。
```

不要在同一派单中重复多遍相同规则。真正不可违反的权限、架构和验收约束保留一次即可；其余让 Codex 根据仓库证据选择最短可靠路径。

### 14.8 性能边界与避免误派

- **工具可用性决定落地上限**：没有 Godot 执行权限时可以做静态审查，但不能宣称运行通过；没有图像工具时不能完成资产视觉验收。
- **长上下文不是无限记忆**：大任务仍应提供当前 milestone、最新 Gate 和明确入口，关键事实必须以仓库文件为准。
- **视觉判断不能替代玩家测试**：模型可检查画面、布局与可读性，但战斗手感、公平性和首次玩家理解仍需真实运行与人工 playtest。
- **高 reasoning effort 不是万能修复**：需求缺失、接口冲突、错误工具路由和不可复现问题应先补证据，不应仅靠提高推理档位硬解。
- **模型能力不改变角色权限**：即便 Codex 能提出架构或 UI 方案，也不能越过 Claude（架构 / 范围 / Gate）与 Codebuddy（UI / 表现层实装）的所有权。
- **不以代码量衡量完成度**：正确标准是功能闭环、验收通过、回归受控和证据完整。
- **不做未经验证的跨模型比较**：Claude Code 与 Codex 应按角色互补和实际 Gate 结果分工，不依据未经复现的网络排行榜抢占职责。

### 14.9 建议的实际评测方式

若项目负责人希望量化 GPT-5.6-sol 在 Riftgun Bastion 中的性能，应使用项目内任务集，而不是泛化宣传分数：

1. 选择 5–10 个已完成且有 Gate 记录的代表任务，覆盖移动、武器、碰撞、组件、UI 接线和 Bug 修复。
2. 固定同一任务说明、仓库起点、工具权限和验收标准。
3. 记录首次通过率、回归数、需要人工澄清次数、总耗时、工具失败恢复质量和最终 diff 大小。
4. 由 Claude Code 按同一 QA Gate 独立审查，避免 Codex 自评即结论。
5. 比较“可通过 Gate 的完成结果”，不要只比较首轮代码或文字答案。
6. 将结果写入 `production/gate-records/` 或独立评测记录，再据此调整 Claude / Codex 的任务路由。

这套评测最能反映 Codex 对本项目的真实价值：能否在角色边界内稳定交付**可运行、可验证、可交接**的实现。
