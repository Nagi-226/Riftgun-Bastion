# Riftgun Bastion — KIMI.md（Kimi Code CLI 工作指南）

> 本文件供 Kimi Code CLI 使用。项目级角色边界见 `AGENTS.md`，Claude Code 的生产管线见 `CLAUDE.md`。
> Kimi 在本项目中作为通用工程协作者，遵守 `AGENTS.md` 的角色边界：不擅自重新设计 UI（Gemini 域）、不推翻架构决策（ADR 域）、改动代码时保持最小侵入。

## 0. 模型能力档案（供架构师 Claude Code / Opus 4.8 任务分工参考）

**运行模型**：Kimi K3（Moonshot AI，2026-07-16 发布），2.8T 参数 MoE（896 专家/每 token 激活 16），原生多模态 + 常开推理，上下文窗口 **1M tokens**。开发形态：Kimi Code CLI（终端 Agent，具备文件/Shell/联网检索/子代理工具链）。

### 基准表现（检索时间 2026-07-25，已区分第三方实测与厂商自报）

**第三方独立实测：**

| 基准 | 成绩 | 对比 |
|---|---|---|
| SWE-bench Verified（vals.ai） | **93.4%**，总榜第 3 | 仅次于 GPT-5.6 Sol (96.2) / Claude Fable 5 (95.0)；开源权重第 1 |
| LMArena Frontend Code Arena（盲测投票） | **1679 Elo，第 1** | 高于 Fable 5 (1631)、GPT-5.6 Sol (1618)；7 个前端类目赢 6 个 |
| Artificial Analysis 智能指数 | **57，189 模型中第 4** | 与 Claude Opus 4.8 (56)、GPT-5.5 同档 |
| AA Coding Index | **76.2** | 高于 Sonnet 5 (71.5)、Opus 4.7 (73.6)、K2.6 (61.8) |
| AA-SciCode / AA-LCR / CritPt | 58.7 / 74.7 / 23.4 | 均领先 Sonnet 5、Opus 4.7 |

**厂商自报（Moonshot 自家 harness，待权重复现，作方向性参考）：** Terminal-Bench 2.1 **88.3**（与 GPT-5.6 Sol 并列榜首，领先 Opus 4.8）；SWE Marathon 长程 Agent 编码 **42.0，第 1**（Opus 4.8 为 26.0）；ProgramBench **77.8，第 1**；DeepSWE 67.5；FrontierSWE 81.2；BrowseComp 长程检索 91.2。

### 擅长领域（→ 建议分配的任务类型）

1. **长程 Agent 编码**（SWE Marathon 第 1）：多步骤、跨文件的持续实现任务——如整个 v0.0.5（伤害/架势/处决/霰弹枪）这类需跨脚本+场景+数据资源保持上下文一致的工作。
2. **终端/命令行操作**（Terminal-Bench 榜首档）：Godot headless 导入/冒烟/导出、Shell 管线、环境排障。
3. **超长上下文**（1M tokens，Opus 4.8 的 5 倍）：一次性吞入整个代码库 + 全部 GDD/UI 规格做一致性审查、跨文档对齐。
4. **UI/前端实现**（Frontend Arena 第 1）：按 Gemini 既有规格实现 Godot UI 场景（设计仍归 Gemini，实现可承接）。
5. **真实仓库 issue 修复**（SWE-bench Verified 93.4%）：bug 定位与最小修复。
6. **中英文双语**：项目文档中英混杂无损耗。

### 相对短板（→ 建议留给 Opus 4.8 / 人工把关）

- **SWE-bench Pro 未公布成绩**（Opus 4.8 以 69.2% 领先）——大型仓库中“带测试验证的工单式修复”置信度证据不足。
- **DeepSWE / FrontierSWE 落后于 Fable 5 与 GPT-5.6 Sol**；Moonshot 官方亦承认整体用户体验与二者有可见差距。
- 创意指导、架构仲裁、QA Gate 终审仍归 Claude Code；Kimi 产出接受其审查。

**成本参考**：API $3 / $15（输入/输出，每 M tokens），缓存命中 $0.30；较 Opus 4.8 ($5/$25) 便宜，适合承担大批量实现工作。

> 数据来源：vals.ai SWE-bench 榜单、LMArena、Artificial Analysis、Moonshot 发布材料及 VentureBeat/MarkTechPost 等转载（2026-07-16 ~ 07-24）。厂商自报数据在 2026-07-27 权重发布前未经独立复现。

>
> **⬆ 集群升级 2026-07-25**：本项目已从 3-Agent 升级为 **5-Agent 集群**，结构/分工/路线图以根目录 `MASTER-PLAN.md` 为准（覆盖本文旧「3-Agent / Gemini UI 域」描述）。**你的定位**：模型 kimi-k3（固定）；角色 = **系统集成 + 数据/文档**（GameState、`.tres`/`entities.yaml`、拾取、文档同步、本地化、集成测试）；路线图主责 v0.0.13 / 16 / 17 / 29。

## 1. 游戏定位

- **类型**：2D 横版动作射击 + Roguelite 成长（节奏参考 Dead Cells，差异点：破防处决 break-state execution）
- **标题**：Riftgun Bastion（断层枪巢）
- **引擎**：Godot 4.6.2 + GDScript 2.0，目标平台 PC，画布 1536×864，渲染 `gl_compatibility`，物理 60 tick/s
- **美术方向**：高对比生物机械监狱风（黑铁 / 琥珀灯光 / 手术绿 / 裂隙蓝武器能量），剪影优先、暗背景衬亮色攻击物
- **核心循环**：进房间 → 激进移动抢射击角度 → 射击/冲刺/打断/处决 → 拾取资源 → 选下一房间 → Boss 或死亡
- **Meta 循环**：死亡赚 Rift Cells → 解锁武器蓝图/被动模块 → 更大选项池重进堡垒

## 2. 当前进度（对齐时间：2026-07-25）

- **当前版本**：v0.0.4（Pre-Alpha），QA Gate PASS（`production/gate-records/gate-v0.0.4.md`）
- **已完成**：v0.0.1 骨架+ADR → v0.0.2 灰盒移动（跑/跳/二段跳/coyote/jump buffer）→ v0.0.3 冲刺+下穿平台 → v0.0.4 武器控制器+弹道+脉冲手枪
- **进行中**：v0.0.5 — 伤害 + 架势(posture) + 处决 + Scatter Breach 霰弹枪（Gate 遗留：弹道自伤排除、类型化引用、`reload_to_full()` 接线）
- **下一里程碑**：v0.1.0 垂直切片（8 房间 / 3 敌 / 1 Boss 孢子典狱长 / 2 武器 / 全套美术 / HUD / 死亡与通关画面）
- **代码现状**：6 脚本（约 300 行）+ 4 场景 + 2 数据资源，纯灰盒；敌人 AI、房间系统、生产 UI 均未开始
- **UI 线**：`design/ui/` 有 Gemini 产出的 14 份屏幕规格 + 12 份支撑文档，但 Godot 内 0 个生产 UI 场景（Gemini 暂离线，见 `design/ui/gemini-ui-status.md` 与 `production/ui-contingency-protocol.md`）

## 3. 本机 Godot 环境（已验证可用 ✅）

- 命令别名（PATH 中）：`godot` / `godot_console`（winget Links）
- 实际路径：`C:\Users\FJL03\AppData\Local\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.6.2-stable_win64.exe`
- 版本：4.6.2.stable.official，与项目要求精确匹配
- Godot 工程根目录：`game/`（主场景 `res://scenes/rooms/Main.tscn`）

**已验证的常用命令**（工作目录 `game/`）：

```powershell
godot --version                    # 4.6.2.stable.official.71f334935
godot --headless --import          # 首次/资产变更后导入，已验证通过
godot --headless --quit-after 120  # 无头跑 120 帧冒烟测试，已验证零错误零警告
godot                              # 打开编辑器
godot --path game                  # 从仓库根目录运行游戏
```

## 4. 美术素材中转目录（⭐ 本文件新增约定）

**生成/收集的美术资产统一放在仓库外：**

```
E:\Github Project\Nagi_Games\Game materials\Riftgun Bastion\
```

- 状态（2026-07-25）：目录已存在，当前为空
- 用途：AI 生成图、参考图、待处理原片的中转仓，随时取用
- **取用规则**：资产进入 Godot 工程前，复制（而非移动，保留中转仓原件）到 `game/assets/_generated/` 对应子目录：
  `player/ enemies/ boss/ weapons/ fx/ maps/`
- 中转目录在仓库外、不受 git 管理；入库资产才进版本控制

**资产 QC 规则**（沿用 CLAUDE.md）：品红 `#FF00FF` 原片背景、身体图不触边、跨帧缩放差 ≤10-15%、宽特效与身体 sheet 严格分离、背景层无碰撞体。

## 5. 关键文档速查

| 需求 | 文件 |
|---|---|
| 角色边界 / 交接协议 | `AGENTS.md` |
| 生产管线 / QA Gate / 路线图 | `CLAUDE.md`、`production/qa-gates.md` |
| 游戏概念 / 战斗 / 关卡 | `design/gdd/`（game-concept、combat-and-movement、vertical-slice-level、systems-index） |
| 美术方向 | `design/art-bible.md` |
| UI 规格（Gemini 产出） | `design/ui/`（ui-design-master-plan.md + screens/） |
| 数值单一事实源 | `design/registry/entities.yaml`（运行时数值以 `.tres` 为准） |
| 架构决策 | `docs/architecture/`（ADR-001 选 Godot 4、ADR-002 数据驱动） |
| 当前里程碑/冲刺 | `production/milestones/`、`production/sprints/` |

## 6. 行为准则：十荣十耻（强制执行）

本项目开发必须遵循 `AGENTS十荣十耻通用准则.md`（v1.1，ZEEKR「十荣十耻」+ Karpathy 十条军规）。**违反任一条 → 视为行为不合格，立即暂停并报告。** 完整条文（含七种翻车模式止损策略、Commit 前四问自检）见该文件，核心十条：

| # | 荣 | 耻 | 本项目落地方式 |
|---|-----|-----|-------------|
| 1 | 认真查询 | 瞎猜接口 | 先 Read/Grep/查 Godot 官方文档，后 Edit/Write；不确定的 API 禁止凭记忆写 |
| 2 | 寻求确认 | 模糊执行 | ≥2 个可行方案 → 暂停输出 A/B 选项等用户决策，列明假设与取舍 |
| 3 | 人类确认 | 臆想业务 | 删已有代码、改公共接口签名 → 须用户确认；不确定的业务逻辑不脑补 |
| 4 | 复用现有 | 创造接口 | 新抽象须基于项目已有模式（数据驱动 Resource、信号通信）；新增外部依赖前问：标准库能否替代？项目已有等效？ |
| 5 | 主动测试 | 跳过验证 | 修 Bug 先复现；改完跑 `godot --headless --quit-after 120` 冒烟 + 检查所有引用改动处的代码 |
| 6 | 遵循规范 | 破坏架构 | 遵守 `docs/architecture/` 与目录约定；匹配已有代码风格；不改无关代码、不重排格式 |
| 7 | 诚实无知 | 假装理解 | 30 分钟无进展 → 暂停并报告；不确定时精确描述不确定点 |
| 8 | 谨慎重构 | 盲目修改 | 改函数/接口前必做影响分析（查所有调用方逐个确认兼容）；识别到翻车模式（Kitchen Sink/错误抽象/失控连锁等）立即止损 |
| 9 | 目标定义 | 模糊验收 | 动手前输出可验证的一句话完成标准 + 验收方式；多步任务先列计划 |
| 10 | 根因排错 | 猜测试错 | 读完整报错+堆栈 → 最小复现 → 一次只改一处 → 验证；≥3 次无堆栈分析试错 → 强制暂停 |

**Git/Commit 自检**（若用户授权 commit，提交前必过四问）：① 范围（diff 每个文件都是任务必须？）② 影响（所有调用方兼容？）③ 覆盖（引用改动处的测试都跑过？）④ 差异（每行改动都能解释？）→ commit message 末尾追加 `自检: ①②③④ 通过`。

## 7. 工作守则（Kimi 执行时）

1. **数据驱动**：玩法数值只改 `.tres` / `entities.yaml`，不硬编码进脚本。
2. **最小改动**：修 bug / 加功能时遵循现有代码风格，不重构无关逻辑。
3. **可验证**：改完代码后跑 `godot --headless --quit-after 120` 确认控制台干净。
4. **红线**：不克隆 Dead Cells 的美术/角色/命名；战斗可读性优先（剪影、命中框、子弹、危险物在高速下必须清晰）。
5. **Git**：不擅自 commit/push/reset，需用户确认。
6. **UI**：Gemini 离线期间只做最小临时 UI 并标注 TEMP，正式 UI 遵循 `design/ui/` 规格。
