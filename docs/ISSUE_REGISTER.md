# Issue Register

This file is the navigable index of material unresolved work. GitHub issue threads hold the full evidence and lifecycle history. Search open and closed issues before creating duplicates.

## Current open blockers

- [#1 — Phase 0: prove engine, world geometry, persistence and offline simulation contracts](https://github.com/SelfBot2004/Town-builder-game/issues/1) — **OPEN / BLOCKED**. Requires reproducible Android prototype and measured target-device evidence before engine/architecture lock or broad gameplay implementation.

## Repository audit

See [Repository Audit](REPOSITORY_AUDIT.md) for the full-tree findings, branch policy and remaining repository-level decisions.

## Deferred decisions — not active blockers

- Technical choices awaiting evidence are listed in [Decisions and Open Questions](DECISIONS_AND_OPEN_QUESTIONS.md).
- Product-level choices deliberately deferred until later gates are listed in [Product Decisions Baseline](PRODUCT_DECISIONS_BASELINE.md).
- Do not create separate issues for every planned backlog row. Use the backlog for planned scope and issues for active blockers/defects.

## Issue entry template

- Title / requirement IDs:
- Affected system:
- Evidence and exact branch/commit/run:
- Root cause or explicitly labelled hypotheses:
- Impact:
- Reproduction/context:
- Next concrete actions:
- Measurable acceptance criteria:
- Fix commit and changed files:
- Regression test and exact result:
- Remaining acceptance criteria:
- Next action:


## Phase 0 implementation checkpoint — 2026-12-10
- Branch: `phase0/godot-prototype`; latest inspected HEAD before this record correction: `36bc8cbc3e13b09c94e736dd088a83243676f1a2`.
- Godot candidate project and initial headless suite have been added. Engine remains provisional; issue #1 stays OPEN until Android export/install and target-device proof are complete.
- Handover gate run 48561362173 failed because a source-changing diagnostic commit omitted the system matrix. This process failure is recorded in `QA_TEST_REGISTER.md`; correction is in the next checkpoint.
- Godot smoke runs 48560881058 and 48561362272 were still in progress at the last check. Do not treat them as passed.


### Phase 0 progress update — 2026-12-10
- Current branch: `phase0/godot-prototype`; latest verified implementation commit: `5052f17273f3be8554791cddd881c03e230b7c15`.
- Godot 4.7.2 smoke suite passed run 48561848953 (21 checks, 0 failures); handover gate passed run 48561849107. Exact evidence is in `QA_TEST_REGISTER.md`.
- SaveStore compile defects found in earlier runs are fixed and regression-tested. Earlier CI failures remain preserved in the QA register.
- Issue #1 remains OPEN / BLOCKED for Android editor/export/install/device validation, renderer/performance measurements, full geometry/persistence contracts and offline catch-up. Do not close based on the headless smoke suite.


### Phase 0 project-load validation update — 2026-12-10
- Latest verified implementation/workflow commit: `6434629e534203c322d2c9369ce114c946c91ea0` on `phase0/godot-prototype`.
- Godot run 48562256089 PASS: project import, global class registration, main scene headless launch and 21 domain smoke assertions (0 failures). Handover gate run 48562256232 PASS.
- Issue #1 remains OPEN. Android editor workflow, APK export/install/launch/pause/resume, renderer comparison, target-device profiling, offline catch-up and full spatial/save acceptance are still outstanding.


### Android validation handoff — 2026-12-10
- Added `docs/ANDROID_DEVICE_TEST_CHECKLIST.md` with exact target-device steps and an evidence template.
- No Android/device acceptance has been performed. Issue #1 remains OPEN / BLOCKED until the checklist evidence and remaining Phase 0 requirements are completed.


### QA hardening update — 2026-12-10
- Baseline rerun: Godot workflow 48562256089 attempt 2 PASS on `6434629e534203c322d2c9369ce114c946c91ea0`, including project import, main scene and original 21 checks. This is not evidence for the newly expanded tests.
- A save-validation defect was found during source review: malformed nested parcel data and dangling road edges could pass top-level schema validation. The current patch validates nested data before mutating live state and adds regression coverage for rejection/no partial mutation.
- Added broader chunk-boundary/persistence/save tests and a bounded 16,384-cell / 100,000-tick headless stress suite. New CI outcome pending.
- Issue #1 remains OPEN. Android APK export/install and target-device performance, offline catch-up, event journaling, full geometry, graph routing, migration and full save fault injection remain unverified or unimplemented.


### Expanded QA failure — 2026-12-10
- Run 48567577615 on `172acf21e87aeb55401dbfba8fb42b23da017d6c` FAILED after 44 smoke checks / 5 failures; import and scene launch passed, stress suite skipped. Failure cause: the committed world model still contained the old top-level-only `load_data` validation. Actual source inspection confirmed the intended replacement had not been applied.
- Corrective full-function replacement is now prepared in the next checkpoint. Issue #1 remains OPEN / BLOCKED; this defect does not change the Android or offline acceptance requirements.


### QA hardening result — 2026-12-10
- Corrective commit: `5a98f3cb14147aabdc464a4bd392ff33c35be176` on `phase0/godot-prototype`.
- Godot run 48567820821 PASS: import and scene launch; expanded domain/persistence 44 checks / 0 failures; bounded stress 10 checks / 0 failures. Handover gate run 48567820853 PASS.
- The earlier expanded run 48567577615 failed 5/44 because nested save validation was absent from the source; the failure and correction are retained in `QA_TEST_REGISTER.md`.
- Issue #1 remains OPEN / BLOCKED. No Android export/install, device performance/thermal/battery, offline catch-up, event journal, polygon parcel, road routing, schema migration or complete save crash-fault-injection acceptance is claimed.


### Save rotation regression pending — 2026-12-10
- Added a backup-path collision fixture to verify that a failed primary-to-backup rename returns an error without losing the previous valid primary. Await CI before considering this regression passed.


### Save rotation QA result — 2026-12-10
- Commit `8cac547ec3faedfa1a1f9c2865a2f7dff3fadfc0` passed run 48568247404: 48 domain/persistence checks and 10 bounded stress checks, with project import and scene launch passing. Handover gate 48568246891 passed.
- The added backup-path collision regression proves a failed backup rename preserves the prior primary. Issue #1 remains OPEN / BLOCKED for all remaining Phase 0 acceptance, including Android export/device profiling and offline catch-up.


### Latest repository documentation gate — 2026-12-10
- Handover/documentation gate run 48568433172 PASS. Current records and Markdown/backlog-reference checks passed. Issue #1 remains OPEN / BLOCKED for the remaining technical and Android acceptance.


### Additional save integrity gap found — 2026-12-10
- Source review found `SaveStore._read_valid` only checked JSON dictionary + schema version, not complete world structure. A malformed but parseable primary could therefore be selected and prevent fallback to a valid backup.
- Patch applies full WorldModel validation to both save writes and candidate reads, checks write error after flush, and adds invalid-primary fallback regressions. CI pending.
- Issue #1 remains OPEN / BLOCKED until complete save interruption, migration, offline and Android acceptance are met.


### JSON numeric normalization correction — 2026-12-10
- First save-integrity patch CI run 48569237162 FAILED: project import and scene launch passed, but save smoke assertions failed because parsed JSON numeric values were represented as floats while `WorldModel.load_data` accepted only TYPE_INT. The failure and skipped stress step are preserved.
- Corrective change now accepts finite, exactly integral JSON numbers within the IEEE-754 exact integer range, then normalizes seed, cell edits, parcel coordinates and road-node coordinates back to integers before assigning state. Non-integral, non-finite and out-of-safe-range numeric values remain rejected.
- Full regression suite must rerun; no passing result claimed yet.


### Save validator pass and command payload collision found — 2026-12-10
- Save integrity patch commit `73da1b12ded5ac827b472aa00b8cdcdc00a734ba` passed Godot run 48569526489 (52 domain/persistence checks, 10 stress checks; import and scene launch pass). Earlier failed attempt due to JSON number typing is preserved in QA history.
- Docs gate 48569527054 failed on a false-positive requirement ID match for the phrase `IEEE-754`; correcting wording.
- Further source review found `apply_treasury_delta` acknowledged any repeated command ID, even if the replay carried a different amount. This could silently hide command-ID collisions. The kernel is being changed to reject conflicting payloads; regression test pending.
- Issue #1 remains OPEN / BLOCKED pending Android, offline, spatial, migration and full crash-interruption acceptance.


### Documentation gate regex false-positive persists — 2026-12-10
- Handover gate 48569782543 failed because the phrase `IEEE-754` remained in the system matrix's newly appended historical note. Earlier fix was incomplete; removing all occurrences from matrix now.
- Conflicting command ID payload rejection is in source/test commit `f1e5d0fcb9fdfcb79fbf7b17f26ae69144866c3d`; CI result pending. Issue #1 remains OPEN.


### Verified persistence/idempotency checkpoint — 2026-12-10
- Source/test commit `f1e5d0fcb9fdfcb79fbf7b17f26ae69144866c3d` passed Godot run 48569782331: project import and scene launch, 54/54 domain/persistence assertions and 10/10 bounded stress assertions.
- Verified full-world validation on save writes and primary/backup reads; invalid JSON-world payloads cannot displace a valid backup. Treasury command ID conflicts with a different amount are rejected without mutation.
- Handover gate run 48569960640 PASS. Earlier docs-gate regex false positives remain in QA history.
- Issue #1 remains OPEN / BLOCKED for Android, offline catch-up/event journal, full spatial/routing, migration and actual process-crash/power-loss acceptance.


### Save transaction stage fault injection added — CI pending — 2026-12-10
- Added deterministic stage-interruption seam and recovery assertions for temp open, temp flush, primary backup rotation and new primary commit. Tests verify correct generation is selected after each simulated stop.
- This does not simulate actual power loss, kernel cache loss or durable filesystem barriers. Await CI; keep issue open pending remaining Phase 0 work.


### Save transaction interruption tests verified — 2026-12-10
- Commit `866382fddc2f199471ced415e98828f27f23c32d` passed run 48570443743: 70 domain/persistence checks, 10 stress checks, project import and scene launch. Handover gate 48570443778 passed.
- Issue #1 comment records exact evidence and limitation: simulated transaction-stage states are not real process/power-loss testing. Issue remains OPEN / BLOCKED for remaining Phase 0 criteria.


### Simulation command ledger snapshot restoration — CI pending — 2026-12-10
- Added restorable deterministic kernel snapshot containing tick, treasury and sorted command ID/payload records. Regression tests target idempotency after JSON round-trip and atomic rejection of malformed duplicate command records. Await CI.
- Not yet integrated into the persistent world save envelope; offline catch-up/event journal remains outstanding.


### Simulation snapshot stress assertion failure — correction pending — 2026-12-10
- Run 48570937828 passed import, scene and 78 domain assertions but stress stage failed due to one stale test reference to the old snapshot field. The new snapshot stores ID/amount records; test corrected and awaiting rerun.


### Restorable simulation snapshot verified — 2026-12-10
- Commit `fb9602a88c1c3816dae8ff1b73a6f28811f0ad42` passed Godot run 48571140280 (78 domain/persistence, 10 stress, import and scene launch); gate 48571140192 passed.
- Snapshot preserves tick, treasury and command ID/payload records; replay after restore remains idempotent and conflicting IDs are rejected. Issue #1 comment updated. Issue remains OPEN pending integration into save envelope and all remaining Phase 0 acceptance.


### Combined world/simulation save envelope — CI pending — 2026-12-10
- Added versioned atomic envelope for WorldModel + SimulationKernel snapshot. Validation rejects the entire primary if either domain is invalid; backup recovery returns a matching pair. Legacy world-only Phase 0 saves are read through an explicit compatibility path.
- Await CI evidence for combined round-trip, command dedupe across restore, invalid simulation fallback and legacy read compatibility.


### Combined save envelope smoke parse failure — correction pending — 2026-12-10
- Run 48571641762 passed project import and scene launch but smoke script failed to parse because the new envelope test referenced variables before declaration and had an inferred Variant warning. Corrected with scoped typed variables and a separate legacy fixture; await rerun.


### Combined world/simulation save envelope verified — 2026-12-10
- Commit `3378d4324307f309649762a15182be8757e96d51` passed run 48571871751: 92 domain/persistence checks, 10 stress checks, project import and scene launch. Handover gate 48571871766 passed.
- Combined envelope preserves command identity across reload and rejects the entire primary when either world or simulation payload is invalid; backup restores a matching pair. Legacy world-only compatibility is tested.
- Issue #1 comment updated with exact evidence. Issue remains OPEN for offline catch-up/event journal, Android/device, geometry/routing, migration and actual power-loss durability acceptance.


### Offline catch-up cursor foundation — CI pending — 2026-12-10
- Added a bounded, resumable tick cursor with explicit timestamps, tick duration, maximum elapsed cap, sub-tick carry, snapshot restore, rollback protection and kernel tick consistency checks. Await CI.
- Generic ticks only: no actual economic simulation, wall-clock integration, event journal or cursor-in-envelope persistence yet.


### Offline cursor test correction and stricter validation — CI pending — 2026-12-10
- First run 48572459108 failed one test because mismatch guard was tested on an already completed cursor. Test now uses partial cursor; cursor restore now checks arithmetic consistency and rollback invariants. Await rerun.


### Offline catch-up cursor automated tests passed — 2026-12-10
- Commit `841f8e2380b325626b12157ebcdf9f40a2bdd27a` passed run 48572733624 (112 domain/persistence + 10 stress, import and scene) and gate 48572733667.
- Issue #1 comment records exact evidence and limitations. Issue remains OPEN: cursor is kernel-only, not persisted in combined save, no economic offline simulation, no event journal, real monotonic clock, Android or device acceptance.


### Offline cursor persistence integration — CI pending — 2026-12-10
- Extended combined save envelope to persist/validate offline catch-up cursor alongside world and simulation. Tests cover save/reload/resume and matching backup recovery after invalid cursor. Await CI.
- Still no actual economic offline simulation, event journal or trusted monotonic clock source.


### Offline cursor save integration verified — 2026-12-10
- Commit `304884dd2acb58f46604ecba902c450caa613c47` passed run 48573207637 (122 domain/persistence + 10 stress; import/scene) and gate 48573207596.
- Save envelope now persists/validates matching world, simulation and offline cursor. Issue #1 comment records evidence. Issue remains OPEN for real offline domain simulation, event journal/clock, Android/device, migration, geometry/routing and real power-loss durability.


### Trusted clock abstraction — CI pending — 2026-12-10
- Added deterministic injected-clock abstraction for capped offline wall time and monotonic active-session elapsed time, with rollback protection and persisted sub-second carry. Await CI.
- No platform clock adapter or game-save envelope integration yet; no domain event journal or economic offline simulation.


### Trusted clock test expected-value correction — CI pending — 2026-12-10
- First run 48573797338 failed two expected-value assertions because persisted 500ms carry plus 500ms monotonic delta equals one second. Corrected assertions; await rerun.


### Trusted clock tests verified — 2026-12-10
- Commit `0f5bf5cd7116a6f5f0bd6b9ee49f1a9b03d7f8b6` passed run 48574002649 (141 domain/persistence + 10 stress; import/scene) and gate 48574002653.
- Issue #1 comment updated. Clock abstraction still needs runtime Time adapter and envelope persistence; event journal/offline domain systems, Android/device and real power-loss acceptance remain open.


### Trusted clock runtime and save integration — CI pending — 2026-12-10
- Added Godot Time singleton adapters (wall time for offline plan; monotonic ticks for active session) and optional TrustedClock snapshot in atomic game-save envelope. Tests cover persistence and recovery. Await CI.


### Trusted clock integration test parse failure — correction pending — 2026-12-10
- Run 48574818344 failed only because the test script declared TrustedClockScript twice. Removed duplicate; await rerun.


### Trusted clock integration parse failure — correction pending — 2026-12-10
- Run 48575050720 failed due to duplicate preload constant and test variable scope; corrected. Await rerun.


### Trusted clock save preload failure persists — correction pending — 2026-12-10
- Run 48575314640 failed smoke parse because SaveStore still had duplicate OfflineCatchUpScript preload. Correcting the later declaration; await CI.


### Trusted clock save integration passed — 2026-12-10
- Commit `f915f20148172c9f9d0d16d4d5fa8a31e628d4ea` passed run 48575532218 (150 domain/persistence + 10 stress; import/scene) and gate 48575532114.
- Issue #1 updated with evidence. Issue remains OPEN for event journal, actual offline domain simulation, main lifecycle clock wiring, Android/device, migration and real power-loss durability tests.


### Event journal foundation — CI pending — 2026-12-10
- Added deterministic append-only journal and bounded treasury event replay with duplicate/conflict handling, tick ordering and no-partial-mutation preflight. Await CI. Journal not yet persisted in combined envelope.


### Event journal QA passed — 2026-12-10
- Commit `2c69a0d50576bd64848fd1a0844b30b999163e3e` passed run 48576068933 (164 domain/persistence + 10 stress; import/scene) and gate 48576068827.
- Issue #1 comment updated. Issue remains OPEN: journal currently treasury-only and not persisted in game-save; offline domain processing, Android/device, migration, spatial/routing and real power-loss durability remain open.


### Event journal atomic-save integration — CI pending — 2026-12-10
- Added optional journal snapshot and event cursor to atomic envelope; candidate validation checks cursor bounds. Tests cover replay continuation after reload, idempotent full replay and matching backup recovery. Await CI.


### Event-journal envelope test expected values corrected — CI pending — 2026-12-10
- First run 48576574173 failed two stale expected-state assertions: completed offline cursor yields tick 9; backup is pre-replay at treasury 25/tick 5. Updated; await rerun.


### Event journal save integration verified — 2026-12-10
- Commit `aa1911e69103fc3eebe81bad1d73187fcd78309e` passed run 48576781477 (176 domain/persistence + 10 stress; import/scene) and gate 48576781503.
- Issue #1 comment updated. Issue remains OPEN for broader event types/domain simulation, Android/device, parcel/routing, migrations and genuine crash/power-loss durability acceptance.


### Event cursor/kernel cross-validation gap closed in code — CI pending — 2026-12-10
- Added cross-domain check so persisted event cursor cannot skip an event absent from the simulation's applied-command ledger. Await regression CI.


### Event cursor consistency regression passed — 2026-12-10
- Commit `3f64a7bd6b5dc3bda1309fb5f3abd17b76c40b27` passed run 48577484342 (177 domain/persistence + 10 stress; import/scene) and gate 48577484338.
- Issue #1 updated. Remaining: main-scene runtime orchestration, broader domain events, offline economic systems, Android/device and remaining Phase 0 acceptance.


### Stop checkpoint — 2026-12-10 15:35 UTC
- No issue closure or status change. Issue #1 remains OPEN / BLOCKED. Latest verified event cursor consistency source commit `3f64a7bd6b5dc3bda1309fb5f3abd17b76c40b27`, Godot run 48577484342 PASS; current HEAD docs gate 48577806577 PASS.
- Main-scene runtime orchestration, actual offline domain simulation, Android export/device profiling, parcel/routing, migration and real power-loss durability remain outstanding.
