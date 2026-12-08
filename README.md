# social-content-studio

<p align="center">
  <img src="assets/icon.png" width="128" height="128" alt="social-content-studio icon" />
</p>

<p align="center">
  <strong>专业的社交媒体内容创作 Skill</strong><br />
  不同行业、不同内容类型、不同创作场景，一个 Skill 搞定。
</p>

面向抖音、小红书、视频号等平台，为品牌与产品团队提供从策划、文案、口播、脚本到制作脚本的一站式内容创作能力，覆盖视频与图文、文章、新闻稿。

**版本：** `2.68.0` · **开发者：** 刘淮安 · **许可：** MIT · **兼容：** Cursor · WorkBuddy · Claude Code · Codex · DeepSeek Harness

---

## 它能做什么

- 文案策划与撰写：品牌主张、种草文案、产品解析、口播稿、旁白。
- 视频脚本与分镜：镜头、景别、运镜、空镜、人物调度。
- 制作脚本：机位、灯光、字幕、转场、特效、声音、交付规格。
- 平台适配：抖音 / 小红书 / 视频号的标题、封面、话题、时长。
- 合规与脱敏：广告法、行业敏感词、公司 / 产品 / 人名脱敏。
- 质量门：去 AI 味、10 维评分、合规扫描。

## 覆盖

| 维度 | 内容 |
|------|------|
| 行业 | 家居家纺 / 时尚服装 / 奢侈品 / 数码科技 / 互联网 / 护肤洗护 / 快消 / 功能性服装家纺 |
| 视频类型 | 品牌宣传片、故事片、创意短片、联名事件、产品宣传、介绍、攻防点、种草 |
| 解析类型 | 设计理念、设计风格、色彩、材质、美学 |
| 图文 / 文章 | 社媒图文、详情页、海报、标题封面、品牌新闻稿、深度文章 |
| 平台 | 抖音 / 小红书 / 视频号 + TikTok / Instagram / YouTube Shorts |
| 方法层 | 行业营销卡 / 思维工具 / 经验公式 / 质量门 |
| 交付模板 | 脚本、制作脚本、种草、解析、图文、新闻稿 |

## 快速开始

### 安装

```bash
# DeepSeek Harness（项目级推荐）
git clone https://github.com/liuhuaian01/social-content-studio.git .dsh/skills/social-content-studio

# 通用 CLI
npx skills add liuhuaian01/social-content-studio -g -y
```

也支持放到 `.agents/skills/social-content-studio/`、`~/.workbuddy/skills/`、`~/.claude/skills/`，或从 Cursor Agent Store 安装。

### 更新

已安装同名 Skill 时，优先“原地更新”，不要重复安装出新目录：

```bash
# 通过 skills CLI 安装的
npx skills update social-content-studio

# 通过 git clone 安装的
cd <你的 skill 目录>/social-content-studio && git pull
```

- 手动安装：覆盖**同一个** `social-content-studio/` 目录，不要新建版本目录。
- WorkBuddy：让它“更新已安装的 social-content-studio”，不要重新安装。
- 如果你之前装的是旧名 `social-product-video/`，先删除旧目录，再安装 / 更新为 `social-content-studio`，避免两个版本并存。

### 版本检查

版本写在 `VERSION` 与 `SKILL.md` 的 `metadata.version`；每次发版同步 `CHANGELOG.md` 并打 Git tag（如 `v1.5.0`）。

- 想知道有没有新版：运行 `npx skills update social-content-studio` 检查并更新，或对比 GitHub 最新 tag 与本机 `VERSION`。
- 更新后对照 [CHANGELOG.md](CHANGELOG.md) 看变更。

### 使用

- 「用 social-content-studio 写一条抖音种草，发品牌号」
- 「先确认账号和打动路径，再写五条选题」
- 「/social-content-studio」+ 产品 FAB

## 目录结构

```text
social-content-studio/
├── SKILL.md            # 入口 + 九段 SOP + 硬规则
├── scope.md            # 覆盖领域 / 内容类型 / 能力边界
├── localization.md     # 海外多语言改写与合规
├── industries/         # 行业卡
├── formats/            # 类型卡
├── templates/          # 交付模板
├── cases/              # 结构化案例库
├── quality/            # 质量门（去 AI 味 / 评分 / 合规）
├── thinking/           # 思维工具（品牌 / 产品 / 受众 / 内容策略）
├── formulas/           # 经验公式（品牌故事 / 攻防 / 解析 / 联名 / 图文 / 新闻稿）
├── why-it-moves.md     # 种草 / 打动 · 思维方式
├── brand-oral.md       # 品牌旁白口播
├── brand-voice.md      # 品牌语体与口径
├── ...                 # 其余参考文件
└── README.md
```

## 开源与共建

本 Skill 开源，欢迎开发者一起共建：补充行业卡、类型卡、模板与案例，直接提 Issue 或 PR。

贡献规范见 [CONTRIBUTING.md](CONTRIBUTING.md)。

> 案例库（`cases/`）是作者整理的可复用方法论，仅作内部参考与二次创作；未经授权，禁止单独打包、转售，或用于训练 / 蒸馏其他 AI 产品。引用请保留来源与作者。

## 许可

MIT License · 开发者：刘淮安。使用时请遵守各平台规则与广告合规要求；案例库另有上述使用约定。
