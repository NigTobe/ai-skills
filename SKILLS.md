# Skill Index

Total: 55


## 00-orchestration

- `product-manager` **[CORE]** — 将模糊产品想法转化为可评审、可开发、可测试的产品方案；用于新功能、PRD、版本规划、用户流程、业务规则和验收标准。
- `project-planner` **[CORE]** — 把 PRD、技术方案和项目状态拆成适合 Codex 多任务窗口执行的 Task，定义顺序、依赖、范围、建议 Skill 和验收。
- `technical-architect` **[CORE]** — 把已确认产品需求转化为可实施技术方案；覆盖现状、模块、数据、API、权限、事务、一致性、并发、性能、安全、可观测性、部署和风险。

## 01-java-development

- `exception-root-cause` — Trace Java/Spring exception chains to the most likely root cause. Use for stack traces, startup failures, classpath conflicts, serialization errors, and nested exceptions.
- `java-backend-engineer` **[CORE]** — 在现有 Java/Spring 项目中按已确认需求和技术方案实现后端功能，强调复用、最小改动、事务、安全和测试。
- `java-code-review` — Review Java backend code for correctness, maintainability, concurrency, performance, security, and Spring/MyBatis usage. Use for PRs, git diffs, modules, or AI-generated Java code.
- `java-performance-review` — Analyze Java application performance risks in code. Use for high CPU, allocation pressure, slow endpoints, large loops, excessive serialization, blocking I/O, or thread-pool issues.
- `java-refactor` — Refactor Java code safely while preserving behavior. Use when code is complex, duplicated, tightly coupled, hard to test, or AI-generated code needs cleanup.
- `jvm-troubleshooting` — Diagnose JVM memory, GC, thread, deadlock, CPU, OOM, and startup issues. Use with heap/GC/thread data or production symptoms.

## 02-spring

- `spring-boot-review` — Review Spring Boot project structure, configuration, bean lifecycle, validation, async, scheduling, caching, observability, and production readiness.
- `spring-cloud-review` — Review Spring Cloud microservice integration including discovery, config, Feign, retries, timeouts, circuit breakers, gateways, and consistency.
- `spring-security-review` — Review Spring Security, JWT/session, RBAC, endpoint authorization, CORS/CSRF, password handling, token transport, and common API security issues.
- `spring-transaction-review` — Review Spring transaction boundaries and consistency. Use for @Transactional issues, rollback failures, self-invocation, distributed workflows, or DB consistency bugs.

## 03-database

- `database-architect` **[CORE]** — 负责业务数据建模、归属、生命周期、索引、容量、归档、分区/分表时机和一致性策略。
- `database-schema-review` — Review relational schema design for keys, types, constraints, indexing, lifecycle fields, auditability, and future scale.
- `mysql-index-review` — Review MySQL indexes against real query patterns. Use with CREATE TABLE, SQL, EXPLAIN, row counts, slow queries, or index proposals.
- `sql-optimization` — Optimize SQL for latency, rows examined, memory/temp usage, and scalability. Use for slow SELECT/UPDATE/DELETE, joins, pagination, aggregations, and batch operations.

## 04-architecture

- `high-concurrency-design` — Design/review high-concurrency Java systems around QPS, peak traffic, DB pressure, cache, queues, locks, rate limits and backpressure.
- `microservice-design-review` — Review service boundaries, APIs/events, data ownership, coupling, deployments, and operational cost for microservice architectures.
- `system-design-review` — Review a backend/system architecture for requirements fit, scalability, reliability, security, operability, cost, and evolution. Use for design docs and new systems.

## 05-api

- `api-architect` **[CORE]** — 负责系统级 API 资源模型、契约一致性、版本兼容、错误码、分页、幂等、认证授权和内外部边界。
- `api-design-review` — Review REST/HTTP API design for resource modeling, methods, validation, errors, idempotency, pagination, versioning, security, and compatibility.
- `api-document-generator` — 从真实 Controller/DTO/OpenAPI 或已确认契约生成可用于研发和联调的 API 文档。
- `api-test-generator` — 根据 API 契约生成接口测试矩阵、curl/Postman 示例和自动化测试建议，覆盖权限、边界和副作用。

## 06-client

- `flutter-architect` **[CORE]** — 负责 Flutter App 的目录、状态管理、网络层、路由、模型、缓存、上传、生命周期、性能和多端兼容设计。
- `flutter-feature-engineer` — 按已确认产品和 Flutter 架构在现有项目中实现 Model、Service、状态、页面、Widget、路由和测试。
- `product-prototype-review` — Review app/web prototypes for information architecture, navigation, task flow, hierarchy, states, consistency and implementation feasibility.

## 07-security

- `security-architect` **[CORE]** — 系统级安全架构评审，覆盖认证、授权、数据归属/IDOR、租户/relation 隔离、文件、WebSocket、Secret、第三方和隐私。

## 08-testing

- `test-engineer` **[CORE]** — 从需求、技术方案和实现生成完整测试策略，覆盖正常、异常、边界、权限、并发、接口、数据库、Flutter、真机和回归。

## 09-integration

- `file-storage-debug` — Diagnose object-storage and file upload/download issues across OSS/MinIO/S3-compatible systems.
- `ocr-integration-review` — Review OCR upload-recognition workflow for file validation, storage, OCR provider calls, result mapping, confidence/error handling, and security.
- `payment-integration-review` — Review payment/withdrawal/settlement integrations for signing, idempotency, callback verification, state machines, reconciliation and compensation.
- `redis-lock-review` — Review Redis distributed-lock usage for ownership, expiry, renewal, correctness, failure handling and idempotency.
- `third-party-api-review` — Review generic third-party API integrations for contracts, authentication, retries, rate limits, timeouts, idempotency and observability.
- `websocket-design-review` — Review WebSocket/IM connection, authentication, heartbeats, reconnect, ordering, deduplication, persistence and cluster fan-out design.

## 10-devops

- `docker-release-check` — Review Dockerfile/docker-compose/container runtime configuration before release. Use for Spring Boot services and supporting infra.
- `kubernetes-review` — Review Kubernetes deployment/service/config/probe/resource/autoscaling patterns for Java services.
- `maven-debug` — Diagnose Maven dependency resolution, mirror/repository, plugin, JDK, IDE embedder, classpath and cached-failure problems.
- `nginx-review` — Review Nginx reverse proxy/static serving/TLS/WebSocket/upload/download configuration.

## 11-production

- `incident-postmortem` — Create a blameless technical incident postmortem from logs, timeline, fixes, and impact.
- `observability-engineer` **[CORE]** — 设计系统级日志、Trace、Metrics、业务指标、Dashboard 和告警，使故障可发现、可定位、可量化。
- `observability-review` — Review logs, metrics, traces, dashboards and alerts for a Java/Spring service.
- `production-engineer` **[CORE]** — 生产故障总控，从客户端/网络/Nginx/容器/Spring/JVM/MySQL/Redis/对象存储/第三方端到端定位和恢复。
- `production-log-analysis` — Analyze production logs to locate root cause, affected request path, timeline, impact, and fix. Use with traceId, exceptions, latency logs, or distributed-service logs.
- `release-manager` **[CORE]** — 发布总控：版本、Git diff、DB migration、配置/Secret、构建测试、部署、Smoke Test、监控、回滚和 GO/NO-GO。
- `release-readiness` — Perform production release readiness review across code, DB, config, migrations, dependencies, rollback, observability and operations.

## 12-ai-engineering

- `agent-workflow-design` — Design/review an AI agent workflow with goals, tools, planning, state, memory, approval points, retries, cost and evaluation.
- `ai-architect` **[CORE]** — AI 系统总架构：判断是否需要 LLM、RAG、Agent、MCP、Memory、Workflow，并设计模型、工具、数据、评测、成本、安全和降级。
- `ai-evaluation-review` — Design evaluation for RAG/agents/LLM features using representative datasets, task metrics, regression tests and failure analysis.
- `mcp-server-review` — Review or design an MCP server for clear tool contracts, resource design, permissions, auth, errors, observability, and safe integration with agents.
- `prompt-workflow-review` — Review prompts and multi-step LLM instructions for clarity, constraints, tool use, context efficiency and testability.
- `rag-design-review` — Review RAG systems end to end: ingestion, parsing, chunking, embeddings, vector store, retrieval, reranking, context construction, citations and evaluation.

## 13-product

- `requirement-analysis` — Turn a rough product requirement into clear scope, user stories, business rules, edge cases, API/data implications, and acceptance criteria.

## 99-meta

- `skill-creator` — Create a reusable Agent Skill for a recurring workflow. Use when a task is repeated, has stable steps, strict outputs, or reusable quality checks.
- `skill-reviewer` — Review an existing SKILL.md for trigger quality, completeness, ambiguity, safety, modularity, and output consistency.