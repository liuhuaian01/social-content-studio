# 质量门

交付前必须过三道检查：去 AI 味、质量评分、合规。对内使用，默认不写进对外稿。

## 使用顺序

1. 写完对外稿 → 用 [de-ai.md](de-ai.md) 扫 AI 味。
2. 用 [scorecard.md](scorecard.md) 打分，按类型过阈值。
3. 用 [compliance.md](compliance.md) 扫极限词 / 功效词 / 行业敏感词。
4. 任一项不过 → 回对应段修改，不交付。

## 文件

- [de-ai.md](de-ai.md) — AI 味识别、禁用词/句式、改写配方、分类型检查
- [scorecard.md](scorecard.md) — 10 维 0–5 分评分表 + 分类型阈值
- [compliance.md](compliance.md) — 广告法、功效词、行业敏感词、海外合规
- [example-scorecard.md](example-scorecard.md) — 3 条案例实测（2 通过 / 1 不通过 + 修改）
