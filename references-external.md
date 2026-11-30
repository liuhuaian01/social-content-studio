# 外部案例与 GitHub Skill 调研备忘

调研日期：2026-11。下列为可参考来源；**已吸收进本 Skill 的规则**见文末「已落地」；未吸收的仅作扩展阅读。

## 一、GitHub / Agent Skills（与口播·短视频·种草相关）

| 仓库 / Skill | 价值 | 与本 Skill 关系 |
|--------------|------|-----------------|
| [mohitagw15856/pm-claude-skills · douyin-script](https://github.com/mohitagw15856/pm-claude-skills) | Hook→Promise→Body→Payoff→Close；无声也可懂的钩子；2–4s 切镜；语速约 4–5 字/秒；三套 Hook；合规表 | **已吸收**结构节拍与无声钩子、切镜节奏 |
| [xixihhhh/clipforge · script-judges](https://github.com/xixihhhh/clipforge) | 四法官：节奏/口语/新鲜/结构；先撕稿再生成；忌「大家好」；忌金句说教收尾；用真人转录校准口语 | **已吸收**四维验收；与「过程对内」一致 |
| [CatCatUncle/openworkbuddy · promo-video](https://github.com/CatCatUncle/openworkbuddy) | 表单一次定时长画幅；一口播一事；不编造功效；多平台文案分发 | 广告片可参考；成片工具链非本 Skill 范围 |
| [dontbesilent2025/dbskill · writing-rules](https://github.com/dontbesilent2025/dbskill) | 陌生人独立看懂；日常说法；**内部术语不对用户展示** | 与 delivery「过程≠交付」同向，已对齐 |
| [vivy-yi/xiaohongshu-skills](https://github.com/vivy-yi/xiaohongshu-skills) | 小红书运营大全（选题、互动、电商、规则等约百余 skill） | 偏运营/自动化，**不整包并入**；需要时按任务外挂 |
| 各类 xiaohongshu-skill（发布/爬取/封面） | Playwright 发帖、封面生成等 | 工具型，与文案策划正交 |

## 二、平台侧 / 创作方法（国内外常见框架）

| 来源脉络 | 要点 | 吸收方式 |
|----------|------|----------|
| 抖音创作中心类「反常钩子+递进+情绪落点」 | 已在 [viral-formulas.md](viral-formulas.md) | 已有 |
| 国际短视频通用 | Scroll-stop hook；每几秒微转折（类 MrBeast「pattern interrupt」）；开场承诺必须兑现 | 并入 Hook/完播 |
| 经典文案骨架 | PAS（问题-激化-解决）、AIDA；UGC 更常用「结果前置 / 反差 / 提问」 | 种草用 PAS 变体即可，勿写成软文 |
| Alex Hormozi 等 | 强价值承诺、具体数字与场景 | 材质讲解/种草「可信锚」时可用，禁虚标 |
| 小红书种草实践 | 场景共鸣→体验细节→轻结论；收藏向；少硬广腔 | 已在 platforms + 种草 1–2 卖点 |

## 三、建议不整包合并的

- 纯发布自动化、爬虫、数字人成片流水线：能力不同，保持外挂。  
- 把「所有小红书运营 skill」灌进本仓库：会冲淡产品视频策划主线。  
- 照搬英文硬广口号腔：与本 Skill 口语、禁 AI 腔冲突。

## 四、已落地（写入本 Skill 的增量）

见 [viral-formulas.md](viral-formulas.md)「外部吸收」与 [hooks-and-retention.md](hooks-and-retention.md) 四维口播验收。

## 五、WorkBuddy · brand-oral-copy（2026-11 吸收）

| 来源 | 价值 | 落地 |
|------|------|------|
| `~/.workbuddy/skills/brand-oral-copy`（作者：小章鱼） | 旁白腔 vs 聊天腔；40s 八段骨架；一条一选题；收尾总纲/分条/末条；五条自检；十一条带原句的实踩错误；金太阳/羊绒纪语体与广告法；定稿 01–04 | [brand-oral.md](brand-oral.md)、[brand-oral-mistakes.md](brand-oral-mistakes.md)、[brand-voice.md](brand-voice.md)；主流程语体分轨 |

**刻意保留分轨**：不把全 Skill 改成只写旁白腔；种草仍走消费者语言。共性规则（不踩友工艺、不复述画面、不编造）两边共用。

## 六、发布账号维（2026-11 补缺）

实操反馈：仅有语体分轨仍不够，须先问**内容发在品牌官方号还是个人号**。落地见 [account-voice.md](account-voice.md)（v1.2.0）。

## 七、打动与文案水位（2026-11）

- 种草=打动；产品×人；路径开放 → [why-it-moves.md](why-it-moves.md)  
- 懂用户、禁水文、禁训人、禁默认夜 → SKILL / delivery v1.4.0  

## 八、DeepSeek Harness

官方发现：目录包 `skills/<name>/SKILL.md` 单层；frontmatter `name`+`description`，可选 `whenToUse`。见 [deepseek-harness skills docs](https://github.com/deepseek-ai/deepseek-harness/blob/master/docs/subsystems/skills.md) 与本仓库 `agents/deepseek.md`。
