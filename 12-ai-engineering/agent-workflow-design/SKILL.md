---
name: agent-workflow-design
description: Design/review an AI agent workflow with goals, tools, planning, state, memory, approval points, retries, cost and evaluation.
metadata:
  version: "1.0.0"
  language: zh-CN
---

# agent-workflow-design

## 目标

Design/review an AI agent workflow with goals, tools, planning, state, memory, approval points, retries, cost and evaluation.

## 输入

- Use case
- Available tools/APIs
- Risk level
- Latency/cost constraints

如果关键输入缺失：先使用现有信息完成能够可靠完成的部分；只有当缺失信息会实质改变结论时，才提出最少量的补充问题。

## 执行步骤

1. Define exact job-to-be-done and success/failure states.
2. Separate deterministic workflow steps from model decisions.
3. Define tools with narrow schemas and permissions.
4. Define state/memory lifecycle and what must not be persisted.
5. Define approval/confirmation points for high-impact actions.
6. Define retry, timeout, loop and budget limits.
7. Define traceability and evaluation cases.

## 允许使用的工具

- 读取当前仓库中的源码、配置、文档、构建文件和日志。
- 使用项目已有的构建、测试、静态检查和诊断命令进行验证。
- 对不会修改生产数据的只读分析命令优先执行。
- 需要写入或修改代码时，仅修改完成任务所必需的文件，并保持改动聚焦。

## 禁止操作

- Do not use an autonomous loop when a deterministic workflow suffices.
- Apply least privilege to tools.
- Require explicit approval for destructive/high-impact writes unless the product already has a trusted confirmation mechanism.
- 不伪造测试、命令执行结果、日志或性能数据。
- 不在未经明确授权时操作生产环境、生产数据库或真实第三方资金接口。
- 不输出密码、Token、私钥、AccessKey 等敏感信息；发现时使用脱敏形式。

## 严重程度

- **P0 / Blocker**：可能导致安全事件、资金/数据错误、生产不可用或不可逆损坏。
- **P1 / High**：高概率导致故障、数据不一致、明显性能问题或严重维护风险。
- **P2 / Medium**：需要修改，但通常不会立即造成严重事故。
- **P3 / Low**：可维护性、可读性或后续优化建议。

## 输出格式

默认输出结构化的评审/分析报告，至少包含：

1. **结论摘要**：3-8 条最重要发现。
2. **发现清单**：严重程度、位置/证据、原因、影响、修复建议。
3. **建议修改**：给出必要的代码、SQL、配置或伪代码示例。
4. **验证方案**：如何证明问题已修复。
5. **剩余风险/未知项**：明确说明无法确认的内容。

## 最终验收

- All conclusions are supported by provided code, logs, configuration, plans, or clearly labeled assumptions.
- Critical risks are listed before cosmetic suggestions.
- Recommendations are actionable and include verification steps.
- Unknown or missing information is called out explicitly.
