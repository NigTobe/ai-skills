# AI Engineering Skills

面向 Java / Spring / MySQL / 架构 / DevOps / 生产排障 / AI Engineering 的可复用 Agent Skills。

本仓库共包含 **39 个 Skill**。每个 Skill 都以独立目录保存，并包含 `SKILL.md`。

## 为什么这样组织

Skill 应该聚焦一个稳定、可重复的工作流，而不是把所有开发工作写进一个超级 Prompt。官方对 Skills 的定位也是：名称与描述用于判断何时使用，`SKILL.md` 负责具体工作流，并可搭配模板、示例、规范或工具资源。

## 目录

- `01-java-development`：Java 代码审查、重构、性能、JVM、异常分析
- `02-spring`：Spring Boot、事务、安全、Spring Cloud
- `03-database`：MySQL 索引、SQL 优化、表设计
- `04-architecture`：系统设计、高并发、微服务、API
- `05-devops`：Docker、Kubernetes、Nginx、Maven
- `06-production`：日志分析、事故复盘、发布检查、可观测性
- `07-integration`：Redis 锁、WebSocket、对象存储、支付、第三方 API、OCR
- `08-ai-engineering`：RAG、Agent、MCP、AI Eval、Prompt Workflow
- `09-product`：需求分析、产品原型评审
- `10-meta-skills`：创建和评审 Skill

## 推荐优先启用

1. `java-code-review`
2. `mysql-index-review`
3. `spring-security-review`
4. `spring-transaction-review`
5. `production-log-analysis`
6. `docker-release-check`
7. `redis-lock-review`
8. `websocket-design-review`
9. `system-design-review`
10. `rag-design-review` / `agent-workflow-design`

## SKILL.md 约定

每个 Skill 包含：

- YAML frontmatter：`name`、`description`、版本等元数据
- 目标
- 输入
- 执行步骤
- 工具使用约束
- 禁止操作
- 严重程度
- 输出格式
- 最终验收

## 使用原则

- 小而专：一个 Skill 解决一类稳定任务。
- 可验证：每个结论都应该能对应源码、日志、SQL、配置或明确假设。
- 可组合：例如发布前可组合 `java-code-review` + `mysql-index-review` + `docker-release-check` + `release-readiness`。
- 不伪造：没有运行测试，就明确写“未运行”，不能假装通过。
- 高风险动作默认只读分析；涉及生产写操作、真实资金、删除等必须额外确认。

## 示例调用

```text
使用 java-code-review 审查当前 git diff，重点检查事务、并发、SQL 和安全问题，输出 P0-P3 报告。
```

```text
使用 production-log-analysis 分析这批日志，根据 traceId 构建调用链，找出第一故障点并给修复和验证方案。
```

```text
使用 mysql-index-review 分析这条 SQL、表结构和 EXPLAIN，给出最小索引调整方案。
```
