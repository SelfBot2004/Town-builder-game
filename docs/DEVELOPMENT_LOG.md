

## 2026-12-10 — Phase 0 Godot candidate prototype started
- Refreshed the mandatory handover files, active branch, HEAD, issue/PR state, recursive tree and latest workflow runs before repository work.
- Started isolated branch `phase0/godot-prototype` from development HEAD `88259b8beb4627e3d17042b3a6ff832863931c57`; main remains untouched.
- Added a Godot 4.7.2 GDScript candidate project with a small isometric scene, deterministic integer-coordinate terrain, disposable chunk cache, persistent cell edits, stable parcel IDs, explicit road graph references, idempotent treasury command IDs, logical ticks and versioned backup save/recovery code.
- Added headless smoke tests for negative chunk coordinates, deterministic terrain, edit persistence across chunk unload/reload, parcel/road reference validation, command idempotency, tick progression, save round-trip and corrupt-primary backup recovery.
- Added a pinned-version GitHub Actions headless smoke-test workflow and the engine evaluation dossier. Godot remains provisional; no engine lock has been made.
- External evidence reviewed: Godot 4.7.2 stable release; current Android renderer/editor requirements and Android export instructions; Android Developers engine overview; Unity Android compatibility; Defold platform/render documentation; libGDX OpenGL ES documentation. See `docs/ENGINE_EVALUATION.md`.
- Automated smoke tests: ADDED, NOT YET EXECUTED at checkpoint creation. CI result pending.
- Android export/install, phone editor workflow, renderer comparison, physical-device profiling, polygon parcel geometry, event journal and offline catch-up: NOT RUN / NOT IMPLEMENTED.
- Known prototype limitation: parcels are represented by explicit cell membership only to exercise stable IDs and references; this is not the final geometry model.


### Prototype implementation evidence refresh
- Implementation commit: `3bd54b6ecdc72b024be66e84fd17eca0d2f3ffdd` on `phase0/godot-prototype`.
- Handover/documentation gate run 48560880890: PASS. This validates required handover and documentation checks only.
- Godot headless smoke run 48560881058: IN PROGRESS at refresh; outcome not yet available, so no pass is claimed.
- Local Godot execution was not possible because the container could not resolve github.com to retrieve the pinned executable. CI is the active execution environment.
- Issue #1 remains open; no Android or device evidence exists.


### Smoke-run diagnostic adjustment
- Godot run 48560881058 remained IN PROGRESS with its test step active; no job logs were yet available. No result is inferred.
- Updated test runner to execute synchronously during SceneTree initialization, explicitly close files and bound the process to 120 seconds (job timeout five minutes). This is a diagnostic change, not evidence of a fix; verify the subsequent run.


### Handover-gate failure preserved
- Run 48561362173 FAILED on commit `36bc8cbc3e13b09c94e736dd088a83243676f1a2` because `docs/SYSTEM_COMPLETION_MATRIX.md` was omitted from a source-changing commit. Exact workflow log confirmed the missing required file. The gate behaved as designed.
- Corrective checkpoint adds the missing matrix update and records this failure; do not rewrite the prior result.
- Godot headless runs 48560881058 and 48561362272 remain IN PROGRESS at this check; no smoke-test result is claimed.


### Smoke runner bounded-execution update
- The previous smoke workflow (run 48561362272) remained in progress at its test step after the direct-initialization patch; no log output was available. Root cause remains unknown.
- Updated the workflow to use Godot `--quit-after 5`, a 120-second process timeout and a required summary-line grep. This is a guard against a hung or uninvoked runner, not a claim that tests pass.


### Godot save-store compile defect
- Godot 4.7.2 run 48561693470 FAILED at compile/runtime: `WorldModel` was not visible in the save-store script, and two Variant inference warnings were treated as errors. The save test could not call the static save method after dependent-script compilation failed.
- The preceding 16 assertions for coordinate mapping, deterministic terrain, chunk edit persistence, parcel/road references, serialization and command/tick behavior printed PASS. The overall suite did not pass because save tests were blocked.
- Corrected SaveStore by preloading the world model script and explicitly typing parsed candidates as Variant. Await the next run before claiming the fix.


## 2026-12-10 — First passing Godot Phase 0 smoke suite
- Fixed SaveStore compilation by preloading WorldModel explicitly and typing nullable parsed save values as Variant.
- Godot 4.7.2 headless run 48561848953 PASS on commit `5052f17273f3be8554791cddd881c03e230b7c15`: 21 checks, 0 failures. Exact log inspected; all assertions passed, including backup recovery after corrupting the primary save.
- Handover/documentation gate run 48561849107 PASS on the same commit.
- Earlier failures preserved: 48561693470 SaveStore compile failure; 48561362272 same compile failure and 2-minute timeout; 48561362173 missing system matrix in a source commit. Corrections and evidence are recorded in QA_TEST_REGISTER.md.
- This is a narrow automated prototype result only. Android export/install/device profiling, renderer comparison, polygon parcels, event journal, migrations, full fault injection and offline catch-up remain NOT RUN / NOT IMPLEMENTED.


### Godot project-load coverage expanded
- Added CI steps to import the project and launch the main scene headlessly before running the domain smoke suite. Previous passing run 48561848953 only exercised preloaded domain/test scripts and did not independently validate the main scene.
- This adds a useful project-level parser/scene-load check; the new CI result is pending.


### Godot project import, scene launch and smoke CI pass
- Godot 4.7.2 run 48562256089 PASS on commit `6434629e534203c322d2c9369ce114c946c91ea0`. Inspected logs confirm: headless editor import completed, global classes registered, main scene launched without script/parser/runtime errors, and all 21 domain smoke checks passed with 0 failures.
- Handover/documentation gate run 48562256232 PASS on the same commit.
- The result is desktop/Linux headless CI evidence only. Android export/install, renderer comparison, touch UX, device performance/thermal profiling and offline progression remain unverified.


### Android target-device handoff prepared
- Added `docs/ANDROID_DEVICE_TEST_CHECKLIST.md` covering the official Android editor install, project ZIP import, in-editor launch, debug APK export/install, pause/resume, renderer comparison and measurements.
- The checklist is procedural only. Android editor import, APK export/install and target-device profiling remain NOT RUN.


### QA hardening and save-integrity regression work — 2026-12-10
- Rechecked mandatory instructions, handover, active branch/HEAD, open issue #1, absence of open PRs, source, smoke tests, engine evaluation and Android checklist before changing the prototype.
- Re-ran baseline Godot workflow 48562256089 (attempt 2): PASS on commit `6434629e534203c322d2c9369ce114c946c91ea0`; inspected job logs confirming editor import, main scene launch and 21/21 original assertions. This was a baseline rerun, not a test of the new patch.
- Found and fixed a data-integrity hole in `WorldModel.load_data`: complete payload validation now happens before any live state mutation; required sections, integer cell edits, parcel coordinate pairs, road-node coordinate pairs and road-edge references are checked.
- Expanded `phase0_smoke.gd` with negative boundary, adjacent chunk, large coordinate, malformed save, no-partial-mutation, command-ID and save failure-path assertions.
- Added `phase0_stress.gd` for a signed 8×8 chunk / 16,384-cell streaming workload, edit persistence after eviction/reload, serialization parity, 10,000 duplicate command deliveries and 100,000 logical ticks.
- Expanded the pinned Godot CI workflow with bounded timeouts for the stress suite. New patch CI is pending; do not claim it passes until logs are inspected.
- Files changed in this checkpoint: world model, smoke tests, new stress test, Godot workflow and required QA/development/matrix/issue/handover records.
- Not done: offline catch-up, event journal, polygon parcel operations, road routing, schema migration, full write/rename-boundary fault injection, Android APK export/install and physical device profiling. These remain separate acceptance tasks; no engine lock or broad gameplay start is authorised by this QA patch.


### Expanded QA failure and correction — 2026-12-10
- New CI run 48567577615 FAILED on commit `172acf21e87aeb55401dbfba8fb42b23da017d6c`. Import and scene launch passed; expanded smoke test ran 44 assertions with 5 failures; stress test was skipped. The failing cases exposed that the intended nested-save validation was absent from the committed world model. Inspected the actual branch file and confirmed it still had only top-level dictionary checks.
- Preserved the failure in `QA_TEST_REGISTER.md`. Corrective patch now replaces the full `load_data` implementation directly and validates required sections, typed cell edits, parcel coordinate arrays, road-node positions and road-edge endpoint references before mutating live state.
- Handover gate run 48567577669 PASS. Corrective source patch CI pending. No claim of test pass until rerun.


### Expanded QA correction verified — 2026-12-10
- First expanded attempt run 48567577615 failed with 5/44 assertions. Inspection found the intended validation code had not been included in the committed source. Failure preserved in QA register; handover gate itself passed.
- Replaced the complete `WorldModel.load_data` implementation in commit `5a98f3cb14147aabdc464a4bd392ff33c35be176`, validating required sections, typed edit values, parcel cell pairs, road-node coordinate pairs and road-edge endpoint references before any state mutation.
- Corrected expanded CI run 48567820821 PASS: import and scene launch passed; domain/persistence suite 44/44; bounded stress suite 10/10. Exact logs inspected. Handover gate 48567820853 PASS.
- GitHub issue #1 updated with the failure, correction, exact commit and test evidence; issue remains OPEN because Android and remaining Phase 0 acceptance are outstanding.
- No Android APK, device, offline catch-up, event-journal, polygon, routing, migration or full save-boundary fault-injection results are claimed.


### Save rotation failure-path regression added — 2026-12-10
- Added a controlled backup-path collision test to force `save_atomic` to fail while moving the existing primary into backup position. The test verifies the existing primary remains valid and unchanged after the failure, and cleans up the fixture.
- This improves write-path failure coverage but does not replace crash injection at temp-write, flush, rename and recovery boundaries. CI pending.


### Save backup-rotation failure path verified — 2026-12-10
- Added the backup destination collision regression to verify a failed primary-to-backup rename leaves the previous primary readable. Godot run 48568247404 PASS on commit `8cac547ec3faedfa1a1f9c2865a2f7dff3fadfc0`: 48/48 domain/persistence checks and 10/10 bounded stress checks; project import and scene launch also passed.
- Handover gate run 48568246891 PASS. Exact job logs inspected.
- Save/load remains IN PROGRESS: this tests one controlled rename failure, not every process interruption boundary or schema migration. No Android/device or offline progression acceptance is claimed.


### Final handover gate verification — 2026-12-10
- Documentation checkpoint parent HEAD: `e17dc71e51fbbb3ea3d97fd569a6fb67c2c2a83a`.
- Handover/documentation gate run 48568433172 PASS. Latest source/test run 48568247404 remains PASS (48 domain/persistence checks, 10 stress checks). Main and development remain unchanged.


### Save payload integrity hardening — 2026-12-10
- Found a second save-validation gap: `SaveStore._read_valid` previously treated any JSON dictionary with the current schema number as a valid world, even if required sections or nested references were absent. This could make a structurally broken primary block recovery from a good backup.
- Save writes now validate the complete world through `WorldModel.load_data` before touching disk. Save reads apply the same validation before selecting primary or backup. The write path also checks the FileAccess error after flush and removes a failed temporary file.
- Expanded smoke assertions cover rejecting incomplete payloads without replacing the committed primary, forced backup-rotation failure with a valid replacement payload, and fallback from valid-JSON-but-invalid-world primary to a valid backup.
- CI result pending. Full process-kill/power-loss injection and durable fsync semantics remain unproven; this patch is not a claim of complete crash consistency.


### JSON numeric normalization correction — 2026-12-10
- First save-integrity patch CI run 48569237162 FAILED: project import and scene launch passed, but save smoke assertions failed because parsed JSON numeric values were represented as floats while `WorldModel.load_data` accepted only TYPE_INT. The failure and skipped stress step are preserved.
- Corrective change now accepts finite, exactly integral JSON numbers within the IEEE-754 exact integer range, then normalizes seed, cell edits, parcel coordinates and road-node coordinates back to integers before assigning state. Non-integral, non-finite and out-of-safe-range numeric values remain rejected.
- Full regression suite must rerun; no passing result claimed yet.


### Save validation JSON normalization verified; follow-up idempotency hardening — 2026-12-10
- SaveStore now validates complete world data before writing and before selecting primary/backup candidates. WorldModel accepts only finite integral JSON numeric values within exact precision limits and normalizes them back to integer state.
- Godot run 48569526489 PASS on `73da1b12ded5ac827b472aa00b8cdcdc00a734ba`: project import + scene launch; 52 domain/persistence assertions, 0 failures; 10 stress assertions, 0 failures. The earlier save-validation attempt failed 4 assertions due to JSON numeric type handling; failure and correction retained in QA register.
- Documentation gate run 48569527054 FAILED because the phrase `IEEE-754` was misread by the backlog-ID regex as an undefined requirement. This is recorded in QA; wording is corrected in this checkpoint.
- Additional logic review found command IDs were treated as duplicate even when a retry reused the ID with a different treasury amount. Kernel now treats command ID as an immutable payload identity: same ID/same amount is an idempotent acknowledgement; same ID/different amount is rejected without mutation. Regression assertions added; CI pending.


### Documentation gate regex false-positive — correction still required — 2026-12-10
- Handover gate 48569782543 FAILED: `docs/SYSTEM_COMPLETION_MATRIX.md` still contained the phrase `IEEE-754` in the historical explanation of run 48569527054. The earlier replacement changed the original sentence but not the newly appended history line. No source failure implicated.
- Remove the triggering phrase from the matrix entirely; retain details in QA/development/handover records. Godot run 48569782331 is pending at this record update.


### Save recovery and command idempotency hardened — 2026-12-10
- Full world validation now runs on both save writes and primary/backup reads; invalid payloads cannot be committed or mask a known-good backup. JSON integral numbers are normalized into integer model state. File write error after flush is checked and failed temp files are removed.
- Simulation command IDs now bind to immutable payload amounts. Identical retries are acknowledged without applying twice; same ID with a different amount is rejected. This closes a silent command-ID collision hole.
- Source/test commit `f1e5d0fcb9fdfcb79fbf7b17f26ae69144866c3d` passed Godot run 48569782331: import + scene launch, 54/54 smoke checks, 10/10 stress checks. Exact logs inspected.
- Save validation first attempt run 48569237162 failed 4 assertions due to JSON numeric representation. Corrective commit `73da1b12ded5ac827b472aa00b8cdcdc00a734ba` passed run 48569526489 with 52/52 smoke and 10/10 stress.
- Docs gate failures 48569527054 and 48569782543 were caused by a false-positive backlog-ID regex match in the matrix; wording was corrected. Latest gate 48569960640 PASS.
- Updated issue #1 with exact source/test commit and CI evidence; issue remains OPEN / BLOCKED for remaining Phase 0 acceptance.
- Remaining: true process-crash/power-loss injection at temp-write/flush/rename boundaries, filesystem durability guarantees, schema migration, event journal/offline catch-up, parcel polygon/routing contracts and Android export/install/device profiling.


### Save transaction interruption-stage fault seam — 2026-12-10
- Added internal `_save_atomic` fault seam and four recovery tests at temp-open, temp-flush, primary-to-backup rotation and new-primary commit boundaries. Each simulates the on-disk state left at that stage and verifies `load_best` chooses the expected committed generation.
- This is deterministic transaction-state fault injection, not a real process kill, kernel cache loss, physical power interruption or proof of fsync durability. Keep those limitations explicit.
- Prior source baseline commit `f1e5d0fcb9fdfcb79fbf7b17f26ae69144866c3d` passed run 48569782331 (54 smoke, 10 stress); docs gate 48570191071 passed. New source CI pending.


### Save transaction interruption-stage QA passed — 2026-12-10
- Commit `866382fddc2f199471ced415e98828f27f23c32d` passed Godot run 48570443743: project import + scene launch; 70/70 domain/persistence assertions; 10/10 stress assertions. Exact logs inspected.
- Added four simulated interruption checkpoints: temp open, temp flush, primary rotated to backup, and new primary committed. Normal recovery selected the expected committed generation at each stage.
- Handover gate run 48570443778 PASS. Issue #1 comment updated with exact evidence.
- These tests simulate saved filesystem states; they do not establish power-loss durability, kernel cache flush semantics or actual process-kill behaviour. Those remain open alongside schema migration, event journal/offline catch-up, parcel/road contracts and Android device acceptance.


### Deterministic simulation snapshot restoration — 2026-12-10
- SimulationKernel snapshot now serializes schema version, tick index, treasury and sorted applied-command records containing immutable command ID + amount. Added full pre-mutation validation/normalization in `load_snapshot`.
- Regression tests JSON round-trip the snapshot, restore it, and verify command deduplication/conflict rejection survives restoration. Malformed duplicate command records must be rejected without changing live state.
- This is not yet integrated into the world save envelope and does not constitute offline catch-up/event journaling. New CI pending.


### Simulation snapshot stress assertion correction — 2026-12-10
- First run 48570937828 on `cda7e5bef9e09c5ed5e4c20445b6450ef18eea78`: import/scene and 78/78 smoke assertions passed; stress suite failed because one final assertion still referenced the old `applied_command_ids` snapshot field. The kernel now exposes `applied_commands` records with ID + amount.
- Updated the stress assertion to validate the new deterministic record and amount. Failure preserved in QA register; corrected CI pending.


### Restorable simulation snapshot verified — 2026-12-10
- SimulationKernel now snapshots schema version, tick, treasury and sorted immutable command ID/amount records, with complete pre-mutation restore validation.
- Commit `fb9602a88c1c3816dae8ff1b73a6f28811f0ad42` passed run 48571140280: import + scene launch, 78/78 domain/persistence checks and 10/10 stress checks. Handover gate 48571140192 PASS.
- First run 48570937828 failed only in stress because its last assertion still referenced the previous snapshot field. Preserved in QA; updated assertion and rerun passed.
- Updated issue #1 with evidence. Next step is to integrate world and simulation snapshots in one validated save envelope so restart recovery preserves command deduplication state. This is not yet implemented.


### Combined world/simulation save envelope — 2026-12-10
- SaveStore now supports a versioned envelope containing both validated WorldModel data and SimulationKernel snapshot. The envelope is committed/recovered atomically as one file, preventing a new world generation from being paired with an old simulation ledger.
- Added explicit legacy world-only compatibility: old Phase 0 world saves still load and return an empty kernel snapshot marked `legacy_world_only`; caller must persist the new envelope on a later save.
- Tests cover envelope save/load, command dedupe after combined restore, invalid simulation section causing whole-primary rejection and backup recovery, and legacy world-only reads. CI pending.


### Combined save envelope test scope correction — 2026-12-10
- First CI run 48571641762 failed at smoke-script parse: combined envelope tests referenced local `file` / `save_path` variables before declaration and inferred JSON parse output as Variant under warnings-as-errors. Project import and main scene passed; stress skipped.
- Fixed by using a dedicated explicitly typed game-file variable and a standalone legacy-world fixture. Preserve the parse failure; rerun pending.


### Combined game-save envelope verified — 2026-12-10
- SaveStore now supports a versioned atomic envelope for world + simulation state, validating both domains before commit and before choosing primary/backup. Invalid simulation data invalidates the whole save candidate, preventing mismatched world and kernel generations.
- Legacy world-only Phase 0 saves remain readable through an explicit compatibility path that returns a fresh empty simulation snapshot and a legacy flag.
- Commit `3378d4324307f309649762a15182be8757e96d51` passed run 48571871751: import + scene launch; 92/92 domain/persistence assertions; 10/10 stress assertions. Handover gate 48571871766 PASS.
- First envelope test attempt run 48571641762 failed at script parse due to local variable scope/type; failure preserved and corrected in `3378d432`.
- Issue #1 updated with evidence. Next step: define offline catch-up cursor semantics and bounded deterministic tick processing; kernel snapshot is now restorable and persisted together with the world, but no offline catch-up is implemented.


### Deterministic bounded offline catch-up cursor — 2026-12-10
- Added `OfflineCatchUp`: explicit timestamp inputs, tick duration, max elapsed cap, sub-tick carry, target tick count, processed cursor and caller-controlled per-batch budget. Catch-up is resumable via validated JSON snapshot and checks kernel tick consistency before processing.
- Clock rollback yields zero ticks and does not advance trusted timestamp. Over-cap absence is bounded, marked as capped and consumes observed timestamp only after completion. Completion cannot be replayed.
- Added tests for partial batches, JSON resume, final bounded batch, exact target, no duplicate processing, cap, rollback, mismatched kernel and invalid snapshot atomicity. CI pending.
- Scope limit: generic logical ticks only; no economic side effects, real clock integration, offline event journal or combined-save persistence of the cursor yet.


### Offline cursor mismatch test and snapshot invariant correction — 2026-12-10
- First run 48572459108 failed one assertion because the test passed a completed cursor to a mismatched kernel; completed cursors correctly return zero without resuming. Corrected test now uses the saved partial cursor to exercise kernel tick mismatch rejection.
- Strengthened cursor restoration to recompute elapsed seconds, cap status, target ticks and carry, and validate rollback/trusted-timestamp invariants rather than trusting internally consistent-looking fields. Rerun pending.


### Bounded resumable offline catch-up cursor verified — 2026-12-10
- Added deterministic cursor with elapsed-time cap, sub-tick carry, caller-budgeted batches, snapshot restore/resume, kernel tick consistency, rollback protection and trusted timestamp update only on completion.
- Commit `841f8e2380b325626b12157ebcdf9f40a2bdd27a` passed run 48572733624: import + scene; 112/112 domain/persistence assertions; 10/10 stress assertions. Handover gate 48572733667 PASS.
- First attempt run 48572459108 failed one mismatch assertion because the test used a completed cursor; correction uses partial cursor. Failure preserved in QA register.
- Updated issue #1. This is generic tick progression only; it does not simulate economic/construction/population systems and is not yet persisted in the combined game-save envelope. No wall-clock integration or actual offline gameplay is claimed.


### Offline catch-up cursor persisted atomically with world + simulation — 2026-12-10
- Extended versioned game-save envelope with optional offline cursor. SaveStore validates world, simulation and cursor together before write or primary/backup selection; a bad cursor invalidates the entire generation.
- Regression tests save a partial cursor and restore/resume it against the matching simulation tick; verify target tick and trusted timestamp; corrupt a newer cursor and prove backup restores a matching world/simulation/cursor trio. Legacy world-only compatibility remains.
- CI pending. This still uses explicit timestamps supplied by the caller; no monotonic clock source or economy/event journal is integrated.


### Offline cursor persisted with atomic game save — verified 2026-12-10
- Extended SaveStore envelope to store optional offline cursor alongside world and simulation state. Validation is all-or-nothing; invalid cursor rejects the complete primary generation. Backup recovery returns a matching world/kernel/cursor trio.
- Commit `304884dd2acb58f46604ecba902c450caa613c47` passed run 48573207637: project import + main scene; 122/122 domain/persistence checks; 10/10 stress checks. Handover gate 48573207596 PASS.
- Tests prove partial cursor survives disk save/load, resumes against restored kernel, completes target ticks, and invalid new cursor triggers recovery of matching backup. Legacy world-only save remains compatible.
- Issue #1 updated. Remaining: actual monotonic time source, event journal, economic/construction/population offline rules, crash/power-loss durability, schema migration and Android device validation.


### Trusted time-source abstraction — 2026-12-10
- Added `TrustedClock` separating offline wall-clock observation from active-session monotonic time. Offline plan caps elapsed wall time and leaves trusted timestamp unchanged until caller confirms catch-up completion. Active time is sampled from injected monotonic milliseconds; whole seconds advance trusted timestamp and remainder carries forward.
- Monotonic anchors are not persisted; restored clock requires a fresh monotonic sample, preventing cross-process counter reuse. Wall-clock rollback yields zero offline elapsed; monotonic rollback during a session is rejected.
- Added tests for capped offline window, catch-up-before-activation, monotonic sample arithmetic, carry, rollback, JSON restore and invalid snapshot. CI pending. No actual Time singleton adapter or envelope persistence yet.


### Trusted clock test arithmetic correction — 2026-12-10
- First run 48573797338 failed two assertions because expected values ignored persisted 500ms carry: a 500ms active sample plus 500ms carry correctly advances one second, so trusted time becomes 1129. Corrected expected values; no implementation change. Rerun pending.


### Trusted clock arithmetic and rollback contract verified — 2026-12-10
- TrustedClock separates wall-clock offline planning from monotonic active elapsed time. Offline cap is calculated without mutating trusted time; activation requires catch-up completion. Active sampling advances trusted time only from monotonic deltas and carries sub-second milliseconds.
- Commit `0f5bf5cd7116a6f5f0bd6b9ee49f1a9b03d7f8b6` passed run 48574002649: 141/141 domain/persistence and 10/10 stress; import + scene pass. Handover gate 48574002653 PASS.
- Initial run 48573797338 had two test expected-value errors because 500ms persisted carry plus 500ms active delta yields one second. Corrected test expectations; no implementation change; failure preserved.
- Issue #1 updated. Remaining: wire platform clock adapter, persist TrustedClock in envelope, event journal/replay, actual offline domain simulation, Android/device and real crash durability evidence.


### Trusted clock runtime adapter and atomic save integration — 2026-12-10
- Added isolated runtime adapter methods around Godot Time singleton: wall-clock Unix seconds are sampled only for offline planning; active elapsed time uses monotonic ticks_msec. Deterministic injected clock API remains for tests.
- Save envelope now optionally persists/validates TrustedClock snapshot with world, kernel and offline cursor. Invalid clock rejects whole generation; backup recovery returns matching four-part state. Legacy saves receive empty clock snapshot.
- Tests cover runtime adapter invocation, persistence of trusted timestamp and millisecond carry, invalid clock rejection and backup restoration. CI pending.


### Trusted clock integration duplicate preload correction — 2026-12-10
- First CI run 48574818344 failed at test script parse due to duplicate `TrustedClockScript` constant declaration; import and scene passed, tests did not execute. Removed duplicate declaration; rerun pending.


### Trusted clock integration parse fixes — 2026-12-10
- First run 48575050720 failed smoke script parse. Source inspection found duplicate OfflineCatchUpScript preload in SaveStore; test inspection found invalid_cursor_envelope declared in an if block then used outside it. Removed duplicate and fixed scope. Rerun pending.


### Trusted clock save integration duplicate preload remains — 2026-12-10
- Run 48575314640 still failed because SaveStore contained OfflineCatchUpScript preload twice, separated by TrustedClockScript. Previous cleanup targeted adjacent duplicates only. Remove the second occurrence explicitly; no tests executed.


### Trusted clock save integration verified — 2026-12-10
- SaveStore now persists/validates TrustedClock snapshot alongside world, simulation and offline cursor. Clock uses Godot Time wall Unix time for offline planning and monotonic ticks_msec for active sampling through isolated adapter methods.
- Commit `f915f20148172c9f9d0d16d4d5fa8a31e628d4ea` passed run 48575532218: import + scene, 150/150 domain/persistence checks, 10/10 stress. Handover gate 48575532114 PASS.
- Tests verify clock timestamp/sub-second carry across save, invalid clock/cursor rejection, and matching backup recovery. Issue #1 updated.
- Failed integration attempts (duplicate preload and test scope) are preserved in QA history and corrected. Remaining: wire adapters into main lifecycle, event journal, actual offline domain processing, Android/device and real durability acceptance.


### Deterministic event journal and treasury replay — 2026-12-10
- Added append-only journal records with sequence, event ID, tick, event type and validated payload. Identical event retries are acknowledged; conflicting ID reuse and tick regression are rejected.
- Implemented bounded treasury-delta replay with whole-batch preflight against kernel tick and idempotency ledger, preventing partial mutation on an unready/future/conflicting batch.
- Added JSON snapshot restoration and tests for append order, duplicates, conflicts, bounded replay, replay idempotency, malformed sequence atomic rejection and future tick preflight. CI pending. Journal not yet embedded in game-save envelope.


### Deterministic event journal foundation verified — 2026-12-10
- Added append-only sequence journal with stable event IDs, tick ordering, duplicate/conflict handling, validated snapshot restore and bounded treasury-delta replay. Replay preflights full batch against kernel tick and idempotency ledger to prevent partial mutation.
- Commit `2c69a0d50576bd64848fd1a0844b30b999163e3e` passed run 48576068933: import + scene; 164/164 domain/persistence assertions; 10/10 stress. Handover gate 48576068827 PASS.
- Updated issue #1. Journal currently supports treasury delta only and is not persisted in game-save envelope. Cross-domain consumers and offline event simulation remain unimplemented.


### Event journal persisted with simulation checkpoint — 2026-12-10
- Extended atomic game-save envelope with optional event journal snapshot + replay cursor. Validation ensures cursor is within journal tail and all domains validate together.
- Tests save after first event, restore and replay remaining event, verify replay-from-zero does not duplicate treasury, and reject out-of-range cursor so recovery returns matching backup. CI pending.


### Event-journal envelope test expected-state correction — 2026-12-10
- First run 48576574173 failed two expected-value assertions because test fixture now starts at tick 3 and checkpoints after first event. Correct expected restored completion tick is 9; backup kernel before remaining event replay is treasury 25/tick 5. Corrected assertions; rerun pending.


### Event journal and replay cursor save integration verified — 2026-12-10
- Extended versioned atomic envelope to include event journal snapshot and replay cursor alongside world, kernel, offline cursor and trusted clock. Validation checks cursor bounds and journal integrity; invalid cursor rejects whole generation.
- Commit `aa1911e69103fc3eebe81bad1d73187fcd78309e` passed run 48576781477: import + scene; 176/176 domain/persistence checks; 10/10 stress. Gate 48576781503 PASS.
- Tests verify event replay continuation after reload, replay-from-zero idempotency and matching backup recovery. Initial run 48576574173 had two stale fixture expectations; preserved and corrected.
- Updated issue #1. Event journal still supports treasury delta only; broader domain events/offline systems not implemented.


### Event journal cursor/kernel consistency guard — 2026-12-10
- Found cross-domain integrity hole: range-valid event cursor could claim an event was committed when the simulation snapshot had not applied it. Added journal checkpoint consistency validation: every event before cursor must exist in the kernel command ledger with matching amount and tick not beyond kernel tick.
- SaveStore now validates journal+cursor against candidate simulation snapshot. Added regression for cursor-in-range but unapplied event. CI pending.


### Event cursor cross-domain checkpoint integrity verified — 2026-12-10
- Found and closed a subtle recovery issue: a cursor could be within journal tail but ahead of the events actually committed in simulation state. SaveStore now checks every event before cursor against the kernel's applied-command ledger and tick.
- Commit `3f64a7bd6b5dc3bda1309fb5f3abd17b76c40b27` passed run 48577484342: 177/177 domain/persistence, 10/10 stress; import/scene pass. Handover gate 48577484338 PASS.
- Issue #1 updated. Main-scene runtime orchestration remains next; event model is treasury-only.


### User-requested stop checkpoint — 2026-12-10 15:35 UTC
- Development paused at branch `phase0/godot-prototype`, HEAD `963e262e2c7b878ea3646f5b17d6ffa69bd807ba`. Latest code verification remains run 48577484342 on `3f64a7bd6b5dc3bda1309fb5f3abd17b76c40b27`: import/scene pass, 177/177 domain/persistence, 10/10 stress. Current HEAD documentation gate 48577806577 PASS.
- Next: runtime coordinator + deterministic lifecycle tests (restore, replay, offline catch-up, active clock, checkpoint save); then integrate into main scene only after tests pass. No background work continues after this session.
