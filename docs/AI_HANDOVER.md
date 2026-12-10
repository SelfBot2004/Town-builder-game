# Live AI Handover — Town Builder Game

Mandatory start gate: read AGENTS.md, this file, then docs/AI_INSTRUCTIONS.md in full. Refresh branch/HEAD, CI, issues and PRs every session.

## Current checkpoint
- Repository: https://github.com/SelfBot2004/Town-builder-game
- Branch: development (main untouched).
- Full specification checkpoint: dabbaf7bde1c713bc0f455da5cbe82078de6803b.
- Handover/QA evidence refresh: 777e5b6725646b5f813a6b32af9a81b62d35c2c3.
- Before work, resolve the exact current HEAD from the development branch ref; this handover records the checkpoint series and latest verified evidence.
- State: PLANNED — research/specification only. No gameplay code or tests exist.
- New detailed rules: docs/CROSS_SYSTEM_LOGIC_AND_RULES.md.
- GitHub blocker: issue #1, OPEN — https://github.com/SelfBot2004/Town-builder-game/issues/1.

## Verified CI history
- Latest pre-work run 48554756160 (run 29): FAIL. Exact job log says commit acc9e462e12be4b52875e2e906487f870c7a2dc9 changed only docs/QA_TEST_REGISTER.md and failed because docs/AI_HANDOVER.md was not updated. This is a checkpoint-process failure, not a gameplay test.
- Earlier successful handover-gate runs 26 and 28 are recorded in the previous handover/QA history. Historical failures remain preserved.
- Run 48555973345 (run 31), commit dabbaf7bde1c713bc0f455da5cbe82078de6803b: PASS. Exact run: https://github.com/SelfBot2004/Town-builder-game/actions/runs/48555973345. This verifies the documentation handover gate only, not gameplay or Android runtime.

## What this checkpoint changes
- Adds docs/CROSS_SYSTEM_LOGIC_AND_RULES.md: simulation tick/invariants, autonomous leader mandates and anti-runaway limits, settlement identity versus built-up footprint versus jurisdiction, merger transaction, parcel/property rules, ledgers/labour/trade, world/chunk persistence, building lifecycle/heritage, offline catch-up, balance and phone UI.
- Corrects first-slice sequencing in DEVELOPMENT_ROADMAP.md: early simplified-but-real district/admin and executive contracts; defer full government, multiple settlements/physical merger, rail, all eras and detailed citizens.
- Adds controls for double spending/replayed events, budget commitments, duplicate projects, worker double-booking, utility capacity races, displaced occupants, project cancellation accounting and bootstrap supply deadlocks.
- Updates README, master design, technical architecture, roadmap, decisions, risks, QA register, development log, completion matrix and issue register.
- Creates issue #1 for the remaining engine/world/persistence/offline prototype and physical-device evidence.

## Confirmed product direction
One persistent expandable world; idle progress while app closed; player is ultimate authority; highly autonomous but bounded leaders; geographical districts separate from zoning; neighbouring settlements merge only on genuine continuous built-up contact; preserve historic identities; interconnected economy/population/construction/utilities/transport; Android-first and mindful of 4 GB RAM.

## Open technical decisions
Engine/renderer and visual style; world coordinates/chunk size/parcel geometry; district geometry and multipart policy; built-up continuity threshold; simulation time scale and offline cap; save format/atomic strategy; measured Android performance budgets; era triggers and first-slice content. Proposed defaults are in DECISIONS_AND_OPEN_QUESTIONS.md, not final engine locks.

## Verified versus not verified
Verified: branch and starting HEAD inspected; mandatory documents read; run 29 exact failure log inspected; issue #1 created; coordinated design/specification changes committed together.
Not verified: automated documentation lint/link validation, gameplay/unit/integration tests, engine prototype, Android export/install, device performance, save/load or offline simulation. Do not claim any of these passed.

## Exact next actions
1. Proceed with issue #1: minimal engine/world/persistence/offline prototype plan and measurable device test.
2. Do not start broad gameplay implementation until Phase 0 decisions are supported by prototype evidence.
3. Keep issue #1 open until its acceptance criteria are verified.

## Session rules
During active work, check in every 10 minutes with actual progress, changed files, tests and blockers. Commit coherent work with handover/log/QA/matrix updates. No claim of background execution after session ends. If two consecutive actions yield no new information, change approach.
