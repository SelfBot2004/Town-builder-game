# Repository Agent Rules

These rules apply to every AI agent and human contributor. The repository is the durable source of truth; chat history is not a substitute.

## Mandatory session-start gate

Before any repository inspection, planning, coding, testing or mutation at the start of every new session or after a context reset, read these files in this exact order and in full:

1. `AGENTS.md`
2. `docs/AI_HANDOVER.md`
3. `docs/AI_INSTRUCTIONS.md`

Then inspect the current branch/HEAD, latest CI/workflow runs, open issues and the exact unfinished task. Read relevant design, architecture, system, asset and QA documents before touching that area.

Do not rely on saved memory, summaries, previous chats or another agent's claim that these files were read. If any mandatory file is missing or cannot be read, stop repository work and report the blocker. The handover CI gate requires `docs/AI_HANDOVER.md` to change in every pushed commit and every pull request.

## Work rules

- Work on `development` or an explicitly approved child branch. `main` remains GitHub's default branch but is intentionally not the active development line; keep it untouched unless the user explicitly authorises a reviewed promotion. Do not change the default branch, push to `main`, merge PRs, delete branches or rewrite history without explicit user approval.
- Make small, coherent, reviewable commits. Do not bundle unrelated changes.
- Do not start implementation until Phase 0 decisions and dependencies for the proposed task are sufficiently resolved.
- Prefer a small, working, testable vertical slice over broad scaffolding.
- Keep simulation, rendering, UI, content data and persistence separate.
- Preserve Android-first and low-memory constraints; the target device class includes a Galaxy A15 5G with 4 GB RAM.
- Never invent test results, CI status, device performance, completed features, source facts, asset licences or research evidence.
- Do not claim build/export/install/device testing unless it was actually run and observed.
- Distinguish planned, implemented, automated-tested, device-tested and released work.
- Preserve historical failures. A new fix/result is appended; old failures are not erased.
- Respect third-party asset/code licences. Public availability is not permission to redistribute. Record source, author, licence, modifications and attribution for incorporated material.
- No irreversible save loss or permanent softlocks by design. Add validation and recovery paths for critical systems.
- Do not claim autonomous background work or guaranteed wake-ups after the session/app closes.

## Required records after meaningful work

Any agent changing code, data, research, tests, architecture or project scope must update the applicable records in the same coherent checkpoint:

- Append `docs/DEVELOPMENT_LOG.md`.
- Record every actual test/build/CI/device result, including failures, cancellations and tests not run, in `docs/QA_TEST_REGISTER.md`.
- Update `docs/SYSTEM_COMPLETION_MATRIX.md` for affected systems/features.
- Refresh `docs/AI_HANDOVER.md` with exact branch/commit, changed files, evidence, blockers and next action.
- Update `docs/ISSUE_REGISTER.md` and GitHub issue threads when issue state/evidence changes.
- Update the design/architecture/roadmap documents only when the actual approved specification changes.

A commit that changes code without the required project records is not a valid handover checkpoint. If records cannot be committed, disclose exact pending files and do not claim completion.

## User check-ins and checkpoint cadence

During an actively running development session, provide a useful factual check-in at least every 10 minutes: task, completed/current work, files changed, actual test outcomes, blockers and next action. Do not send empty progress messages.

At each checkpoint, commit coherent work where safe. If unfinished, label it WIP and state incomplete behaviour and risks. Immediately refresh the handover after each code commit. Before stopping or losing context, leave a final checkpoint.

The ten-minute cadence applies only while actively working in an open session. It does not imply background execution after the session ends.

## Issue lifecycle

- Search open and closed issues before creating a new issue.
- Create/reuse issues for material defects, failed acceptance criteria, blockers, data discrepancies or unresolved technical risks.
- Issues must state evidence, impact, reproduction/context, next actions and measurable acceptance criteria.
- Keep unresolved issues OPEN. Code written or tests added do not prove a fix.
- Link every fix with commit SHA, changed files, regression test and exact CI result.
- Close only when all acceptance criteria are verified.
- Maintain `docs/ISSUE_REGISTER.md` as the concise index.

## Status vocabulary

Use the exact statuses defined in `docs/AI_INSTRUCTIONS.md`. No feature is “complete” merely because files or scaffolding exist.