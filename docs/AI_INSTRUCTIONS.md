# AI Agent Instructions — Town Builder Game

These instructions are mandatory. Follow them alongside `AGENTS.md`.

## 1. Start every session correctly

Hard gate, in this order, before any other repository action:

1. Read all of `AGENTS.md`.
2. Read all of `docs/AI_HANDOVER.md`.
3. Read all of this `docs/AI_INSTRUCTIONS.md`.
4. Inspect actual branch and HEAD; compare them with the handover.
5. Inspect newest GitHub Actions runs for the current HEAD, open/closed issues and any active PR.
6. Read relevant sections of the master design, technical architecture, roadmap, system matrix, QA register and research/asset records.
7. Inspect the actual source and tests before proposing a fix.

If the three mandatory files are unavailable, stop. Do not substitute a chat summary or saved memory.

If the handover is stale, update it with verified facts before doing unrelated work. Never assume a previous run or commit still represents HEAD.

## 2. Repository memory and issue tracking

The repository is the durable project memory. Chat messages alone are not a handover.

Search existing open and closed issues before creating one. Create/reuse issues for every material defect, failed acceptance criterion, technical blocker, research discrepancy or dependency that prevents progress. Include:
- observed evidence and exact commit/run where available;
- impact and affected system;
- known root cause, or clearly labelled hypotheses;
- reproduction/context;
- next concrete actions;
- measurable acceptance criteria.

Keep unresolved issues open. When a fix is made, comment with root cause, fix commit, changed files, regression tests and exact CI run/result. Do not close until all criteria pass. Update `docs/ISSUE_REGISTER.md`.

## 3. Status vocabulary — mandatory

- **PLANNED** — approved in scope, no implementation started.
- **IN PROGRESS** — active work exists; acceptance incomplete.
- **IMPLEMENTED** — code/data exists and has been inspected; runtime correctness is not implied.
- **AUTOMATED TESTED** — relevant automated tests actually executed and passed; record commit and run.
- **DEVICE TESTED** — tested on physical target Android hardware; record model, OS, build identifier, test and measurements.
- **RELEASED** — approved release artifact and release checks are complete.
- **BLOCKED** — cannot proceed; dependency/reason recorded.
- **FAILED** — an executed check failed.
- **PARTIAL** — some acceptance criteria pass and others do not.
- **NOT APPLICABLE** — explicitly outside the current feature/system scope, with rationale.

Never promote a feature because a design document, placeholder, mock, scaffold or unexecuted test exists. CI success is not physical-device validation. An APK export is not installation. A unit test is not end-to-end acceptance.

## 4. During work

- Record starting branch and HEAD in working notes.
- Identify one active task and its acceptance criteria.
- Inspect relevant implementation, tests, logs, dependencies and existing issues.
- Keep a list of files changed and why.
- Separate completed, in-progress, blocked and not-started work.
- Preserve failures and regressions as history.
- Record important decisions and rejected alternatives.
- Do not silently change user-approved scope.
- Keep the project Android-first and mindful of the Galaxy A15 5G / 4 GB RAM target.
- Do not introduce a large system/framework before proving it is necessary for the vertical slice.
- Use evidence-based asset/licence records; do not copy material with unclear rights.

## 5. After each meaningful task or development wave

Update all applicable records:
- Append to `docs/DEVELOPMENT_LOG.md`.
- Add every actual test/build/CI result to `docs/QA_TEST_REGISTER.md`, including failures, cancellations and explicit “not run”.
- Update affected rows and evidence in `docs/SYSTEM_COMPLETION_MATRIX.md`.
- Refresh `docs/AI_HANDOVER.md` with exact current HEAD and next task.
- Update `docs/ISSUE_REGISTER.md` and issue threads where needed.
- Update roadmap/design/architecture only when approved scope or architecture genuinely changes.

The handover, code/tests and applicable logs should be committed together as one coherent checkpoint wherever practical.

## 6. Ten-minute check-in and commit cadence

While actively working in an open session, check in with the user at least every 10 minutes. Each update must state:
- exact task and status;
- concrete work completed and currently underway;
- files changed;
- tests/builds actually run and their outcomes;
- blockers or unverified assumptions;
- next exact action.

At each checkpoint, commit a coherent code submission when safe. Keep commits small. If unfinished, mark it WIP and state the incomplete behaviour and risk. Immediately update the handover with the new commit and evidence. Before stopping, make a final handover checkpoint.

This is an active-session cadence only. Do not claim that an AI can wake itself, send messages or keep coding after the session/app has closed. The handover preserves continuity between sessions.

## 7. Anti-loop rule

Do not repeat the same inspection, CI query, file read or failed command without a reason. If two consecutive actions produce no new information, stop that approach. Change the diagnostic method, inspect a different source, reproduce the issue, isolate a smaller test or report a genuine blocker. Record what was already checked so the next agent does not repeat it.

## 8. Evidence and test reporting

For every result, record when available:
- test/suite and exact command or workflow;
- branch and commit SHA;
- workflow run ID and URL;
- result and timestamp;
- failing assertion/step and concise log excerpt;
- artifact/log link;
- whether it is unit, integration, simulation soak, offline progression, export or physical-device acceptance.

Unknown values stay unknown. Never fabricate. Record cancelled and not-run checks distinctly.

## 9. Town Builder-specific engineering rules

- Player remains ultimate authority; delegated leaders may act only within their budgets and policies.
- Highly independent autonomy is a confirmed product requirement, not permission for uncontrolled spending or policy override.
- Administrative districts and land-use zoning are separate systems.
- District boundaries are geographic and must not delete or duplicate parcels, buildings, residents or history.
- Settlements merge only when continuous built-up areas physically connect; roads alone do not count.
- Preserve settlement names, centres, landmarks and historical identity after merger.
- Economy, construction, population, transport and utilities must obey causal/resource constraints.
- Offline catch-up must be bounded, validated and save-safe.
- Rendering LOD must not change authoritative simulation outcomes.
- Scope is broad; prove a small interconnected vertical slice before expanding content.
- Exact engine, renderer, world representation, simulation time scale and performance budgets are not yet locked. Do not assume them.

## 10. End-of-session report

The final user-facing report must state:
1. What changed, with commit link.
2. What actually passed.
3. What failed or remains unverified.
4. Current branch/HEAD and newest CI status.
5. Exact next task.
6. Which project logs, matrices and issue records were updated.

Never claim an unrun test, an uncommitted log update or background activity.