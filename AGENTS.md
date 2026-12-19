# Agent working guide

1. Read `README.md`, `docs/HarnessDoctor-architecture-v0.3.docx`, `feature_list.json`, and `progress.md` before implementation.
2. Run `./init.sh` at session start and before reporting completion.
3. Work on one active feature from `feature_list.json`; record evidence in `progress.md` and update feature status.
4. Preserve the product boundary: project-level Skill, task set under its install directory, agent task execution measured separately from platform work.
5. Do not claim CLI, Skill, scoring, or Harbor integration works until executable checks prove it.
6. Before handoff, update `session-handoff.md` with the next concrete action and any failing check.

## Startup Workflow

1. Confirm repository root with `pwd`.
2. Read `README.md`, `docs/ACCEPTANCE.md`, architecture document, `feature_list.json`, and `progress.md`.
3. Run `./init.sh` and review recent commits.
4. Pick exactly one unfinished feature and record it as active.

## Working Rules and Scope

- One feature at a time. Follow `dependencies` in `feature_list.json`.
- Do not expand scope beyond the active feature's `done_when` criterion.
- Keep project facts in docs and verification evidence in `progress.md`.

## Definition of Done

- Target behavior implemented and its `done_when` criterion met.
- Relevant tests and static checks run successfully; record command and result.
- Update feature status and evidence before claiming completion.
- Repository remains restartable with `./init.sh`.

## End of Session

1. Update `progress.md` and `feature_list.json`.
2. Record changed files, blockers, verification, and next action in `session-handoff.md`.
3. Run `./init.sh`; leave a clean restart path.
