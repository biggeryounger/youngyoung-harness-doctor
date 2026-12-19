# e2_pv_kit candidate task set

15 historical development tasks selected from `feature_list.json`, progress logs, and Git commits. This is a draft for the project-level Skill; copy it into the Skill installation directory only after task and verifier review.

`baseline_ref` is the parent of the first implementation commit selected for each task. `reference_completion` and `source_evidence` are curator-only metadata and must never be mounted in the evaluated agent workspace. Acceptance criteria come from the project ledger; they are not yet executable hidden verifiers. The source repository was read only.

This set is for historical replay only. Do not run these completed requests against current `e2_pv_kit` HEAD as new development tasks. A separate current-code task set requires a frozen snapshot and proof that each request is unmet before agent execution.

First E2E target: `e2pv-120` from `c3b03b2c4d4f92cd9995eddaa00c01a8827a9c7b`. Its public prompt was stripped of the root cause and repair recipe. The full taskset file includes curator-only metadata and must not be copied wholesale into the agent workspace.

Acceptance is intended to be deterministic. For every task, freeze a verifier that fails the historical baseline and passes the completed reference version, then run that same verifier on the agent result. Compare behavior, not patch identity; never use an LLM judge for task completion. The verifier and reference code are curator-only.

Each task now has a relative `verification_script` path under `verifiers/<task-id>/verify.sh`. These are fail-closed placeholders (`exit 2`) until deterministic checks are implemented and calibrated against the baseline and completed reference. `verification_status` must change only after that calibration.
