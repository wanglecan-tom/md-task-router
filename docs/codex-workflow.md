# ChatGPT Codex 工作流（新手版）

本教程教你如何在 **不依赖 Claude Code CLI** 的情况下，把本项目当作 AI 任务面板使用。

## 1) 你会得到什么

- 一个纯 Markdown 的任务面板：`task-board.md`
- 一个可重复使用的 Codex 执行提示词：`prompts/codex-task-check.md`
- 一个简单可控的状态流转：
  - `ready` → `in_progress` → `done`
  - 或 `ready` → `in_progress` → `blocked`

> 规则：每次 Codex 只处理一个 `ready` 任务。

---

## 2) 初始化

1. 打开仓库根目录的 `task-board.md`，按你的需求修改任务。
2. 保留状态字段为以下四种之一：
   - `ready`
   - `in_progress`
   - `done`
   - `blocked`
3. 准备好后，确保至少有一个任务是 `ready`。
4. 如果你在 ChatGPT Codex Web 中使用本项目：不需要执行任何本地 `bash` 命令。

---

## 3) 在 Codex 中触发一次执行

1. 打开 `prompts/codex-task-check.md`。
2. 将全文粘贴到 Codex 对话中。
3. 补充一句：
   - “请按提示词处理当前仓库任务面板。”
4. Codex 会：
   - 读取 `task-board.md`
   - 选择第一个 `ready` 任务
   - 将其改为 `in_progress`
   - 执行任务
   - 最终改为 `done` 或 `blocked`
5. 你确认结果后，再触发下一轮（下一轮仍只处理一个 `ready`）。

---

## 4) 推荐日常节奏

- 第一步：你手动整理任务（定义优先级、验收标准）。
- 第二步：让 Codex 跑一轮（只做一个 ready）。
- 第三步：检查结果；如满意，再触发下一轮。

这样可以保证每次改动可审计、可回滚、可复盘。

---

## 5) 常见问题

### Q1: 没有 `ready` 任务会怎样？
Codex 应返回“无 ready 任务，本次不执行”，并且不修改文件。

### Q2: 一个任务失败怎么办？
把状态设为 `blocked`，并写清阻塞原因（依赖缺失、权限问题、需求不清等）。

### Q3: 可以一次做多个任务吗？
本工作流默认不建议。请保持“每次只处理一个 ready”，以降低上下文漂移和误改风险。

---

## 6) 与 Claude 自动监听方案的关系

本仓库原有的 watcher + launchd + Claude CLI 自动执行链路仍然保留，适合你后续升级为全自动模式。

如果你当前没有 Claude CLI，就按本文档的 Codex 手动触发模式使用即可。
