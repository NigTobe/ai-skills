---
name: java-performance-review
description: Analyze Java application performance risks in code. Use for high CPU, allocation pressure, slow endpoints, large loops, excessive serialization, blocking I/O, or thread-pool issues.
metadata:
  version: "1.0.0"
  language: zh-CN
---

# java-performance-review

## 目标

Analyze Java application performance risks in code. Use for high CPU, allocation pressure, slow endpoints, large loops, excessive serialization, blocking I/O, or thread-pool issues.

## 输入

- Hot-path code
- Traffic/QPS if known
- Latency/CPU/memory symptoms
- Profiling or logs if available

如果关键输入缺失：先使用现有信息完成能够可靠完成的部分；只有当缺失信息会实质改变结论时，才提出最少量的补充问题。

## 执行步骤

1. Establish the critical path and expected workload.
2. Check algorithmic complexity, repeated scans, copying, boxing, regex, serialization, and unnecessary allocations.
3. Check blocking I/O, connection pools, executor configuration, queue growth, and contention.
4. Check cache usage and accidental cache stampede or penetration.
5. Check JDBC/ORM query counts and result sizes.
6. Prioritize changes by expected impact and validation difficulty.
7. Define benchmark/profiling plan before and after changes.

## 允许使用的工具

- 读取当前仓库中的源码、配置、文档、构建文件和日志。
- 使用项目已有的构建、测试、静态检查和诊断命令进行验证。
- 对不会修改生产数据的只读分析命令优先执行。
- 需要写入或修改代码时，仅修改完成任务所必需的文件，并保持改动聚焦。

## 禁止操作

- Do not claim numerical speedups without measurements.
- Prefer measurement-driven fixes over micro-optimizations.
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
