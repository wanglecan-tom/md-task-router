# Task Board (Codex)

> Status enum (Codex mode): `ready` | `in_progress` | `done` | `blocked`
> Rule: each Codex run processes only one `ready` task.

## [TASK-001] 初始化项目文档目录

- **Who**: Codex
- **Type**: simple
- **Priority**: P1
- **Status**: ready
- **Goal**: 创建 docs/README-overview.md 并写入 5 行项目介绍
- **Output**: docs/README-overview.md
- **Notes**: 首次演示任务

## [TASK-002] 检查安装脚本说明是否清晰

- **Who**: Codex
- **Type**: review
- **Priority**: P2
- **Status**: blocked
- **Goal**: 检查 README 安装步骤并提出修改建议
- **Output**: README 的改进建议列表
- **Notes**: 阻塞原因：等待 TASK-001 完成后再评审文档

## [TASK-003] 汇总今天变更记录

- **Who**: Codex
- **Type**: summary
- **Priority**: P3
- **Status**: done
- **Goal**: 生成今日变更摘要
- **Output**: docs/changelog-today.md
- **Notes**: 已完成示例任务
