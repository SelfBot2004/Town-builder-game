# Live AI Handover — Town Builder Game

Mandatory start gate: read AGENTS.md, this file, then docs/AI_INSTRUCTIONS.md in full. Refresh branch/HEAD, CI, issues and PRs every session.

## Current checkpoint
- Repository: https://github.com/SelfBot2004/Town-builder-game
- Branch: development (main untouched).
- Starting HEAD for this checkpoint: 7b02952c6725e8da230f05b9d3b9d86d56062dd6.
- Requirements baseline commit: 585ce4af51bcf7725d263505ae807a71c0806470 (https://github.com/SelfBot2004/Town-builder-game/commit/585ce4af51bcf7725d263505ae807a71c0806470).
- State: PLANNED — specification only. No gameplay code or tests exist.
- Canonical task register: docs/MASTER_REQUIREMENTS_BACKLOG.md.
- Product defaults: docs/PRODUCT_DECISIONS_BASELINE.md.
- Detailed invariants: docs/CROSS_SYSTEM_LOGIC_AND_RULES.md.
- GitHub blocker: issue #1 OPEN — https://github.com/SelfBot2004/Town-builder-game/issues/1.

## Verified prior CI
- Run 48555973345 (run 31), commit dabbaf7bde1c713bc0f455da5cbe82078de6803b: PASS; handover gate only.
- Run 48556058091 (run 32), commit 777e5b6725646b5f813a6b32af9a81b62d35c2c3: PASS; handover gate only.
- Run 48556156397 (run 33), commit 7b02952c6725e8da230f05b9d3b9d86d56062dd6: PASS; handover gate only.
- Historical failures remain recorded in docs/QA_TEST_REGISTER.md. They are not gameplay failures.

## What this checkpoint changes
- Adds a canonical backlog with stable IDs, P0–P3 priorities, dependencies, acceptance criteria, first-playable boundary and delivery gates.
- Adds a product decisions baseline resolving gameplay defaults while explicitly deferring prototype-dependent technical numbers.
- Updates README navigation to make these the first documents future agents consult.
- No gameplay scope has been implemented or tested.

## Product direction
One persistent expandable regional world; one starting settlement; neighbouring settlements later; physical merger only through continuous developed land; player ultimate authority; autonomous but bounded leaders; parcel-based districts separate from zoning; aggregate households/workforce; causal economy/construction/utilities/transport; layered history; safe offline progress; Android-first.

## Fixed first-playable scope
One settlement, nearby expansion area, one external road gateway, limited homes/shops/farm/workshop/civic/service buildings, one material chain plus priced imports, aggregate households/workforce, one capacity-limited utility, one editable district/administrator, one executive, basic dashboards, bounded offline catch-up and safe save/load. Exclude physical settlement merger, second settlement, full departments, individual citizen agents, full era progression, rail/tram/airports/ports, elections, major disasters, tourism and property speculation.

## Open only where evidence is needed
Engine/renderer; world coordinate/chunk/parcel dimensions; final district polygon UX; merger continuity threshold; time ratio/offline cap; save encoding/checkpoint interval; measured Android budgets; start date/era triggers; exact first-slice asset density. See PRODUCT_DECISIONS_BASELINE.md.

## Current blocker and next task
Issue #1 remains OPEN. Complete a minimal engine/render/export spike and headless spatial/persistence/tick/offline prototype plan; then obtain physical-device evidence. Do not begin broad gameplay implementation before issue #1 acceptance. Once the technical proof is complete, start backlog Phase 0/G2 in dependency order, not by implementing optional content.

## Verification
- Manual specification organisation/consistency only.
- Markdown/link lint: NOT RUN.
- Gameplay/unit/integration/soak/offline tests: NOT RUN.
- Android build/export/install: NOT RUN.
- Save/load and physical-device performance: NOT RUN.
- Requirements baseline commit 585ce4af51bcf7725d263505ae807a71c0806470: run 48557661438 (run 34), PASS — https://github.com/SelfBot2004/Town-builder-game/actions/runs/48557661438.
- Handover/QA evidence refresh 14a26ee941581bee0c82010a34a126ede963a2f1: run 48557764667 (run 35), PASS — https://github.com/SelfBot2004/Town-builder-game/actions/runs/48557764667.
- Issue #1 scope/acceptance refreshed in commit e97fb50f84137d00d22c382774fd425c457ef868: run 48557905509 (run 36), PASS — https://github.com/SelfBot2004/Town-builder-game/actions/runs/48557905509.
- Requirements/matrix/log alignment commit 3f8cd4177a2d66b3722011cd07e9043489cc589b: run 48558037730 (run 37), PASS — https://github.com/SelfBot2004/Town-builder-game/actions/runs/48558037730.
- Handover-gate passes validate checkpoint policy only, not design correctness, gameplay, Android build or device runtime.

## Session rules
During active work, check in every 10 minutes with concrete task/status, changed files, actual tests, blockers and next action. Commit coherent work with handover/log/QA/matrix records. Never claim background execution after session closure. If two actions yield no new information, change diagnostic approach.


## Requirements alignment checkpoint
- Development HEAD before this checkpoint: e97fb50f84137d00d22c382774fd425c457ef868.
- Updated DEVELOPMENT_LOG.md and SYSTEM_COMPLETION_MATRIX.md to reference the canonical requirement IDs and delivery gates.
- Issue #1 remains OPEN and now carries the concrete FND-001–FND-015 work and acceptance criteria.
- No gameplay implementation or test evidence exists.


## Latest verified checkpoint
- Requirements/matrix/log evidence commit: 3f8cd4177a2d66b3722011cd07e9043489cc589b.
- Run 48558037730 (run 37): PASS — https://github.com/SelfBot2004/Town-builder-game/actions/runs/48558037730.
- QA evidence refresh commit: 44b729667ca790ce3ac5fc2236ef00e0f163e763.
- Run 48558152058 (run 38): PASS — https://github.com/SelfBot2004/Town-builder-game/actions/runs/48558152058.
- These are handover-gate checks only. No gameplay, build, save/load, offline or device acceptance is implied.
