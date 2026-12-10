# QA and Test Register

Append-only evidence register. Never erase failed, cancelled or superseded results. A later successful run is a new entry.

## 2026-12-10 — Initial documentation baseline

- Project status: PLANNED / specification only.
- Gameplay tests: NOT RUN — no gameplay implementation exists.
- Unit/integration tests: NOT RUN — no test harness exists yet.
- Android build/export: NOT RUN — engine and application scaffold are not selected/created.
- Physical-device tests: NOT RUN.
- CI: no project validation workflow had been established at the initial baseline.
- Result: no implementation or runtime behaviour is certified.

## Recording template

For each actual check append:
- Date/time:
- Check type (unit / integration / simulation soak / offline / build / export / device / CI):
- Exact command or workflow:
- Repository branch and commit:
- Run ID and URL (if CI):
- Result: PASS / FAIL / CANCELLED / NOT RUN / BLOCKED:
- Relevant assertion/log excerpt:
- Artifact/device/measurements:
- Follow-up issue:
- What this result does and does not prove:

## 2026-12-10 — Research and handover CI checkpoint

- Check type: GitHub Actions / AI Handover Gate.
- Run 48553377906 (run 15), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48553377906
- Branch/commit: main / 31372814864766dc5057bc3b30452c9f05e9b43a.
- Result: FAIL.
- Evidence: actual job log reported "Required checkpoint file was not updated: docs/AI_HANDOVER.md". The pushed commit did not include the handover file. This is a valid policy enforcement failure; no workflow defect was established.

- Check type: GitHub Actions / AI Handover Gate.
- Run 48554209472 (run 17), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48554209472
- Branch/commit: development / 21c77c07dcb16d3d974849123e3142a6f2e60d70.
- Result: FAIL.
- Evidence: the research foundation was committed without a matching handover update, so the gate correctly rejected the commit checkpoint. The research document content itself was not runtime-tested by this workflow.

- Check type: GitHub Actions / AI Handover Gate.
- Run 48554320868 (run 18), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48554320868
- Branch/commit: development / 4164f0685e282541bc665448e77eb6336ef74c64.
- Result: PASS.
- Evidence: workflow completed successfully for the commit updating docs/AI_HANDOVER.md. This verifies the handover gate on that checkpoint commit only; it does not validate research accuracy, gameplay, engine export, runtime, simulation, or Android device performance.

- Check type: documentation/research review.
- Branch/commit at research creation: development / 21c77c07dcb16d3d974849123e3142a6f2e60d70.
- Result: DOCUMENT ADDED; independent peer review NOT RUN.
- Evidence: docs/RESEARCH_FOUNDATION.md contains engine/platform comparisons, architectural recommendations, historical framework and cited source URLs.
- What this proves: the research file was committed. It does not prove the recommendations are implemented or validated against the target device.

- Gameplay/unit/integration/simulation/offline tests: NOT RUN — no gameplay implementation or test harness exists.
- Android build/export/install: NOT RUN.
- Physical-device tests: NOT RUN — no runtime measurements on the Galaxy A15 5G.


- Check type: GitHub Actions / AI Handover Gate.
- Run 48554352792 (run 19), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48554352792
- Branch/commit: development / ce8ec18065cc3fbb4a9278bd1c5911930760efef.
- Result: FAIL.
- Evidence: actual job log identified docs/DEVELOPMENT_LOG.md as the only changed path and then reported the required docs/AI_HANDOVER.md was not updated. The log-only commit did not satisfy the per-commit handover rule.

- Check type: GitHub Actions / AI Handover Gate.
- Run 48554385851 (run 20), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48554385851
- Branch/commit: development / b8e84b16f14e6d2d773fd8da8d4d11c1f884c53c.
- Result: FAIL.
- Evidence: actual job log identified docs/QA_TEST_REGISTER.md as the only changed path and then reported the required docs/AI_HANDOVER.md was not updated. The QA-register-only commit did not satisfy the per-commit handover rule.


- Check type: GitHub Actions / AI Handover Gate.
- Run 48554431564 (run 21), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48554431564
- Branch/commit: development / 8e7a9f78ba61f6990eb6f14ea092f6afbf2a8ba3.
- Result: FAIL.
- Evidence: actual job log identified docs/SYSTEM_COMPLETION_MATRIX.md as the only changed path and then reported the required docs/AI_HANDOVER.md was not updated. The matrix-only commit did not satisfy the per-commit handover rule.


- Check type: GitHub Actions / AI Handover Gate.
- Run 48554511520 (run 23), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48554511520
- Branch/commit: development / b8c0061ea9da86f38ec224ab50a8438821cde4f1.
- Result: FAIL.
- Evidence: actual job log identified docs/QA_TEST_REGISTER.md as the only changed path and then reported the required docs/AI_HANDOVER.md was not updated. This was another single-file checkpoint commit and the gate enforced its configured rule.


- Check type: GitHub Actions / AI Handover Gate.
- Run 48554593222 (run 25), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48554593222
- Branch/commit: development / 85ddf3d1a19826d0ab8a9751b422ff48dcdd2af9.
- Result: FAIL.
- Evidence: the QA-register-only commit did not update docs/AI_HANDOVER.md, so the configured per-commit handover gate rejected it.

- Check type: GitHub Actions / AI Handover Gate.
- Run 48554607349 (run 26), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48554607349
- Branch/commit: development / c112dd70227c60885d6001043f7a6514257a8df3.
- Result: PASS.
- Evidence: the final research/CI handover update passed the AI Handover Gate. This validates the handover checkpoint only; it does not test game implementation, build/export, simulation or Android runtime.


- Check type: GitHub Actions / AI Handover Gate.
- Run 48554670119 (run 27), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48554670119
- Branch/commit: development / 5b904743ce3ab6205ffe5ec9dfc250d1335f0acc.
- Result: FAIL.
- Evidence: the QA-register-only commit did not update docs/AI_HANDOVER.md, so the configured per-commit gate rejected it.

- Check type: GitHub Actions / AI Handover Gate.
- Run 48554698490 (run 28), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48554698490
- Branch/commit: development / 5933201014fca75398b12a4435be23abd8c2f4ce.
- Result: PASS.
- Evidence: the subsequent handover refresh passed the AI Handover Gate. This verifies the handover checkpoint only; it does not test gameplay or Android runtime.


## 2026-12-10 — Phase 0 gap analysis
- Starting branch/HEAD: development / fba6d8724edb5b7de567eaed4143dbca582aaff1.
- Run 48554756160 (run 29), AI Handover Gate: FAIL. Exact job log: commit acc9e462e12be4b52875e2e906487f870c7a2dc9 changed only docs/QA_TEST_REGISTER.md and failed because docs/AI_HANDOVER.md was not updated. This is a checkpoint-process failure, not a gameplay test.
- Created issue #1 for Phase 0 prototype/device validation: https://github.com/SelfBot2004/Town-builder-game/issues/1.
- Added cross-system rules document and updated canonical design/architecture/roadmap/decision records in one coordinated commit.
- Manual consistency review only. No automated markdown/link lint was available or run.
- Gameplay tests/build/export/install/device profiling: NOT RUN; no implementation/test harness exists.
- Coordinated commit CI result: PENDING inspection.


- Check type: GitHub Actions / AI Handover Gate.
- Run 48555973345 (run 31), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48555973345
- Branch/commit: development / dabbaf7bde1c713bc0f455da5cbe82078de6803b.
- Result: PASS.
- Evidence: coordinated commit changed AI_HANDOVER.md and all applicable design/log/QA/matrix records together; the handover gate completed successfully. This does not test gameplay, build/export or Android runtime.


- Check type: GitHub Actions / AI Handover Gate.
- Run 48556058091 (run 32), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48556058091
- Branch/commit: development / 777e5b6725646b5f813a6b32af9a81b62d35c2c3.
- Result: PASS.
- Evidence: Require current AI handover job completed successfully. This verifies the handover/QA evidence refresh only; it does not test gameplay, Android build/export or device runtime.


## 2026-12-10 — Requirements baseline checkpoint

- Check type: GitHub Actions / AI Handover Gate.
- Branch/commit: development / 585ce4af51bcf7725d263505ae807a71c0806470.
- Run 48557661438 (run 34), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48557661438.
- Result: PASS.
- Evidence: AI Handover Gate completed successfully for the requirements baseline commit. This proves the checkpoint policy only.
- Documentation review: MANUAL organisation/consistency review only; markdown/link lint NOT RUN.
- Gameplay/unit/integration/soak/offline tests: NOT RUN — no gameplay implementation or harness exists.
- Android build/export/install, save/load, offline simulation and physical-device profiling: NOT RUN.
- The passing workflow does not validate the design, implementation, runtime or Android performance.


- Check type: GitHub Actions / AI Handover Gate.
- Branch/commit: development / 14a26ee941581bee0c82010a34a126ede963a2f1.
- Run 48557764667 (run 35), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48557764667.
- Result: PASS.
- Evidence: AI Handover Gate completed successfully for the handover/QA evidence refresh. This proves the checkpoint policy only; no gameplay, build or device validation.


- Check type: GitHub Actions / AI Handover Gate.
- Branch/commit: development / e97fb50f84137d00d22c382774fd425c457ef868.
- Run 48557905509 (run 36), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48557905509.
- Result: PASS.
- Evidence: AI Handover Gate completed successfully after issue #1 acceptance criteria were updated. This validates checkpoint policy only.

- Check type: GitHub Actions / AI Handover Gate.
- Branch/commit: development / 3f8cd4177a2d66b3722011cd07e9043489cc589b.
- Run 48558037730 (run 37), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48558037730.
- Result: PASS.
- Evidence: AI Handover Gate completed successfully for the development log and system matrix alignment. This validates checkpoint policy only.


- Check type: GitHub Actions / AI Handover Gate.
- Branch/commit: development / 44b729667ca790ce3ac5fc2236ef00e0f163e763.
- Run 48558152058 (run 38), URL: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48558152058.
- Result: PASS.
- Evidence: AI Handover Gate completed successfully for the QA evidence checkpoint. This validates checkpoint policy only.


## 2026-12-10 — Full repository audit baseline

- Check type: repository inventory and documentation consistency review.
- Branch/commit inspected: development / df3b7addd79066585fa81b235549eacfb0cd413f.
- Result: REVIEW COMPLETED; findings recorded in docs/REPOSITORY_AUDIT.md.
- Scope: all 20 tracked files, recursive tree, branches, issue/PR state, compare main...development, current workflow and all project documentation.
- Findings: no gameplay source/project/tests/build pipeline; development was 23 commits ahead of main; no open PR; documentation link/roadmap/decision-index/matrix-reference defects found.
- Branch protection: branch listing reported both branches unprotected; detailed protection endpoint was inaccessible to this integration, so required checks were not verified.
- Gameplay tests, Android build/export/install, save/load, offline simulation and device profiling: NOT RUN.

- Check type: GitHub Actions / AI Handover and Documentation Gate.
- Branch/commit: development / b6ca32eeefd2a4e7ed3370520198ade7cc0246ba.
- Run ID/URL: 48559363069 — https://github.com/SelfBot2004/Town-builder-game/actions/runs/48559363069.
- Workflow result: PASS.
- New checks: each commit in a push/PR must update the handover; source/asset changes require development log, QA register and system matrix; Markdown local links must resolve; backlog IDs must be unique; matrix references must exist in backlog.


- Check type: GitHub Actions / AI Handover and Documentation Gate.
- Branch/commit: development / f2d26ccc07e7aa1651cb5839638e9fb6359b2308.
- Run ID/URL: 48559489428 — https://github.com/SelfBot2004/Town-builder-game/actions/runs/48559489428.
- Result: PASS.
- Steps passed: per-commit handover/development-record enforcement; required documentation existence; local Markdown link validation; duplicate backlog ID check; system-matrix reference validation.
- Scope limitation: no gameplay source, engine project, game tests, Android build or device profiling exists yet.


- Check type: GitHub Actions / AI Handover and Documentation Gate.
- Branch/commit: development / 58dfb2496bf5b7adc7f42c4de5b646af88af17a5.
- Run ID/URL: 48559601176 — https://github.com/SelfBot2004/Town-builder-game/actions/runs/48559601176.
- Result: PASS.
- Steps passed: per-commit handover/development-record enforcement; required documentation existence; local Markdown link validation; duplicate backlog ID check; system-matrix reference validation.
- Scope limitation: documentation/process validation only; no gameplay, engine, Android build or device tests.
