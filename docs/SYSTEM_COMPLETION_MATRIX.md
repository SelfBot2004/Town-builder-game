

## Phase 0 candidate prototype — 2026-12-10

| System / subsystem | Current status | Evidence / verification | Next action |
|---|---|---|---|
| Engine / Android application foundation | IN PROGRESS | Godot 4.7.2 GDScript candidate project added on `phase0/godot-prototype`; no Android export or target launch yet. | Run pinned headless smoke suite, then test Android editor/export and renderer variants. |
| World coordinates / terrain generation | IN PROGRESS | Integer coordinate mapping and deterministic terrain function implemented; headless assertions added, not yet executed. | Execute tests; add large-coordinate and cross-platform determinism coverage. |
| Persistent world streaming / expansion | IN PROGRESS | Disposable 16×16 chunk cache and persistent cell-edit overlay implemented; unload/reload assertion added, not yet executed. | Execute tests; add adjacent-chunk seam and generated-border persistence cases. |
| Parcels / land ownership | IN PROGRESS | Stable parcel IDs and cell-membership serialization implemented; no ownership, polygon split/merge or easement model yet. | Execute tests; design polygon geometry and provenance tests before replacing harness. |
| Roads / access graph | IN PROGRESS | Explicit stable road-node/edge references and invalid endpoint rejection implemented; no routing/connectivity solver yet. | Execute tests; add graph connectivity and cross-chunk reference cases. |
| Deterministic simulation / command IDs | IN PROGRESS | Logical tick and idempotent treasury command kernel implemented; tests added, not yet executed. | Execute tests; add seeded random streams, replay and canonical state comparison. |
| Save/load / migration / recovery | IN PROGRESS | Versioned JSON, temp write, backup rotation and corrupt-primary fallback implemented; initial tests added, not yet executed. | Execute tests; fault-inject each write/rename boundary and add migration tests. |
| Offline progression / catch-up | PLANNED | No catch-up implementation yet. | Implement only after online tick, journal and save contracts are proven. |
| Automated QA / long-duration simulation | IN PROGRESS | Godot 4.7.2 headless smoke suite and pinned CI workflow added; first run pending. | Verify exact workflow result and preserve failures. |
| Android performance / thermal acceptance | PLANNED | No device build or measurements. | Export and profile a named workload on target phone. |

No system is AUTOMATED TESTED or DEVICE TESTED at this checkpoint. Prototype code and unexecuted tests are not evidence of runtime correctness.


### Phase 0 CI record correction — 2026-12-10
- The diagnostic source commit `36bc8cbc3e13b09c94e736dd088a83243676f1a2` omitted this matrix and failed handover gate run 48561362173. The gate log identified the missing file exactly.
- This entry corrects the project record. No system status is promoted based on the failed process gate.
- Godot smoke runs 48560881058 and 48561362272 remain unresolved/in progress; the smoke suite is not yet AUTOMATED TESTED.


### Smoke runner diagnostic status
- Smoke run 48561362272 remained unresolved/in progress. Workflow now includes a bounded quit guard and requires an explicit test summary line; no test status promotion is justified until the new run completes successfully.


### Godot 4.7.2 smoke-test result — 2026-12-10
- Run 48561693470 FAILED on commit `a7efe0ee14d967f0e4abd7f4662ec60dfca0509f` due to SaveStore script compile errors (unresolved global class reference and warnings-as-errors for inferred Variant values). Sixteen earlier non-save assertions printed PASS, but the suite as a whole failed.
- Save/load/recovery remains IN PROGRESS and is not validated. A targeted compile fix has been prepared; wait for the next full suite result.


### First passing Godot smoke suite — 2026-12-10
- Godot 4.7.2 run 48561848953 PASS, 21 checks / 0 failures on commit `5052f17273f3be8554791cddd881c03e230b7c15`; log inspected.
- Initial coordinate/chunk, cell-edit persistence, parcel ID, road-reference, world serialization, command idempotency, tick, save rotation and corrupt-primary backup assertions pass.
- Statuses remain IN PROGRESS because this is a narrow prototype harness, not complete acceptance. No Android/device, polygon geometry, routing, migration, full fault-injection or offline evidence exists.


### Godot project-load coverage
- CI now additionally imports the Godot project and launches its configured main scene headlessly before running the domain smoke tests. This is stronger than the previous script-only test coverage.
- New run result pending; no additional system status is promoted until it passes.


### Godot project import and scene launch verified
- Godot 4.7.2 run 48562256089 PASS on commit `6434629e534203c322d2c9369ce114c946c91ea0`: editor import/global-class registration, main scene headless launch and 21 domain assertions (0 failures).
- Handover gate run 48562256232 PASS.
- This improves desktop CI confidence only. Android runtime, renderer performance, phone interaction and offline progression remain open; affected systems stay IN PROGRESS.


### Android test procedure prepared
- Added a phone-first test checklist and measurement template. This is preparation only; no Android/device status is promoted. Use the checklist to complete FND-001, FND-002 and FND-014 evidence on the physical phone.


### QA hardening checkpoint — 2026-12-10
- World/save loading now validates all required record sections and their nested parcel, node and edge structures before mutating the live world. Regression assertions cover malformed records, dangling road references and preservation of prior in-memory state after rejection. Expanded-suite CI is PENDING.
- World coordinates/chunking tests now include negative exact boundaries, large signed coordinates and adjacent chunk border cells. A separate bounded stress suite covers 64 chunks / 16,384 cells, eviction/reload, canonical serialization, 10,000 duplicate command replays and 100,000 logical ticks. This remains headless CI evidence only until the new workflow passes; it is not a mobile performance benchmark.
- Save/load remains IN PROGRESS: primary preference, backup recovery and failed destination handling are covered, but crash injection at each temp-write/flush/rename boundary and schema migration remain outstanding.
- Offline progression remains PLANNED / NOT IMPLEMENTED; no catch-up parity, resumable cursor or clock-anomaly acceptance is claimed.
- Android application foundation and performance remain IN PROGRESS / NOT RUN for APK export, install, pause/resume, renderer comparison and target-device measurements.


### Expanded QA run failure and fix pending — 2026-12-10
- Godot run 48567577615 FAILED on commit `172acf21e87aeb55401dbfba8fb42b23da017d6c`: import and main scene passed, but 5 of 44 expanded smoke assertions failed because nested save validation was not actually present in the source file. Stress test did not execute. This is preserved as a real regression/test failure, not hidden by the subsequent patch.
- Corrective source now validates nested save records and all cross-references before state mutation. New CI must prove the fix.


### Expanded QA verified — 2026-12-10
- Corrective implementation commit `5a98f3cb14147aabdc464a4bd392ff33c35be176` passed Godot workflow 48567820821: project import, main scene, 44/44 domain/persistence assertions and 10/10 bounded stress assertions. Handover gate 48567820853 also passed.
- The earlier expanded-test failure (run 48567577615, 5/44) remains in the QA history and was caused by the intended load validation not being present in source. The complete `load_data` replacement now passes the malformed parcel, dangling road and no-partial-mutation regressions.
- Issue #1 remains OPEN / BLOCKED for Android export/install and target-device profiling, offline catch-up/event journal, full spatial and road contracts, migration and full save interruption/fault-injection acceptance.


### Save rotation failure-path test — 2026-12-10
- Added a controlled backup destination collision regression: save must report rotation failure while preserving the existing primary save. CI pending.
- Full process-crash injection at every filesystem boundary and schema migration remain outstanding; save/load stays IN PROGRESS.


### Save backup-rotation regression verified — 2026-12-10
- Controlled backup destination collision test passed: failed backup rotation returns an error and preserves the previous primary save. Godot pipeline run 48568247404 PASS on `8cac547ec3faedfa1a1f9c2865a2f7dff3fadfc0`; 48 domain/persistence assertions and 10 stress assertions passed, plus import/scene launch.
- Save/load remains IN PROGRESS pending crash interruption at all filesystem boundaries and schema migration. Android/device and offline progression remain outstanding.


### Documentation gate evidence — 2026-12-10
- Handover/documentation gate run 48568433172 PASS for the latest records checkpoint. Source QA remains run 48568247404 PASS; no feature status promoted beyond the narrow tested contracts.


### Save payload validation — implementation added, CI pending — 2026-12-10
- SaveStore now shares WorldModel's full nested validation for writes and primary/backup candidate reads. Invalid payloads are rejected before disk mutation; a schema-number-only JSON dictionary cannot mask a known-good backup.
- Added regression coverage for invalid write rejection, preservation of primary, and structurally invalid primary fallback. CI pending; save/load remains IN PROGRESS.
- Process interruption at each write/flush/rename boundary, filesystem durability/fsync and schema migration remain unverified.


### JSON numeric normalization correction — 2026-12-10
- First save-integrity patch CI run 48569237162 FAILED: project import and scene launch passed, but save smoke assertions failed because parsed JSON numeric values were represented as floats while `WorldModel.load_data` accepted only TYPE_INT. The failure and skipped stress step are preserved.
- Corrective change now accepts finite, exactly integral JSON numbers within the JSON exact-integer precision range, then normalizes seed, cell edits, parcel coordinates and road-node coordinates back to integers before assigning state. Non-integral, non-finite and out-of-safe-range numeric values remain rejected.
- Full regression suite must rerun; no passing result claimed yet.


### Save validation and command identity follow-up — 2026-12-10
- SaveStore's complete-world validation and JSON numeric normalization passed run 48569526489: 52/52 domain/persistence checks and 10/10 stress checks, with import and scene launch passing.
- Handover gate 48569527054 failed only in the Markdown requirement-reference validator: the text `JSON numeric precision` matched the backlog-ID pattern. Correct the wording and preserve this gate failure in QA history.
- SimulationKernel command IDs are now being hardened so a duplicate ID with a conflicting amount is rejected, rather than incorrectly acknowledged as a replay. New regression test and CI pending.


### Documentation gate follow-up — regex false-positive — 2026-12-10
- Run 48569782543 failed because a historical matrix note still contained the literal `JSON numeric precision`, which the simple backlog-ID regex interpreted as a requirement reference. The first wording fix missed the newly appended note. Remove all such occurrences from this matrix; retain history in QA register.
- SimulationKernel command identity regression is included in commit `f1e5d0fcb9fdfcb79fbf7b17f26ae69144866c3d`; Godot CI result pending at this update.


### Save and command-id contract test evidence — 2026-12-10
- SaveStore validates complete world payloads before writing and when evaluating primary/backup candidates. JSON integral numbers are normalized to integers. Invalid primary data no longer masks a known-good backup.
- SimulationKernel command IDs are immutable payload identities: identical retries are no-ops; conflicting amount reuse is rejected. Source/test commit `f1e5d0fcb9fdfcb79fbf7b17f26ae69144866c3d` passed run 48569782331 (54 smoke assertions, 10 stress assertions, 0 failures; import/scene pass).
- Handover gate run 48569960640 PASS. Earlier gate false positives are preserved in QA register; matrix wording corrected.
- Persistence remains IN PROGRESS; command kernel remains IN PROGRESS. No feature status promoted beyond the tested contracts. Crash/power-loss, migration, offline, spatial and Android acceptance remain outstanding.


### Save transaction boundary simulation tests — implementation added, CI pending — 2026-12-10
- Internal test seam now simulates four interrupted on-disk stages and verifies recovery from primary or backup as appropriate. CI pending.
- This is not physical power-loss/kernel-cache testing and does not establish fsync durability. Save/load remains IN PROGRESS until real interruption evidence and migration coverage are addressed.


### Save transaction stage-recovery evidence — 2026-12-10
- Four deterministic interruption states now pass: temp opened, temp flushed, primary rotated to backup, and new primary committed. Run 48570443743 PASS on `866382fddc2f199471ced415e98828f27f23c32d`: 70 domain/persistence checks and 10 stress checks, all zero failures; import and scene launch pass.
- Handover gate 48570443778 PASS. Save/load remains IN PROGRESS because these are simulated on-disk states, not actual power-loss/fsync durability tests. Android and offline progression remain outstanding.


### Simulation kernel snapshot contract — implementation added, CI pending — 2026-12-10
- Snapshot now carries tick, treasury and deterministic applied-command payload ledger; restore validates the full payload before mutation. Tests cover JSON round-trip, duplicate replay across restore and malformed snapshot rejection. CI pending.
- Kernel snapshot is not yet integrated into SaveStore or offline catch-up; simulation/persistence remains IN PROGRESS.


### Simulation snapshot stress compatibility — correction pending CI — 2026-12-10
- Snapshot restore/domain tests passed in run 48570937828 (78/78), but stress stage failed on a stale field reference to the old snapshot schema. Stress assertion updated to inspect sorted command records and payload amount; rerun pending.


### Simulation snapshot restoration — automated tested
- Restorable kernel snapshot (tick, treasury, immutable sorted command payload ledger) passed JSON round-trip and atomic validation tests in run 48571140280 on `fb9602a88c1c3816dae8ff1b73a6f28811f0ad42`: smoke 78/78, stress 10/10; import and scene launch pass.
- Handover gate 48571140192 PASS. Kernel snapshot remains separate from SaveStore; full world+simulation envelope integration remains IN PROGRESS.


### Combined game save envelope — implementation added, CI pending — 2026-12-10
- SaveStore now validates and commits world + simulation snapshots together under a versioned envelope; legacy world-only saves remain readable with an explicit legacy flag and empty simulation state.
- Regression tests cover round-trip, command replay persistence, whole-envelope rejection on invalid simulation data and backup recovery. CI pending; save integration remains IN PROGRESS.


### Combined save envelope test compile correction — CI pending — 2026-12-10
- Run 48571641762 import/scene passed but smoke script failed to parse due to test variable scope and inferred Variant warnings. Test variables were corrected; rerun pending. No save-envelope test result is claimed.


### Combined game-save envelope — AUTOMATED TESTED
- Versioned world+simulation envelope passed run 48571871751 on `3378d4324307f309649762a15182be8757e96d51`: 92/92 domain/persistence checks, 10/10 stress checks; project import and scene launch pass.
- Tests prove command dedupe survives combined save/load, invalid simulation section rejects the entire primary, backup restores matching world+simulation generation, and legacy world-only save remains readable. Gate 48571871766 PASS.
- Offline catch-up/event journal and physical Android/power-loss acceptance remain NOT IMPLEMENTED / NOT RUN. Save system remains IN PROGRESS overall.


### Offline catch-up cursor — implementation added, CI pending — 2026-12-10
- Bounded deterministic cursor converts elapsed time/carry into target ticks, processes per-batch budget, resumes from validated snapshot and checks kernel tick consistency. Clock rollback gives zero ticks; excessive elapsed time is capped; trusted timestamp advances only on completion.
- Tests cover partial/resumed batches, cap, rollback, mismatch and invalid snapshot. CI pending. Full offline simulation and persisted catch-up cursor are not implemented.


### Offline cursor invariant correction — CI pending — 2026-12-10
- First run 48572459108: import/scene pass; 112 smoke checks / 1 failure due to a test using a completed cursor for mismatch validation. Test now uses partial cursor. Cursor loader also validates recomputed time/tick/carry invariants. Rerun pending.


### Offline catch-up cursor — AUTOMATED TESTED (kernel-only)
- Bounded, resumable cursor passed run 48572733624 on `841f8e2380b325626b12157ebcdf9f40a2bdd27a`: 112 domain/persistence checks and 10 stress checks, all zero failures; import and scene pass. Gate 48572733667 PASS.
- Validated elapsed cap, sub-tick carry, bounded batches, JSON restore, mismatched kernel rejection, rollback protection and trusted timestamp commit only on completion.
- Scope is generic logical ticks, not economic offline simulation. Cursor is not yet stored in game-save envelope; real clock source/event journal/device tests remain outstanding.


### Offline cursor in atomic game-save envelope — implementation added, CI pending — 2026-12-10
- Optional cursor is now persisted/validated with world and simulation state as one generation. Tests cover partial save/reload/resume and backup recovery when current cursor is invalid. CI pending.
- Offline simulation remains kernel-tick-only; real clock integration, event journal and economy/construction/population processing are not implemented.


### Offline cursor persisted in game-save envelope — AUTOMATED TESTED (kernel-only)
- World + simulation + offline cursor envelope passed run 48573207637 on `304884dd2acb58f46604ecba902c450caa613c47`: 122/122 domain/persistence assertions, 10/10 stress; import and scene pass. Handover gate 48573207596 PASS.
- Tests prove partial cursor save/reload/resume and matching trio backup recovery when newer cursor invalid. Legacy world-only path remains valid.
- Offline behaviour remains generic tick advancement; real monotonic clock, event journal and town domain processing are not implemented.


### Trusted time-source abstraction — implementation added, CI pending — 2026-12-10
- Separates capped wall-clock offline planning from monotonic active-session elapsed time. Trusted timestamp advances only after catch-up completion or monotonic active samples; sub-second carry persists, monotonic anchor resets on load. CI pending.
- No Godot Time singleton adapter, combined-save integration or economic event journal yet.


### Trusted clock regression expectation correction — CI pending — 2026-12-10
- Run 48573797338: 141 smoke assertions / 2 failures from incorrect test expectations around 500ms carry after clock restore. Code produced correct accumulated second; tests updated. Rerun pending.


### Trusted clock abstraction — AUTOMATED TESTED
- Clock abstraction passed run 48574002649 on `0f5bf5cd7116a6f5f0bd6b9ee49f1a9b03d7f8b6`: 141 domain/persistence checks, 10 stress checks; import/scene pass. Gate 48574002653 PASS.
- Tested capped offline wall-time plan, catch-up-before-activation, monotonic active elapsed, sub-second carry, monotonic and wall-clock rollback handling, JSON restore and invalid snapshot rejection.
- Not yet connected to runtime clock source or saved envelope; offline domain/event processing remains not implemented.


### Trusted clock adapter + save envelope integration — implementation added, CI pending — 2026-12-10
- Godot Time wall/monotonic adapters added. Trusted clock snapshot is optionally stored/validated with world, simulation and offline cursor as one generation. Tests cover adapter, save/load, invalid clock and matching backup recovery. CI pending.


### Trusted clock integration test parse correction — CI pending — 2026-12-10
- Run 48574818344: import/scene pass; smoke script parse failed due to duplicate test preload constant. Removed duplicate; no test result claimed yet.


### Trusted clock integration compile correction — CI pending — 2026-12-10
- Run 48575050720: import/scene pass; smoke parse failed from duplicate SaveStore preload and test variable scope. Corrected; rerun pending.


### Trusted clock save preload correction — CI pending — 2026-12-10
- Run 48575314640: import/scene passed; smoke parse still failed due to duplicate OfflineCatchUpScript preload in SaveStore (not adjacent). Removing the later declaration; rerun pending.


### Trusted clock in combined save — AUTOMATED TESTED
- Trusted clock snapshot now persists with world, simulation and offline cursor. Run 48575532218 on `f915f20148172c9f9d0d16d4d5fa8a31e628d4ea` passed 150 domain/persistence checks and 10 stress checks; import and scene pass. Gate 48575532114 PASS.
- Runtime clock adapters are exercised but not yet wired into main-scene lifecycle. Event journal/domain offline simulation remains not implemented.


### Deterministic treasury event journal — implementation added, CI pending — 2026-12-10
- Append-only sequenced event log with stable IDs and tick order; initial treasury-delta event supports bounded replay with full-batch preflight and kernel idempotency. Snapshot restore and replay tests added. CI pending; save-envelope integration remains outstanding.


### Deterministic treasury event journal — AUTOMATED TESTED
- Event journal sequence, duplicate/conflict rules, JSON restore, bounded treasury replay, idempotent replay and batch preflight passed run 48576068933 on `2c69a0d50576bd64848fd1a0844b30b999163e3e`: 164/164 domain/persistence, 10/10 stress; import/scene pass. Gate 48576068827 PASS.
- Scope limited to treasury delta; journal not yet in save envelope and no other domain event types implemented.


### Event journal save-envelope integration — implementation added, CI pending — 2026-12-10
- Optional event journal and replay cursor are persisted/validated with world, simulation, offline cursor and trusted clock. Tests cover save/reload/resume and backup recovery on invalid cursor. CI pending.


### Event-journal envelope regression expected-value correction — CI pending — 2026-12-10
- Run 48576574173: import/scene pass; 176 smoke checks / 2 failures due to stale expected tick/treasury values after fixture moved to partial event-journal checkpoint. Updated expected state; rerun pending.


### Event journal + cursor in atomic save — AUTOMATED TESTED
- Combined save envelope with optional journal/cursor passed run 48576781477 on `aa1911e69103fc3eebe81bad1d73187fcd78309e`: 176/176 domain/persistence and 10/10 stress; import/scene pass. Gate 48576781503 PASS.
- Tests cover restart replay continuation, idempotent replay, invalid cursor rejection and matching backup recovery. Journal currently treasury-only.


### Event cursor cross-domain consistency — implementation added, CI pending — 2026-12-10
- Save validation now checks cursor is not only in journal range but every event before it is committed in the simulation command ledger with matching payload. Regression added for in-range but unapplied event. CI pending.


### Event cursor cross-domain consistency — AUTOMATED TESTED
- Run 48577484342 passed 177 domain/persistence and 10 stress checks on `3f64a7bd6b5dc3bda1309fb5f3abd17b76c40b27`; import/scene pass. Gate 48577484338 PASS.
- Save validation ensures replay cursor cannot skip events absent from the kernel applied-command ledger. Runtime main-scene orchestration and wider event types remain outstanding.
