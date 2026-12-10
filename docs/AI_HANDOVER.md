# Live AI Handover — Town Builder Game

> **Mandatory start gate:** Read `AGENTS.md`, then this file in full, then `docs/AI_INSTRUCTIONS.md` in full before any other repository action. Refresh the real branch/HEAD, newest CI and issues. Do not rely on chat history or this handover's old snapshot.

## Current checkpoint

- Repository: https://github.com/SelfBot2004/Town-builder-game
- Working branch: `main` (default branch at initial setup; create/use `development` for implementation work).
- Latest verified pre-handover documentation correction: [f295c32](https://github.com/SelfBot2004/Town-builder-game/commit/f295c323ecce98e0012d0579643c74f1aec90ac2). Full operating rules and registers were corrected/verified in commits [3d13ca1](https://github.com/SelfBot2004/Town-builder-game/commit/3d13ca14bf343e094b32ac2468a20d5e8bbddde2), [9e03c4e](https://github.com/SelfBot2004/Town-builder-game/commit/9e03c4ef82667670d9d532313a078cc35194e053), [896fbb2](https://github.com/SelfBot2004/Town-builder-game/commit/896fbb21a7bff208ddcdffc98ae3f85d5f1f5224), [1aff169](https://github.com/SelfBot2004/Town-builder-game/commit/1aff16971d5f2fe2c2c37b9e23778f99da5bd6fb), [f4c0e0c](https://github.com/SelfBot2004/Town-builder-game/commit/f4c0e0cf0557bfe0bf727b63f2f3fe3bdcdeb8a0) and [f295c32](https://github.com/SelfBot2004/Town-builder-game/commit/f295c323ecce98e0012d0579643c74f1aec90ac2).
- Project state: **PLANNED — design/specification and agent-process setup only**.
- Gameplay code: none.
- Automated tests: none created or run.
- Android build/export/install: not performed.
- Physical-device tests: not performed.
- CI: AI Handover Gate workflow is now configured. The workflow-run lookup returned no run for the earlier setup commit; this does not prove it passed or failed. Inspect the run triggered by the current handover commit on GitHub. No successful run is claimed.

## Product direction — preserve

Persistent idle town/city/regional builder in one expandable world. The player is the ultimate authority, with **highly independent autonomous leaders** managing routine operations within delegated budgets and policies. The world progresses while the app is closed without excessive grind. Neighbouring settlements grow independently and merge only when their built-up areas physically connect; roads alone do not merge them. Preserve historic names, centres, landmarks and identities.

Geographical district editing is a core feature. Administrative districts are separate from parcel land-use zoning. The broad building catalogue, historical eras, interconnected economy, population, construction, utilities, transport, environment, emergencies and bounded offline progression are in the master design.

Android-first; keep the Galaxy A15 5G / 4 GB RAM class in mind. Exact engine, renderer, map model, simulation time scale and numeric performance budgets are not decided. Do not silently lock these choices.

## What was added in the handover-system setup

- `AGENTS.md` — repository-wide mandatory agent rules and session-start gate.
- `docs/AI_INSTRUCTIONS.md` — detailed start/work/checkpoint/stop procedure, status vocabulary, anti-loop and ten-minute check-ins.
- `docs/AI_HANDOVER.md` — this live operational job sheet.
- `docs/DEVELOPMENT_LOG.md` — append-only chronological history.
- `docs/QA_TEST_REGISTER.md` — append-only test/build/CI/device evidence register.
- `docs/SYSTEM_COMPLETION_MATRIX.md` — subsystem-level progress/evidence matrix, adapted from the rocket project's vehicle matrix.
- `docs/ISSUE_REGISTER.md` — index of material unresolved GitHub issues.
- `.github/workflows/handover-gate.yml` — requires this handover to change in every push commit and PR; source changes also require development log, QA register and system matrix.
- `.github/pull_request_template.md` — explicit mandatory-file read attestation and evidence checklist.

Initial project specification files already present:
- `docs/MASTER_GAME_DESIGN.md`
- `docs/BUILDING_CATALOGUE.md`
- `docs/TECHNICAL_ARCHITECTURE.md`
- `docs/DEVELOPMENT_ROADMAP.md`
- `docs/RISKS_AND_QA.md`
- `docs/DECISIONS_AND_OPEN_QUESTIONS.md`

## Verified work versus unverified work

**Added to repository:** the initial design/specification set and AI handover system listed above.

**Not verified:** the handover workflow has not yet been observed passing. The workflow and PR template were corrected after the initial setup commit. The mandatory rule/instruction/log/register/matrix files were also corrected and verified to contain their full contents. Inspect the newest run and its exact job log. No gameplay implementation, build, test harness, simulation or device run exists. Do not mark any subsystem IMPLEMENTED or TESTED based on documentation.

## Issues and blockers

- No GitHub issues have been created at this initial baseline.
- Phase 0 is the active planning gate. Unresolved decisions include engine/renderer, world and parcel representation, district geometry (including disconnected districts), simulation time and offline catch-up, save architecture, era progression, economic scale, governance thresholds and first-slice scope.
- Keep those as design decisions until resolved; do not disguise them as implementation defects.

## Exact next task

1. Refresh `main` HEAD and inspect the newest **AI Handover Gate** workflow run. Confirm whether it passes; if it fails, inspect the actual job log and fix the workflow/handover mismatch without weakening the rule.
2. Create a `development` branch for ongoing work; do not begin gameplay implementation yet.
3. Complete Phase 0 technical decisions in the order in `docs/DECISIONS_AND_OPEN_QUESTIONS.md`, starting with engine/Android prototype feasibility and world/parcel representation.
4. Expand `docs/SYSTEM_COMPLETION_MATRIX.md` with measurable acceptance criteria for the first vertical slice and its dependencies.
5. Create GitHub issues only for material blockers/defects that need issue lifecycle tracking; avoid duplicate issues.
6. Update this handover, development log, QA register and matrix in the same checkpoint, recording actual CI evidence.

## Required checkpoint behaviour

During active sessions, check in with the user at least every 10 minutes with actual progress, files, test results, blockers and next action. Commit coherent work and update this handover at every checkpoint. If two consecutive actions add no new information, change approach. Before stopping, record exact branch/HEAD, completed/in-progress/blocked work, test evidence, changed files and one concrete next action.

This cadence does not imply background execution after the ChatGPT session or app closes.