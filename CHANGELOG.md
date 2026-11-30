# Changelog

本 Skill 采用 [Semantic Versioning](https://semver.org/)：`MAJOR.MINOR.PATCH`。

- **MAJOR**：破坏性流程/片型约定变更
- **MINOR**：新增片型规则、交付模板、参考资料等（兼容）
- **PATCH**：措辞修正、反例补充、小修复

版本号写在 `SKILL.md` frontmatter 的 `metadata.version`；发版时同步本文件与 Git tag（如 `v1.0.0`）。

## [1.4.0] — 2026-11-30

### 兼容

- DeepSeek Harness：`whenToUse`、`user-invocable`；`agents/deepseek.md`；README 增加 `.dsh/skills` / `.agents/skills` 安装说明

### 文案与方法论

- 硬规则：懂用户不训用户；能短则短；句句依赖禁水文；不默认床品=夜
- `why-it-moves.md`：开放怎么想 + 语气；用户所授链仅为范例之一

## [1.3.2] — 2026-11-30

### 校正

- 用户所授思维链标为**范例之一**，禁止当成唯一公式写死；怎么想改为开放清单 + 多种切法说明

## [1.3.1] — 2026-11-30

### 方法论补全

- `why-it-moves.md` 补上**怎么想**：开放问题、双面范例链（非唯一）、水文判定
- 硬规则：用户讲思维方式时先吸收，禁止抢写旁白成稿

## [1.3.0] — 2026-11-30

### 补缺

- 明确「种草/打动」：产品与人必须结合；四条路径（理念价值观 / 功能×痛点 / 美学 / 材质认同）
- 新增 [why-it-moves.md](why-it-moves.md)；禁止「只卖货说明书」与「空态度假对立」

## [1.2.0] — 2026-11-27

### 补缺

- **发布账号**作为比语体更上游的硬规则：品牌官方号 / 个人号 / 店长·人设号等决定默认怎么说
- 新增 [account-voice.md](account-voice.md)；项目卡、第 2 段提问、对外片头、验收增加「发布账号」
- 明确：账号 × 语体 × 片型正交；未确认账号不写终稿

## [1.1.0] — 2026-11-27

### 吸收

- WorkBuddy `brand-oral-copy`：品牌旁白腔、八段骨架、收尾层级、五条自检、十一条错误档案、金太阳/羊绒纪语体与广告法定稿

### 增量文件

- `brand-oral.md` / `brand-oral-mistakes.md` / `brand-voice.md`

### 流程

- 第 2 段增加「语体」确认；T2/T3/T5 与验收增加品牌旁白轨
- 种草聊天腔与品牌旁白腔**分轨**，禁止串味
- 「不是…是…」细化为：禁空对仗踩人；品牌轨允许排除式开场

## [1.0.0] — 2026-11-26

首次正式版本。

### 能力

- 九段 SOP（理解→催资料→项目→目标→任务→执行→产出→验收→交付）
- 四片型：广告 / 口播种草（1–2 卖点）/ 材质讲解 / 调性美学
- 对内过程 ≠ 对外交付；缺资料必催
- Hook / 旁白×镜头 / 爆款公式 / 消费者语言
- 外部案例与 GitHub Skill 调研吸收（`references-external.md`）

### 资源

- `assets/icon.png`、`assets/icon-small.svg`
- `agents/openai.yaml`（展示名 / icon / 品牌色）
