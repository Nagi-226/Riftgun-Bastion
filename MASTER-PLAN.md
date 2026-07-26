# Riftgun Bastion — 集群总规划 · MASTER-PLAN

> **本文地位**:5-Agent 集群的**唯一结构/分工/路线图事实源**。日期 2026-07-25,架构师 Claude Code 产出(初稿 Opus 4.8;**同日切换 Opus 5**,定位微调见 §5.1)。
> **覆盖范围**:集群成员、模型分工、系统归属、CCGS 决策、v0.0.04→v0.0.30 路线图、Gate 节奏、协作交接、工具储备。
> **优先级**:凡涉及**集群结构与角色分工**,本文 > `AGENTS.md` 的 3-Agent 章节 > 各 per-agent 文件(KIMI/QODER/CODEX/CODEBUDDY.md)的角色段。凡涉及**游戏当前事实**(做到哪、能不能跑),仍按各文「信息冲突与事实优先级」:实际代码/Gate 记录 > 里程碑/指令 > 文档快照。凡涉及**行为**,一律 `AGENTS十荣十耻通用准则.md`(v1.1)。凡涉及**引擎/数据驱动**,仍 ADR-001/002。

---

## 0. 起点事实(四文件对齐确认)

- **当前归档版本**:v0.0.4 Pre-Alpha,`gate-v0.0.4.md` PASS(仅静态分析,**尚未跑过 Godot runtime**)。
- **工程体量**:6 脚本(~329 行)+ 4 场景 + 2 `.tres`,纯灰盒。
- **v0.0.4 Gate 遗留(必须在 v0.0.05 清)**:①弹道命中调用伤害接口 ②碰撞层防自伤 ③字符串属性访问→类型化引用 ④`reload_to_full()` 接线或明确延期。
- **架构变更**:项目从 3-Agent(Claude/Codex/**Gemini**)升级为 **5-Agent 集群**。Gemini 已离线,其 UI 视觉域**移交 Codebuddy 实装**(Codebuddy 自带 `godot-ui` 技能);`design/ui/` 现有 14 屏规格 + 12 支撑文档作为实装依据继续有效。

---

## 1. 集群成员与模型分工

> **验证状态(诚实声明 · 十荣十耻 #7/⑤)**:本次 `WebSearch` 网关三次 503 不可用,且 `kimi-k3 / Qwen3.8max-preview / GPT5.6-sol / GLM-5.2 / deepseek v4` 均无可核验发布信息(架构师换 Opus 5 后知识截止推进到 **2026-05**,复查结论不变)——**无法核实这些具体版本的当前跑分**。以下分工依据三项**可确证**的事实:①各 Agent 工具的原生能力(可从其文件/文档确认);②模型**家族**截至 2026-01 的公认强项;③用户明确告知的切换事实。**具体版本能力应由各 Agent 首次执行时自行验证,与本表冲突则报告。**

| Agent(工具) | 主模型 | 可切换? | 集群角色 | CCGS 角色帽 | 主责系统域 | 独有能力 |
|---|---|---|---|---|---|---|
| **Claude Code** | **Opus 5**(2026-07-25 起,原 Opus 4.8) | 固定 | **架构师 / 规划 / QA Gate** | Technical Director + Producer | 规划、ADR、Gate、跨 Agent 协调 | 长程规划、代码审查、对抗自检 |
| **Codex** | GPT5.6-sol | 固定 | **首席玩法工程 + 资产** | Lead Gameplay Programmer + Tech Artist | 核心运行时(战斗/伤害/架势/处决)、Boss、资产管线 | `generate2dsprite`/`generate2dmap`(**独占**) |
| **Kimi Code** | kimi-k3 | 固定 | **系统集成 + 数据/文档（+实现增援）** | Systems Integrator + Data Steward | GameState、`.tres`/`entities.yaml`、拾取、文档同步、本地化、集成测试 | 超长上下文通读 + 长程实现后备（SWE Marathon 档） |
| **Qoder** | Qwen3.8max-preview | ✅ DeepSeek v4 / Kimi 系 | **特性/敌人 + 工具工程** | AI/Gameplay Programmer + Tools | 敌人 AI(FSM)、房间/门/转场、关卡装配、测试脚手架 | 多模型灵活切换 |
| **Codebuddy** | GLM-5.2 | ✅ DeepSeek v4 / Kimi 系 | **UI/UX 实装 + 表现层** | UX Engineer + FX Programmer | HUD/画面、命中反馈/顿帧/震屏/破防 FX、`theme.tres` | `godot-ui` 技能 + 多模型切换 |

**模型家族依据(家族级,非版本级)**:
- **Claude/Opus** — 架构推理、指令遵循、审查最稳 → 定架构师与 Gate。
- **GPT/Codex** — OpenAI 自主编码代理,多文件实现、工具链、测试生成强 + 独占资产技能 → 首席实现。
- **Kimi/Moonshot** — 超长上下文、中文、大代码库/大文档通读 → 集成一致性、数据登记、文档、本地化。
- **Qwen/阿里** — 代码 + 多语言 + 数学推理;Qoder 为 agentic IDE → 敌人逻辑/特性/工具。
- **GLM/智谱** — 双语代码 + 工具/agentic;Codebuddy 有 `godot-ui` → UI 实装 + FX。
- **DeepSeek v4** — 推理 + 性价比 → Qoder/Codebuddy 处理**硬算法/FSM/平衡数学**时的切换目标。

**切换策略(利用用户给的事实)**:Qoder/Codebuddy 可按子任务重指模型——
- Qoder:常规敌人/房间用 Qwen;**敌人 FSM 状态迁移正确性、命中判定时序**等推理重任务 → 切 **DeepSeek v4**;大范围一致性重构 → 切 **Kimi**。
- Codebuddy:常规 UI/FX 用 GLM;**布局算法/动效缓动数学** → 切 **DeepSeek v4**;跨屏一致性核对 → 切 **Kimi**。

**Profile 复核(2026-07-25,四文件自报能力档案对齐)**:结构**维持**——档案验证 Codex=最强纯编码(→首席实现)、Codebuddy=前端 #1 + `godot-ui`(→UI)、Qoder=Terminal-Bench 档 + 官方自荐 FSM 切 DeepSeek(→敌人/工具)。两处微调:
- **Kimi 升为实现增援(surge)**:Kimi K3 自报 **SWE Marathon 长程 Agent 编码第 1**(自报基线为 Opus 4.8;无 Opus 5 对照数据,不据此改判),是集群最强「多步跨文件持续实现」档案;原窄角色的理由「1M 独家上下文」已失效(四家均 ~1M)。保留数据/文档/集成所有权,**追加**:Codex 饱和或战斗子系统可并行时,Kimi 为第一实现增援(分担 v0.0.06/07 或独立承接 v0.0.29)。
- **平衡数学挂 Codebuddy 顾问**:GLM-5.2 **AIME 99.2 / GPQA 91.2** 为集群最强数学档案;v0.0.29 伤害/架势/掉率公式由 Codebuddy 复核(Kimi 仍主责落地)。
- **⚠️ 诚实冲突(#7,不裁定)**:Kimi(LMArena Frontend 1679 Elo #1)与 Codebuddy(Code Arena 前端 #1,称超 Fable 5)**同时自称前端第 1**,均单方自报、基准命名未统一、无第三方交叉验证 → **不据此改 UI 归属**(Codebuddy 因 `godot-ui` + 表现层耦合仍主责);二者一致佐证集群前端充足,Kimi 可在 UI 高峰作后备。
- **置信度**:Qoder 3.8 全为官方自称、无独立 benchmark(最低置信,已由 FSM 切 DeepSeek + Gate 实测对冲);Codex 诚实拒绝虚构分数(其「很强」为自评,同以 Gate 校正)。

---

## 2. 系统归属矩阵

> SYS 编号以 `design/gdd/systems-index.md` 为准;下表按域归属,已确认的具体编号标注。

| 系统域 | SYS 范围 | 主责 | 备注 |
|---|---|---|---|
| 基础(输入/相机/物理/**GameState**) | SYS-001..005 | 已有 + **Kimi**(GameState SYS-005) | 玩家控制器已存在 |
| 核心战斗(武器/弹道/**Health/Posture/Execution**) | SYS-010..015 | **Codex** | Health=SYS-012 / Posture=SYS-013 / Execution=SYS-014 |
| 敌人 | SYS-020..023 | **Qoder** | 消费 Codex 的 Health/Posture 接口 |
| Boss(Spore Warden) | SYS-024 域 | **Codex** | 2 阶段 |
| 房间/门/拾取/精英升级 | SYS-025..028 | **Qoder**(房间/门)+ **Kimi**(拾取/升级) | — |
| 表现(HUD/画面/FX) | SYS-030..035 | **Codebuddy** | 依 `design/ui/` 规格实装 |
| Roguelite Meta | SYS-040..044 | 延后(v0.2.0+) | 不在垂直切片 |
| 全景(存档/菜单/设置/本地化/音频) | SYS-050..058 | 延后;音频钩子 v0.0.29 由 **Kimi** 起 | — |

---

## 3. CCGS 引入决策 → **选择性引入(ADOPT-SELECTIVE)**

**结论**:引入,但**只取用、不整包搬**。整包搬 50+ 角色 agent + 全套 hooks 到一个 solo 阶段的 5-Agent 项目 = 十荣十耻 ①Kitchen Sink / ②错误抽象,禁止。

| 采纳 | 内容 | 用途 |
|---|---|---|
| ✅ 模板 | milestone / ADR / level-design / hud-design / difficulty-curve / economy-model | 按需取用,不预搬 |
| ✅ 协作协议 | `collaborative-protocols/`(design / implementation / leadership 三份) | 直接映射本集群交接 |
| ✅ Gate 概念 | director-gates 思想 | 已落地为本项目 QA Gate(见 §4) |
| ✅ 角色帽 | agent-roster 角色定义 | 映射到 5 个真实 Agent(见 §1) |
| ❌ 不采纳 | 50+ agent 整包、强制 hooks 链、full director-gate 频率 | solo/lean 阶段过重 |

**升级触发**:v0.2.0 转 lean 模式时,再引入 hooks 子集(pre-commit-code-quality / pre-push-test-gate)。源:`E:\Open-Source Projects by others\Claude-Code-Game-Studios`。

---

## 4. 版本路线图 v0.0.05 → v0.0.30

> **计数说明**:v0.0.05–v0.0.29 = **25 个迭代小版本**(对齐用户「中间 25 个」),v0.0.30 = **垂直切片候选 + Major Gate → 晋升 v0.1.0**。锚点为显式的 **v0.0.30**。
> **版本号语义**:= 合入主干的**归档顺序**(串行,Gate 把关);各轨道可在 worktree **提前并行开发**,按号顺序在 Gate 合入。
> **每版第一步**:先补 `godot --headless --path game --import` + `--quit-after 120` runtime 冒烟(清 gate-v0.0.4 的 runtime 缺口),控制台零错零警告再继续。

### Phase A — 战斗核心 [Codex]
| 版本 | 交付 | SYS | 依赖 | 验收一句话 |
|---|---|---|---|---|
| v0.0.05 | HealthComponent + 弹道→伤害接线 + 碰撞层防自伤 | 012 | — | 弹道命中敌人扣血、玩家不自伤 |
| v0.0.06 | PostureComponent:积累/破防/恢复超时 + 破防可视钩子 | 013 | 05 | 架势清零进入破防态、可被下游读取 |
| v0.0.07 | Execution + 近战打断 + 奖励闭环;冲刺无敌接入受伤 | 014 | 06 | 破防敌人可处决、给弹药/护盾奖励 |
| v0.0.08 | Scatter Breach 霰弹 + 武器切换 + 类型化引用清理 + `reload_to_full` 接线 | 011 | 05 | 两武器节奏不同、字符串访问已消除 → **架构师 Gate #1** |

### Phase B — 敌人 [Qoder,FSM 建议切 DeepSeek v4]
| v0.0.09 | EnemyBrain FSM 基类 + 敌人挂 Health/Posture | 020 | 05-06 | 基类状态机可驱动占位敌人 |
| v0.0.10 | Rift Crawler | 021 | 09 | 地面追击敌,剪影可辨 |
| v0.0.11 | Rust Rifle Guard | 022 | 09 | 远程射击敌,剪影可辨 |
| v0.0.12 | Flying Leech | 023 | 09 | 飞行扑咬敌,剪影可辨 → **架构师 Gate #2** |

### Phase C — 房间与系统 [Qoder + Kimi]
| v0.0.13 | GameState:run 开始/进行/死亡/通关状态机 | 005 | — | 全局状态机驱动流程 [Kimi] |
| v0.0.14 | RoomController:进入→锁门→计清场→开门 | 025 | 09-12,13 | 清场后开门 [Qoder] |
| v0.0.15 | DoorSystem + 房间转场 | 026 | 14 | 可跨房间移动 [Qoder] |
| v0.0.16 | PickupSystem:弹药/血/Rift Cells 掉落 | 027 | 13 | 掉落可拾取入 GameState [Kimi] |
| v0.0.17 | 精英房 3 选 1 临时升级 | 028 | 16 | 可选一项生效 [Kimi] → **架构师 Gate #3** |

### Phase D — 核心 UI [Codebuddy,依 `design/ui/` 规格 + `godot-ui`]
| v0.0.18 | 生产 HUD(血/架势/武器/弹药,信号绑定)+ `theme.tres` 脚手架 | 030 | 05-06,13 | HUD 实时反映玩法数据 |
| v0.0.19 | 死亡画面 + 重开流程 | 031 | 13 | 死亡→可重开 |
| v0.0.20 | 通关画面 + run 统计 | 032 | 13 | 通关显示统计 → **架构师 Gate #4** |

### Phase E — 资产 [Codex 独占 Sprite Forge,可与 B/C/D 并行]
| v0.0.21 | 资产批 1:玩家 sheets + 武器/枪口/命中 FX,导入接线 | 033 | 08 | 玩家/武器美术替换灰盒 |
| v0.0.22 | 资产批 2:3 敌人 sheets + 破防辉光 FX | 034 | 12,21 | 敌人美术替换灰盒 |
| v0.0.23 | 地图:Outer Cell Block 视差(远/中/近/前景)+ 平台 + 危险物 + 门 | 035 | 22 | 关卡美术替换灰盒、高速可读 → **架构师 Gate #5** |

### Phase F — 关卡装配 [Qoder + Kimi]
| v0.0.24 | R01–R04 装配(美术 + 敌人布置) | — | 14-15,21-23 | 前 4 房可连续游玩 |
| v0.0.25 | R05–R07 + 精英房 + 调参 | — | 24 | 7 房贯通 |

### Phase G — Boss [Codex]
| v0.0.26 | Spore Warden P1:孢子弹幕 + 砸击 + Boss sheet | 024 | 07,23 | P1 可战可败 |
| v0.0.27 | Spore Warden P2:加速 + 召唤 Crawler + R08 Boss 房 | 024 | 26,25 | 2 阶段可通 → **架构师 Gate #6** |

### Phase H — 手感与整合
| v0.0.28 | 命中反馈:顿帧 + 震屏 + 破防 FX 打磨 | 033-035 | 27 | 每次命中有反馈 [Codebuddy] |
| v0.0.29 | 音效钩子(射/中/破/处决/死)+ 平衡/数据调参 | 050+ | 28 | 关键动作有声、难度曲线合理 [Kimi 起 + 全员数据] |
| **v0.0.30** | 全流程整合:R01→R08 冒烟 <5min + VS 验收清单 + `theme.tres` 终样式 | — | 全部 | **Major Gate → 晋升 v0.1.0 垂直切片** [全员] |

### Gate 节奏(两层,呼应「不轻易调用架构师」)
- **自检 Gate(每版本,executor 自跑)**:`godot --headless --path game --quit-after 120` 零错零警告 + AC 自验,记入交接单。**不需要 Claude 出场。**
- **架构师 Gate(阶段边界,Claude 出场 6 次)**:v0.0.08 / 12 / 17 / 20 / 23 / 27。
- **Major Gate(1 次)**:v0.0.30,全审计 → 晋升 v0.1.0。

### 并行轨道(集群价值:Gate #1 后 4 轨并行)
```
Gate#1(v0.0.08)后:
  α Codex     : 21→22→23(资产) ──→ 26→27(Boss)
  β Qoder     : 09→10→11→12(敌人) → 14→15(房间) → 24→25(装配)
  γ Kimi      : 13(状态) → 16(拾取) → 17(升级) → 29(音频/平衡)
  δ Codebuddy : 18→19→20(UI) → 28(手感)
各轨 worktree 开发,按版本号在 Gate 合入主干。
```

---

## 5. 协作与交接

- **工作流(用户指定)**:Claude 规划一轮 → 4 executor 按本文各自轨道执行到下一个架构师 Gate → **Claude 只在 Gate / 下一轮规划出场**,执行期间不被轻易调用。
- **交接单**:每版本完成按各 per-agent 文件 §「完成交接模板」(Gameplay Track / Temporary UI Track / Gate Request)提交。
- **越界红线**:资产生成 = Codex 独占(其余不用 `image_gen` 生成游戏资产);UI 视觉语言不重定义(依 `design/ui/`);ADR/里程碑/Gate 结论不绕过 Claude;不擅自 commit/push/reset。
- **冲突解决**:设计冲突→Claude 对 GDD 裁定;技术可行性→Codex 验证;视觉→`design/ui/` 规格 + `art-bible.md`;范围→Claude 守里程碑边界。

### 5.1 架构师定位微调(2026-07-25 · Opus 4.8 → Opus 5)

**不变的三项(用户「非必要不出动」原则不因模型变便宜而放松)**:

- **出场次数不变**:仍为 6 次架构师 Gate(v0.0.08/12/17/20/23/27) + 1 次 Major Gate(v0.0.30)。Opus 5 更便宜**不构成加密 Gate 的理由**——原设计约束是「避免架构师在环导致 executor 停摆 + 保住各 Agent 自检所有权」,与成本无关。
- **角色边界不变**:不写玩法代码(除明确的代码审查 / 调试请求);模型能力提升 ≠ 权限扩张。
- **事实纪律不变**:未跑过的验证不声称通过;无可核验来源的跑分不写入文档。

**微调的三项(把 Opus 5 的单次吞吐用在「减少出场」上,而非「增加出场」)**:

| # | 微调 | 具体做法 |
|---|---|---|
| 1 | **单次出场审计面加宽** | 由「单版本 diff 审查」升为「**整 Phase 审计**」:该阶段全部版本的 diff + 跨 Agent 接口一致性 + 冗余/耦合/性能/设计一致性,一次过完,不再需要中途补审。 |
| 2 | **规划轮合并进 Gate 出场** | 原「Gate 出场 + 另起一次规划轮出场」→ **同一次出场内**:先出 Gate 结论(PASS/FAIL + Fix Directive),紧接产出下一 Phase 全部版本的交接单。**净减少架构师出场次数。** |
| 3 | **Godot API 审查置信度提升** | 知识截止推进到 2026-05,Godot 4.6 代 API 审查更可靠;但仍以官方文档 + 实跑证据为准,不凭记忆断言节点/信号签名。 |

**结论**:定位(架构师 / 规划 / QA Gate)与出场频率**均维持原样**,只把每次出场的覆盖面做宽、并吞掉独立规划轮。

---

## 6. 技术储备 / 工具待办(Tool Backlog)

| 工具 | 状态 | 评估 | 触发引入条件 |
|---|---|---|---|
| **rtk**(rtk-ai/rtk) | 📌 记入,暂不装 | 有 Windows 二进制 + Claude Code hook;但 hook 只改写 Bash 调用,原生 Read/Grep/Glob 绕过,且无 godot runner 支持 → 当前收益有限 | 当 CLI 输出体量开始压占上下文时 |
| **Claude Security 插件 Beta** | 📌 记入待办 | 安全扫描 + 多 agent 验证 + 风格匹配补丁,不自动 commit | 进入 Production(v0.2.0+)有联网/存档/输入面时启用 |
| **CMA / 托管智能体平台** | 📌 记入待办 | skills 20→500、5 级思考、子代理流式、7 新 webhook | 若集群转向服务端托管编排时评估 |

---

## 7. 立即行动

**4 位 executor(现在起,按 §4 轨道)**:
1. 首步先跑 Godot runtime 冒烟补上 gate-v0.0.4 缺口。
2. Codex 开工 **v0.0.05**(战斗核心,清 4 项 Gate 遗留);其余按并行轨道在 worktree 预备。
3. 每版本自检 Gate + 交接单;架构师 Gate 前不越版本。

**架构师 Claude(待命)**:下次出场 = **v0.0.08 架构师 Gate #1**,该次出场内一并产出 Phase B(v0.0.09–12)交接单(§5.1 微调 #2)。

**源文件同步进度(消漂移)**:
- ✅ `AGENTS.md` 3-Agent→5-Agent(2026-07-25 完成)。
- ✅ `CLAUDE.md` Project Identity / Phase 状态 / Roadmap / QA Gate 两层 / Immediate Objective(2026-07-25 完成)。
- ✅ `CODEX.md` 角色段 + v0.0.05 粒度拆分 + UI 域移交 + Opus 5(2026-07-25 完成)。
- ⏳ `KIMI.md` / `QODER.md` / `CODEBUDDY.md`:角色段与「架构师 = Opus 4.8」字样待各 Agent 首次派单时随手更新;其**基准对比表以 Opus 4.8 为基线属历史快照,不改写**(无可核验 Opus 5 对照数据,改写即虚构)。
