# Live AI Handover — Town Builder Game

> **Mandatory start gate:** Read AGENTS.md, then this file in full, then docs/AI_INSTRUCTIONS.md in full before any other repository action. Refresh the real branch/HEAD, newest CI and issues. Do not rely on chat history or this handover's old snapshot.

## Current checkpoint

- Repository: https://github.com/SelfBot2004/Town-builder-game
- Active working branch: development.
- development was created from main at 31372814864766dc5057bc3b30452c9f05e9b43a. main has not been modified by this work.
- Current development HEAD before this handover update: 21c77c07dcb16d3d974849123e3142a6f2e60d70.
- Project state: **PLANNED — research and specification only**. No gameplay implementation has started.
- New research dossier: docs/RESEARCH_FOUNDATION.md (engine/mobile assessment, simulation architecture, spatial model, districts/zoning, settlement merger, historical eras, economy, population, offline progression, performance and first-slice acceptance).
- Provisional research recommendation: prototype Godot first with GDScript, but keep engine and renderer OPEN until an Android export/runtime prototype is measured on the target phone. This is not an approved engine lock.
- Gameplay source/tests: none created or run.
- Android build/export/install: not performed.
- Physical-device tests: not performed.

## CI evidence and handover-gate history

- Run 48553377906 (run 15), on main commit 31372814864766dc5057bc3b30452c9f05e9b43a, **FAILED**. The actual job log shows the Git diff-tree command returned no changed paths for that pushed commit, and the gate then reported: Required checkpoint file was not updated: docs/AI_HANDOVER.md. The commit did not update the handover; this is a valid enforcement failure, not evidence that the gate is broken. Do not weaken the rule to hide it.
- Run 48554209472 (run 17), on development commit 21c77c07dcb16d3d974849123e3142a6f2e60d70, **FAILED** for the same policy reason: the research-file commit did not include an AI_HANDOVER.md update. The research file itself was committed successfully. This is recorded so the next agent does not mistake it for a research or runtime test failure.
- The next checkpoint commit must update the handover and the applicable development/QA/matrix records. Inspect its exact run and job log; do not claim success until observed.
- No gameplay build, simulation test, automated test suite or device test exists.

## Product direction — preserve

Persistent idle town/city/regional builder in one expandable world. The player is the ultimate authority, with highly independent autonomous leaders managing routine operations within delegated budgets and policies. The world progresses while the app is closed without excessive grind. Neighbouring settlements grow independently and merge only when their built-up areas physically connect; roads alone do not merge them. Preserve historic names, centres, landmarks and identities.

Geographical district editing is a core feature. Administrative districts are separate from parcel land-use zoning. The broad building catalogue, historical eras, interconnected economy, population, construction, utilities, transport, environment, emergencies and bounded offline progression remain in scope.

Android-first; keep the Galaxy A15 5G / 4 GB RAM class in mind. Exact engine, renderer, map model, simulation time scale and numeric performance budgets are not decided. Do not silently lock these choices.

## Research conclusions now documented

See docs/RESEARCH_FOUNDATION.md for the full dossier and sources. The leading provisional direction is:
- simulation-first separation of authoritative domain state, spatial data, presentation, UI and persistence;
- hybrid spatial representation: streamed terrain chunks, coarse environmental/suitability cells, irregular persistent parcels, explicit network graphs and geographic district geometry;
- bounded deterministic/scheduled simulation with event-driven urgent changes and aggregated distant/offline simulation;
- rule/utility-scored autonomous leaders with strict authority, budgets, audit logs and escalation;
- historical eras as overlapping technology/architecture layers, with old buildings retained, adapted, repurposed or protected rather than automatically replaced;
- a small first slice proving construction, economy, population, one district, bounded autonomy, persistence and offline return reporting.

The research references include Godot/Bevy documentation, peer-reviewed urban cellular-automata/agent-based modelling, and Historic England guidance on townscape, medieval plots, industrial mills, Victorian terraces, local materials and post-war planning. External sources support principles, not untested claims about target-device performance.

## Files and records

Initial specification:
- docs/MASTER_GAME_DESIGN.md
- docs/BUILDING_CATALOGUE.md
- docs/TECHNICAL_ARCHITECTURE.md
- docs/DEVELOPMENT_ROADMAP.md
- docs/RISKS_AND_QA.md
- docs/DECISIONS_AND_OPEN_QUESTIONS.md

AI handover system:
- AGENTS.md
- docs/AI_HANDOVER.md
- docs/AI_INSTRUCTIONS.md
- docs/DEVELOPMENT_LOG.md
- docs/QA_TEST_REGISTER.md
- docs/SYSTEM_COMPLETION_MATRIX.md
- docs/ISSUE_REGISTER.md
- .github/workflows/handover-gate.yml
- .github/pull_request_template.md

New:
- docs/RESEARCH_FOUNDATION.md

## Verified versus unverified

**Verified:** development branch created; research foundation file committed at 21c77c07dcb16d3d974849123e3142a6f2e60d70; relevant initial design/architecture/decision documents inspected; open issues and PR search returned none; the latest known handover gate failure was inspected from the actual job log.

**Not verified:** no engine prototype, Android export, runtime performance, simulation, automated gameplay tests or device tests. The current research recommendation is not a final engine decision. The research file has not yet been independently peer-reviewed in full.

## Issues and blockers

- No GitHub issues currently exist; open issue search returned none.
- Phase 0 remains active. Engine/renderer, exact world and parcel representation, district disconnected-area policy, simulation time/offline cap, save model, era unlock pacing and numeric performance budgets remain open.
- The handover failures are recorded CI outcomes caused by commits that did not update the required handover. They are not gameplay defects and should not be converted into a fake implementation issue.

## Exact next actions

1. Update docs/DEVELOPMENT_LOG.md, docs/QA_TEST_REGISTER.md and docs/SYSTEM_COMPLETION_MATRIX.md to record the research work, branch creation, actual CI failures and measurable first-slice acceptance criteria. Keep all subsystem statuses PLANNED.
2. Refresh this handover with the resulting exact development HEAD and record the final checkpoint.
3. Inspect the newest AI Handover Gate run and its job log on the final checkpoint commit. Record PASS/FAIL accurately.
4. Continue Phase 0 by turning the research recommendations into explicit decision proposals and prototype acceptance criteria. Do not start gameplay implementation until the engine/world/save/district/time decisions required by the slice are resolved.
5. Create issues only for material, evidence-backed blockers; no duplicate or speculative issues.

## Required checkpoint behaviour

During active sessions, check in with the user at least every 10 minutes with actual progress, files, test results, blockers and next action. Commit coherent work and update this handover at every checkpoint. If two consecutive actions add no new information, change approach. Before stopping, record exact branch/HEAD, completed/in-progress/blocked work, test evidence, changed files and one concrete next action.

This cadence does not imply autonomous background execution after the ChatGPT session or app closes.
