# Live AI Handover — Town Builder Game

> **Mandatory start gate:** Read AGENTS.md, then this file in full, then docs/AI_INSTRUCTIONS.md in full before any other repository action. Refresh the real branch/HEAD, newest CI and issues. Do not rely on chat history or this handover's old snapshot.

## Current checkpoint

- Repository: https://github.com/SelfBot2004/Town-builder-game
- Active working branch: development.
- development was created from main at 31372814864766dc5057bc3b30452c9f05e9b43a. main has not been modified by this work.
- Current development HEAD before this handover refresh: acc9e462e12be4b52875e2e906487f870c7a2dc9.
- Project state: **PLANNED — research and specification only**. No gameplay implementation has started.
- Research dossier: docs/RESEARCH_FOUNDATION.md.
- Development history: docs/DEVELOPMENT_LOG.md.
- QA/CI evidence: docs/QA_TEST_REGISTER.md.
- First-slice measurable acceptance criteria and per-system targets: docs/SYSTEM_COMPLETION_MATRIX.md.
- Provisional research recommendation: prototype Godot first with GDScript, but keep engine and renderer OPEN until an Android export/runtime prototype is measured on the target phone. This is not an approved engine lock.
- Gameplay source/tests: none created or run.
- Android build/export/install: not performed.
- Physical-device tests: not performed.

## CI evidence and handover-gate history

The gate is intentionally strict: each pushed commit must update docs/AI_HANDOVER.md. The documentation API available during this session could only create/update one file per commit, so several documentation-only commits were made separately and correctly failed this per-commit rule. The failures are preserved rather than hidden or bypassed.

- Run 48553377906 (run 15), main commit 31372814864766dc5057bc3b30452c9f05e9b43a: **FAIL**. Actual job log: docs/AI_HANDOVER.md was not updated in that commit.
- Run 48554209472 (run 17), development commit 21c77c07dcb16d3d974849123e3142a6f2e60d70: **FAIL**. Research-file-only commit; no handover update.
- Run 48554320868 (run 18), development commit 4164f0685e282541bc665448e77eb6336ef74c64: **PASS**. The handover-only checkpoint commit passed the gate.
- Run 48554352792 (run 19), development commit ce8ec18065cc3fbb4a9278bd1c5911930760efef: **FAIL**. Actual log: DEVELOPMENT_LOG.md changed without AI_HANDOVER.md.
- Run 48554385851 (run 20), development commit b8e84b16f14e6d2d773fd8da8d4d11c1f884c53c: **FAIL**. Actual log: QA_TEST_REGISTER.md changed without AI_HANDOVER.md.
- Run 48554431564 (run 21), development commit 8e7a9f78ba61f6990eb6f14ea092f6afbf2a8ba3: **FAIL**. Actual log: SYSTEM_COMPLETION_MATRIX.md changed without AI_HANDOVER.md.
- Run 48554511520 (run 23), development commit b8c0061ea9da86f38ec224ab50a8438821cde4f1: **FAIL**. Actual job log: QA_TEST_REGISTER.md changed without AI_HANDOVER.md. This failure is appended to the QA register.
- Run 48554593222 (run 25), development commit 85ddf3d1a19826d0ab8a9751b422ff48dcdd2af9: **FAIL**. The QA-register-only commit did not update AI_HANDOVER.md; this result is recorded in QA_TEST_REGISTER.md.
- Run 48554607349 (run 26), development commit c112dd70227c60885d6001043f7a6514257a8df3: **PASS**. The handover checkpoint passed the configured gate.
- Run 48554670119 (run 27), development commit 5b904743ce3ab6205ffe5ec9dfc250d1335f0acc: **FAIL**. The QA-register-only commit did not update AI_HANDOVER.md; this result is now recorded in QA_TEST_REGISTER.md.
- Run 48554698490 (run 28), development commit 5933201014fca75398b12a4435be23abd8c2f4ce: **PASS**. The subsequent handover refresh passed the gate.
- Latest QA register update: acc9e462e12be4b52875e2e906487f870c7a2dc9. This handover refresh is the next checkpoint commit; inspect its exact Actions run and log before claiming the gate passes.
- Do not weaken the gate to conceal the staged documentation commits. Future repository changes must be prepared as a single multi-file commit containing the handover and applicable logs/matrix. If the connected GitHub tooling cannot create a multi-file commit, use an approved workflow that can; do not knowingly push one-file documentation commits that violate the gate.

## Product direction — preserve

Persistent idle town/city/regional builder in one expandable world. The player is the ultimate authority, with highly independent autonomous leaders managing routine operations within delegated budgets and policies. The world progresses while the app is closed without excessive grind. Neighbouring settlements grow independently and merge only when their built-up areas physically connect; roads alone do not merge them. Preserve historic names, centres, landmarks and identities.

Geographical district editing is a core feature. Administrative districts are separate from parcel land-use zoning. The broad building catalogue, historical eras, interconnected economy, population, construction, utilities, transport, environment, emergencies and bounded offline progression remain in scope.

Android-first; keep the Galaxy A15 5G / 4 GB RAM class in mind. Exact engine, renderer, map model, simulation time scale and numeric performance budgets are not decided. Do not silently lock these choices.

## Research conclusions now documented

docs/RESEARCH_FOUNDATION.md contains:
- engine and Android platform assessment (Godot, Unity and Bevy);
- simulation-first separation, domain ownership, ECS trade-offs, event/command flow and leader autonomy;
- hybrid spatial model (terrain chunks, coarse spatial fields, irregular parcels, network graphs and district geometry);
- district/zoning separation, physical settlement merger and external gateways;
- historical eras from early settlement through medieval, Georgian/early modern, industrial, Victorian/Edwardian, interwar, post-war, late 20th century, contemporary and optional future;
- building lifecycle, heritage and regional material variation;
- economy, construction, population, mobility, offline progression, persistence and mobile performance;
- proposed first vertical slice, acceptance criteria and research references.

Key provisional conclusions:
- prototype Godot/GDScript first, but do not lock the engine/renderer before target-device export/runtime measurements;
- use a hybrid spatial representation, not one universal grid or one polygon model;
- separate authoritative simulation from rendering and UI;
- use bounded, explainable rule/utility-scored leaders rather than opaque unconstrained agents;
- treat eras as overlapping architecture/technology layers, retaining and adapting historic buildings;
- prove one small interconnected slice before implementing the full catalogue.

The sources include official Godot and Bevy documentation, peer-reviewed urban cellular-automata/agent-based modelling, and Historic England material on townscape, medieval plots, industrial mills, Victorian terraces, regional building materials and post-war planning. Sources support general principles; they do not prove target-device performance or gameplay balance.

## Verified versus unverified

**Verified:** development branch created from main; research file committed; research conclusions and first-slice acceptance criteria documented; development log and QA register updated; CI failure logs for runs 15, 17, 19, 20 and 21 inspected; run 18 passed.

**Not verified:** no engine prototype, Android export, runtime performance, gameplay simulation, automated gameplay test, save/load test or physical-device test. The engine recommendation remains provisional. No gameplay subsystem is IMPLEMENTED.

## Issues and blockers

- Open issue search returned none; no material defect has been established that requires a new GitHub issue.
- Phase 0 remains active. Engine/renderer, exact world/parcel geometry, district disconnected-area policy, simulation time/offline cap, save model, era unlock pacing and numeric performance budgets remain open.
- The CI failures are handover-policy outcomes from one-file commits, not gameplay defects. Future changes must use a multi-file commit with handover/log/QA/matrix updates together.

## Exact next actions

1. Inspect the workflow run for commit b8c0061ea9da86f38ec224ab50a8438821cde4f and the run for this handover refresh; record exact status and logs.
2. Confirm all updated files on development and verify main remains unchanged.
3. Convert the research recommendations into explicit Phase 0 decision proposals: engine/renderer prototype plan; coordinate/chunk/parcel model; district geometry; simulation clock/offline cap; persistence; era unlock rules; first-slice content.
4. Do not start gameplay implementation until the first-slice decisions and dependencies are sufficiently resolved.
5. Create issues only for material, evidence-backed blockers; avoid speculative issues and duplicates.

## Required checkpoint behaviour

During active sessions, check in with the user at least every 10 minutes with actual progress, files, test results, blockers and next action. Commit coherent work and update this handover at every checkpoint. If two consecutive actions add no new information, change approach. Before stopping, record exact branch/HEAD, completed/in-progress/blocked work, test evidence, changed files and one concrete next action.

This cadence does not imply autonomous background execution after the ChatGPT session or app closes.
