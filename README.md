# AI Engineering Skills Library v2.0.0

这是用于替换旧版的完整 Skill 库，面向 **Java / Spring Boot / MySQL / Flutter / DevOps / AI Engineering**。

本版从“平铺的专项工具”升级为两层：

- **角色级 Skill**：先决定谁负责这件事。
- **专项 Skill**：遇到专业问题再深入。

## 核心研发链路

```text
$product-manager
    ↓
$technical-architect
    ↓
$project-planner
    ↓
$java-backend-engineer / $flutter-feature-engineer
    ↓
$test-engineer
    ↓
$security-architect
    ↓
$release-manager
    ↓
$production-engineer
```

AI 功能在设计阶段加入 `$ai-architect`；复杂数据库加入 `$database-architect`；复杂 API 契约加入 `$api-architect`。

## 核心角色

- `$product-manager`
- `$technical-architect`
- `$project-planner`
- `$java-backend-engineer`
- `$flutter-architect`
- `$database-architect`
- `$api-architect`
- `$security-architect`
- `$test-engineer`
- `$release-manager`
- `$production-engineer`
- `$observability-engineer`
- `$ai-architect`

## Skill 总数

**55 个**。

## 安装到 Codex

建议源仓库放在：

```text
D:\AI\ai-skills
```

用户 Skills 安装到：

```text
$HOME/.agents/skills
```

Windows PowerShell：

```powershell
# 安装全部
.\scripts\install-all.ps1

# 只安装核心角色
.\scripts\install-core.ps1

# 校验
python .\scripts\validate_skills.py
```

安装脚本会把分类仓库中的 Skill 扁平复制到 `$HOME\.agents\skills\<skill-name>`。

## 使用原则

- 新功能（相册、纪念日、会员）通常是 **Task**，不是 Skill。
- 一个 Task 可以用多个 Skill；一个 Skill 可以跨很多 Task 和项目复用。
- 日常先调用角色级 Skill，专项问题再调用 review/debug Skill。
- 不需要一次记住全部 Skill。

详见 `SKILLS.md`、`WORKFLOWS.md` 和 `AGENTS.sample.md`。
