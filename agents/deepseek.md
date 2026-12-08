# DeepSeek Harness 兼容说明

本 Skill 为标准 Agent Skills 目录包：`social-content-studio/SKILL.md` + 同级相对路径参考文件。

## 发现要求（DeepSeek Harness）

- 技能名 kebab-case：`social-content-studio`（与目录名一致）  
- 仅**一层**发现：`…/skills/social-content-studio/SKILL.md`  
- Frontmatter 含 `name`、`description`；可选 `whenToUse`、`metadata`、`user-invocable`  
- 参考文件用相对路径引用（如 `why-it-moves.md`），由 Agent 按需读取  

## 推荐安装位置

| 范围 | 路径 |
|------|------|
| 项目级 | `<repo>/.dsh/skills/social-content-studio/` |
| 项目级（agents） | `<repo>/.agents/skills/social-content-studio/` |
| 用户级 | 将本仓库放入 Harness 配置的 `customSkillDirs`，或用户 skills 根下同名目录 |

```bash
# 示例：克隆到项目
git clone https://github.com/liuhuaian01/social-content-studio.git .dsh/skills/social-content-studio
```

勿把 `SKILL.md` 再嵌套多一层目录导致 Harness 扫不到。
