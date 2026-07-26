# Riftgun Bastion — QODER.md（Qoder 工作指南）

> 本文件供 Qoder 使用。项目级角色边界见 `AGENTS.md`，Claude Code 的生产管线见 `CLAUDE.md`。
> Qoder 在本项目中作为通用工程协作者，遵守 `AGENTS.md` 的角色边界：不擅自重新设计 UI（Gemini 域）、不推翻架构决策（ADR 域）、改动代码时保持最小侵入。
>
> **⬆ 集群升级 2026-07-25**：本项目已从 3-Agent 升级为 **5-Agent 集群**，结构/分工/路线图以根目录 `MASTER-PLAN.md` 为准（覆盖本文旧「3-Agent / Gemini UI 域」描述）。**你的定位**：主模型 Qwen3.8max-preview，**可切 DeepSeek v4 / Kimi 系**（敌人 FSM 等推理重任务建议切 DeepSeek v4）；角色 = **特性/敌人 + 工具工程**（敌人 AI、房间/门/转场、关卡装配、测试脚手架）；路线图主责 v0.0.09–12 / 14–15 / 24–25。

## 1. 游戏定位

- **类型**：2D 横版动作射击 + Roguelite 成长（节奏参考 Dead Cells，差异点：破防处决 break-state execution）
- **标题**：Riftgun Bastion（断层枪巢）
- **引擎**：Godot 4.6.2 + GDScript 2.0，目标平台 PC，画布 1536×864，渲染 `gl_compatibility`，物理 60 tick/s
- **美术方向**：高对比生物机械监狱风（黑铁 / 琥珀灯光 / 手术绿 / 裂隙蓝武器能量），剪影优先、暗背景衬亮色攻击物
- **核心循环**：进房间 → 激进移动抢射击角度 → 射击/冲刺/打断/处决 → 拾取资源 → 选下一房间 → Boss 或死亡
- **Meta 循环**：死亡赚 Rift Cells → 解锁武器蓝图/被动模块 → 更大选项池重进堡垒
- **设计支柱**：Fast but readable / Every hit matters / Rooms are decisions / Weapons change rhythm / Death teaches

## 2. 当前进度（对齐时间：2026-07-25）

- **当前版本**：v0.0.4（Pre-Alpha），QA Gate PASS（`production/gate-records/gate-v0.0.4.md`）
- **已完成**：v0.0.1 骨架+ADR → v0.0.2 灰盒移动（跑/跳/二段跳/coyote/jump buffer）→ v0.0.3 冲刺+下穿平台 → v0.0.4 武器控制器+弹道+脉冲手枪
- **进行中**：v0.0.5 — 伤害 + 架势(posture) + 处决 + Scatter Breach 霰弹枪（Gate 遗留：弹道自伤排除、类型化引用、`reload_to_full()` 接线）
- **下一里程碑**：v0.1.0 垂直切片（8 房间 / 3 敌 / 1 Boss 孢子典狱长 / 2 武器 / 全套美术 / HUD / 死亡与通关画面）
- **代码现状**：6 脚本（约 300 行）+ 4 场景 + 2 数据资源，纯灰盒；敌人 AI、房间系统、生产 UI 均未开始
- **UI 线**：`design/ui/` 有 Gemini 产出的 14 份屏幕规格 + 12 份支撑文档，但 Godot 内 0 个生产 UI 场景（Gemini 暂离线，见 `design/ui/gemini-ui-status.md` 与 `production/ui-contingency-protocol.md`）

## 3. 本机 Godot 环境

- 命令别名（PATH 中）：`godot` / `godot_console`（winget Links）
- 实际路径：`C:\Users\FJL03\AppData\Local\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.6.2-stable_win64.exe`
- 版本：4.6.2.stable.official，与项目要求精确匹配
- Godot 工程根目录：`game/`（主场景 `res://scenes/rooms/Main.tscn`）

**常用命令**（工作目录 `game/`）：

```powershell
godot --version                    # 4.6.2.stable.official
godot --headless --import          # 首次/资产变更后导入
godot --headless --quit-after 120  # 无头跑 120 帧冒烟测试
godot                              # 打开编辑器
godot --path game                  # 从仓库根目录运行游戏
```

## 4. 美术素材中转目录

**生成/收集的美术资产统一放在仓库外：**

```
E:\Github Project\Nagi_Games\Game materials\Riftgun Bastion\
```

- 用途：AI 生成图、参考图、待处理原片的中转仓，随时取用
- **取用规则**：资产进入 Godot 工程前，复制（而非移动，保留中转仓原件）到 `game/assets/_generated/` 对应子目录：
  `player/ enemies/ boss/ weapons/ fx/ maps/`
- 中转目录在仓库外、不受 git 管理；入库资产才进版本控制

**资产 QC 规则**：品红 `#FF00FF` 原片背景、身体图不触边、跨帧缩放差 ≤10-15%、宽特效与身体 sheet 严格分离、背景层无碰撞体。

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
| 十荣十耻通用准则 | `AGENTS十荣十耻通用准则.md` |

## 6. 行为准则：十荣十耻（强制执行）

本项目开发必须遵循 `AGENTS十荣十耻通用准则.md`（v1.1，ZEEKR「十荣十耻」+ Karpathy 十条军规）。**违反任一条 → 视为行为不合格，立即暂停并报告。** 完整条文（含七种翻车模式止损策略、Commit 前四问自检）见该文件，核心十条：

| # | 荣 | 耻 | 本项目落地方式 |
|---|-----|-----|-------------|
| 1 | 认真查询 | 瞎猜接口 | 先 Read/Grep/LSP/查 Godot 官方文档，后 Edit/Write；不确定的 API 禁止凭记忆写 |
| 2 | 寻求确认 | 模糊执行 | ≥2 个可行方案 → 暂停输出 A/B 选项等用户决策，列明假设与取舍 |
| 3 | 人类确认 | 臆想业务 | 删已有代码、改公共接口签名 → 须用户确认；不确定的业务逻辑不脑补 |
| 4 | 复用现有 | 创造接口 | 新抽象须基于项目已有模式（数据驱动 Resource、信号通信）；新增外部依赖前问：标准库能否替代？项目已有等效？ |
| 5 | 主动测试 | 跳过验证 | 修 Bug 先复现；改完跑 `godot --headless --quit-after 120` 冒烟 + 检查所有引用改动处的代码 |
| 6 | 遵循规范 | 破坏架构 | 遵守 `docs/architecture/` 与目录约定；匹配已有代码风格；不改无关代码、不重排格式 |
| 7 | 诚实无知 | 假装理解 | 30 分钟无进展 → 暂停并报告；不确定时精确描述不确定点 |
| 8 | 谨慎重构 | 盲目修改 | 改函数/接口前必做影响分析（LSP findReferences 查所有调用方逐个确认兼容）；识别到翻车模式（Kitchen Sink/错误抽象/失控连锁等）立即止损 |
| 9 | 目标定义 | 模糊验收 | 动手前输出可验证的一句话完成标准 + 验收方式；多步任务先列计划 |
| 10 | 根因排错 | 猜测试错 | 读完整报错+堆栈 → 最小复现 → 一次只改一处 → 验证；≥3 次无堆栈分析试错 → 强制暂停 |

**Git/Commit 自检**（若用户授权 commit，提交前必过四问）：① 范围（diff 每个文件都是任务必须？）② 影响（所有调用方兼容？）③ 覆盖（引用改动处的测试都跑过？）④ 差异（每行改动都能解释？）→ commit message 末尾追加 `自检: ①②③④ 通过`。

## 7. 工作守则（Qoder 执行时）

1. **数据驱动**：玩法数值只改 `.tres` / `entities.yaml`，不硬编码进脚本。
2. **最小改动**：修 bug / 加功能时遵循现有代码风格，不重构无关逻辑。
3. **可验证**：改完代码后跑 `godot --headless --quit-after 120` 确认控制台干净。
4. **红线**：不克隆 Dead Cells 的美术/角色/命名；战斗可读性优先（剪影、命中框、子弹、危险物在高速下必须清晰）。
5. **Git**：不擅自 commit/push/reset，需用户确认。
6. **UI**：Gemini 离线期间只做最小临时 UI 并标注 TEMP，正式 UI 遵循 `design/ui/` 规格。
7. **GDScript 风格**：遵循已有代码约定 — snake_case 命名、`@export` 数据驱动、`class_name` 注册、信号解耦、`@onready` 节点引用、类型标注优先。
8. **场景组织**：新场景放 `game/scenes/` 对应子目录，脚本放 `game/scripts/` 对应子目录，数据资源放 `game/data/` 对应子目录。
9. **影响分析工具**：改函数/接口前用 LSP `findReferences` + `incomingCalls` 查所有调用方；改完用 Grep 全局搜函数名确认无遗漏。
10. **翻车止损**：识别到七种翻车模式任一 → 立即暂停 → 执行止损策略 → 向用户报告。

## 8. 模型能力画像（供架构师分工参考）

> **模型**：Qwen3.8-Max-Preview（阿里通义千问 2026-07 旗舰预览版）
> **架构**：2.4 万亿参数 MoE（混合专家），动态路由激活
> **上下文**：原生支持 **100 万 token** 超长窗口
> **推理模式**：深度思考（Think）/ 极速快速（Fast）双模切换
> **官方定位**：「仅次于 Claude Fable 5 的全球第二梯队顶端」（⚠️ 截至 2026-07-25 尚无独立第三方 benchmark 验证，以下为前代 Qwen3.7-Max 公开跑分 + 官方声称的 3.8 提升幅度）

### 8.1 前代 Qwen3.7-Max 公开 Benchmark（已验证）

| Benchmark | 分数 | 排名/说明 |
|-----------|------|----------|
| Terminal-Bench 2.0 | **69.7** | 🥇 全球第一（超 DeepSeek-v4-Pro 67.9、Claude Opus 4.6） |
| SWE-bench Pro | 60.6 | 全球第三 / 国产第一（仅次 Claude Opus 4.8 69.2、Fable 5 80.3） |
| SWE-bench Verified | 83.7 | 第一梯队 |
| SWE-bench Multilingual | 78.3 | 国产第一 |
| LiveCodeBench v6 | 93.5 | 竞赛编程顶尖 |
| Code Arena（LMArena 编程） | 国产第一 | 仅次 Claude Opus 4.7 |
| IFBench（指令遵循） | 79.1 | 当时国产最高 |

### 8.2 Qwen3.8-Max-Preview 官方声称提升（vs 3.7-Max）

| 维度 | 提升幅度 | 来源 |
|------|---------|------|
| 复杂多轮 Agent 任务准确率 | +35% | 阿里官方 |
| 长文本幻觉率 | −62% | 阿里官方 |
| 全栈代码开发完整性 | +40% | 阿里官方 |
| 多步骤办公工作流成功率 | 大幅优化（未量化） | 阿里官方 |

### 8.3 本项目相关优势（Qoder 擅长什么）

| 优势领域 | 具体表现 | 对本项目的价值 |
|---------|---------|---------------|
| **终端/工具链全流程编码** | Terminal-Bench 全球第一；长程 Agent 任务 1000+ 次工具调用 | 敌人 AI 多文件实现、房间系统装配、冒烟测试闭环 |
| **多文件工程重构** | SWE-bench Pro 国产第一；真实 GitHub issue 修复能力强 | 跨脚本接口变更（如 HealthComponent 接入所有实体）|
| **超长上下文** | 100 万 token 窗口 | 一次性读入全部 GDD + 代码 + 设计文档，保持全局一致性 |
| **中文理解与沟通** | 中文语境全球领先 | 与用户中文交互、中文设计文档精准理解 |
| **多 Agent 协同** | 专为多智能体长程自治优化 | 5-Agent 集群中稳定接收/交付任务、遵守交接协议 |
| **GDScript/游戏开发** | 前端/游戏开发实测满分（第三方七项全能测试） | Godot 4 场景搭建、GDScript 2.0 特性实现 |
| **指令遵循精度** | IFBench 79.1，工具调用格式遵循强 | 严格执行十荣十耻、QA Gate、数据驱动约束 |
| **性价比与响应速度** | 首包 <120ms，生成 ~200 tok/s | 高频迭代、快速冒烟、批量资产处理 |

### 8.4 已知短板与分工建议（诚实声明）

| 短板/风险 | 说明 | 建议分工 |
|----------|------|----------|
| 超长程架构规划 | 跨多里程碑的系统性规划、ADR 级决策，Opus 4.8 / Fable 5 更稳 | 架构决策 → Claude Code (Opus 4.8) |
| 极深推理链（如复杂 FSM 状态爆炸） | 官方建议推理重任务切 DeepSeek v4 | 敌人 FSM 核心设计可切 DeepSeek v4 验证 |
| 独立 benchmark 尚未公布 | 3.8 跑分均为官方声称，无第三方验证 | 以实际交付质量为准，Gate 验收把关 |
| 创意/美术设计 | 非模型强项 | UI 视觉 → Gemini 域；美术方向 → art-bible.md |
| 长程自主性（>数小时无人值守） | Fable 5 在多天异步任务上更强 | 需人类在环确认的节点不可跳过 |

### 8.5 最佳任务匹配（本项目路线图）

根据 MASTER-PLAN.md 分配，Qoder 主责版本：

| 版本 | 任务 | 匹配优势 |
|------|------|----------|
| v0.0.9–0.0.12 | 敌人 AI（Crawler/RifleGuard/Leech）+ 房间/门/转场 | 多文件工程 + Terminal-Bench 全流程 |
| v0.0.14–0.0.15 | 关卡装配 + 测试脚手架 | 超长上下文一致性 + 工具链闭环 |
| v0.0.24–0.0.25 | 集成联调 + 冒烟验证 | 快速迭代 + 指令遵循 + 冒烟测试 |

---

## 9. 版本路线图速览

| 版本 | 交付物 | 状态 |
|------|--------|------|
| v0.0.1 | 项目骨架 + 系统索引 + ADR | ✅ 完成 |
| v0.0.2 | 灰盒移动 | ✅ 完成 |
| v0.0.3 | 冲刺 + 穿越平台 | ✅ 完成 |
| v0.0.4 | 射击 + 弹道系统 | ✅ 完成 |
| v0.0.5 | 伤害 + 架势 + 处决 + Scatter Breach | ⬜ 待开始 |
| **v0.1.0** | **垂直切片（8房间/3敌/1Boss/全套美术）** | ⬜ 待开始 |
| v1.0.0 | 正式发布 | ⬜ 远期 |
