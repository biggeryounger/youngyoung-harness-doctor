# Youngyoung Harness Doctor

项目级 Skill，用于评估 coding agent 完成项目需求任务时的消耗健康。报告先展示本次 TaskRun 的指标和评分，再与预算及可比基准比较，最后给出诊断意见。

## 当前状态

仓库处于方案与实现准备阶段。架构方案见 [docs/HarnessDoctor-architecture-v0.3.docx](docs/HarnessDoctor-architecture-v0.3.docx)。尚无可运行的 CLI 或 Skill；请勿将本仓库视作已实现的评估平台。

## 已确定的边界

- 一份项目级 Skill 对应一个项目；安装配置时引导用户创建任务集，任务集存于 Skill 安装目录。
- agent 执行需求任务；平台负责接入、遥测、独立验收、评分和报告。
- 采集 agent 内对话轮次、模型调用、token、费用、耗时、工具调用、重试与回滚。
- 构建、测试、lint 是任务质量与环境证据，不是消耗健康分的主要维度。

开发验收门槛见 [docs/ACCEPTANCE.md](docs/ACCEPTANCE.md)。

Skill 配置中的 `oracle.repeats` 控制固定任务和 oracle 环境预检的重复次数，默认 5 次，可按项目修改。

首版交付必须在 OpenCode 和 Codex 上分别跑通真实端到端测评；具体门槛见验收标准。

## 开发入口

运行 `./init.sh` 检查仓库基本结构，阅读 `AGENTS.md`、`feature_list.json` 和 `progress.md` 后开始实现。当前验证只覆盖文档及仓库结构；代码落地后应替换为真实测试。
