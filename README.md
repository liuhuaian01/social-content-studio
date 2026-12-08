# social-product-video

<p align="center">
  <img src="assets/icon.png" width="128" height="128" alt="social-product-video icon" />
</p>

面向抖音、小红书、视频号等平台的**多行业社交媒体内容营销** Agent Skill：覆盖品牌 / 产品 / 解析 / 口播 / 图文 / 文章 / 新闻稿，产出可拍可念的文案、口播、脚本与制作脚本。完整覆盖见 [scope.md](scope.md)。

**版本：** `1.4.0`（见 `CHANGELOG.md`） · **开发者：** 刘淮安  

**兼容：** Cursor · WorkBuddy · Claude Code · Codex · **DeepSeek Harness**（`.dsh/skills` / `.agents/skills`）

先定**发布账号**，再定语体；种草强调**产品与人结合**打动对方（路径不唯一）；禁水文、禁训人、禁无脑「床品=夜」。过程对内，交付对外。

## 覆盖

- **行业**：家居家纺 / 时尚服装 / 奢侈品 / 数码科技 / 互联网 / 护肤洗护 / 快消 / 功能性服装家纺。见 [industries/](industries/)。
- **内容类型**：品牌族 / 产品族 / 解析族 / 口播族 + 图文 / 文章 / 新闻稿。见 [formats/](formats/)。
- **交付模板**：脚本 / 种草 / 解析 / 图文 / 新闻稿。见 [templates/](templates/)。
- **案例库**：按片型拆解的可复用案例。见 [cases/](cases/)。

---

## 片型

| 片型 | 说明 |
|------|------|
| 广告宣传片 | 品牌调性、卖点与 CTA |
| 口播种草 | 聊天腔；1–2 卖点讲透 |
| 材质讲解 | 单材质深挖 |
| 调性美学片 | 主张 / 空镜 / 模特 |
| 品牌旁白口播 | 旁白腔；可八段骨架 |

## 目录

```
social-product-video/
├── SKILL.md
├── scope.md               # 行业 / 内容类型 / 能力边界
├── CHANGELOG.md
├── agents/
│   ├── openai.yaml
│   └── deepseek.md          # DeepSeek Harness 安装说明
├── assets/
│   ├── icon.png
│   └── icon-small.svg
├── industries/              # 行业卡
├── formats/                 # 类型卡
├── templates/               # 交付模板
├── cases/                   # 结构化案例库
│   └── product-style-preview/
├── why-it-moves.md          # 种草/打动 · 怎么想（开放，非唯一模板）
├── account-voice.md
├── brand-oral.md
├── brand-oral-mistakes.md
├── brand-voice.md
├── consumer-language.md
├── delivery.md
├── hooks-and-retention.md
├── viral-formulas.md
├── tonal-aesthetic.md
├── platforms.md
├── examples.md
├── sop-checklist.md
├── references-external.md
└── README.md
```

## 安装

### DeepSeek Harness

项目级（推荐）：

```bash
git clone https://github.com/liuhuaian01/social-product-video.git .dsh/skills/social-product-video
```

或放到 `.agents/skills/social-product-video/`。须为**单层**目录包（直接含 `SKILL.md`）。详见 `agents/deepseek.md`。

### WorkBuddy

```
请安装这个 Skill：
https://github.com/liuhuaian01/social-product-video
```

### 通用 CLI

```bash
npx skills add liuhuaian01/social-product-video -g -y
```

### 手动路径

| 平台 | 路径 |
|------|------|
| DeepSeek Harness | `.dsh/skills/social-product-video/` 或 `.agents/skills/…` |
| WorkBuddy | `~/.workbuddy/skills/social-product-video/` |
| Claude Code | `~/.claude/skills/social-product-video/` |
| Cursor | Agent Store / `.agents/skills/` / `.cursor/skills/` |

## 使用

- 「用 social-product-video 写一条抖音种草，发品牌号」
- 「先确认账号和打动路径，再写五条选题」
- 「/social-product-video」+ 产品 FAB

## 许可

开发者：刘淮安。使用时请遵守平台与广告合规要求。
