# Development Roadmap

**Current state: PLANNED.** This roadmap is a readable delivery sequence. The canonical requirements, dependencies and acceptance criteria live in [MASTER_REQUIREMENTS_BACKLOG.md](MASTER_REQUIREMENTS_BACKLOG.md); settled product defaults live in [PRODUCT_DECISIONS_BASELINE.md](PRODUCT_DECISIONS_BASELINE.md).

Every feature follows the statuses defined in [AI_INSTRUCTIONS.md](AI_INSTRUCTIONS.md): PLANNED → IN PROGRESS → IMPLEMENTED → AUTOMATED TESTED → DEVICE TESTED → RELEASED. A design document or passing documentation workflow does not promote a gameplay feature.

## Phase 0 — technical proof (P0)

**Backlog:** FND-001–FND-015. **Active blocker:** [GitHub issue #1](https://github.com/SelfBot2004/Town-builder-game/issues/1).

1. Compare engine/renderer options with a reproducible Android prototype.
2. Prove Android export, installation, launch, pause and resume.
3. Prove stable world coordinates, chunk borders, parcel identity and explicit network graphs.
4. Prove deterministic ticks, stable IDs, idempotent commands/events and headless replay.
5. Prove versioned save/load, backups, interruption recovery and resumable offline catch-up.
6. Measure performance, memory, thermals, storage and battery on the actual target device.
7. Record the decision, rejected alternatives, evidence and migration risks.

**Exit:** issue #1 acceptance criteria are met with reproducible evidence. Do not begin broad gameplay implementation before this gate.

## Phase 1 — first playable town (P1)

**Backlog:** WRL-001–003, LAN-001–002, ECO-001–005, POP-001–003, BLD-001–003, CNS-001–002, RDS-001, UTL-001, GOV-001, DST-001, UI-001–002, OFF-001 and QA-001.

Build one persistent settlement and nearby expansion area; one external road gateway; a small terrain/parcel/road model; homes, shops, a farm, a workshop, civic and basic service buildings; one material chain plus priced imports; aggregate households and workforce; one capacity-limited utility; one editable district and administrator; one executive with finite authority; basic dashboards; safe save/load and bounded offline progress.

**Exit:** the town can grow through real demand, finance, labour, materials, construction and infrastructure. Leaders perform bounded routine work; the player can inspect and intervene. The same save remains coherent after offline progress and recovery tests.

## Phase 2 — full town systems (P2)

**Backlog:** Phase 2 requirements in the master backlog.

Expand production and markets, housing/property, education/healthcare/services, contractor logistics, the full building catalogue, distinct utility networks, road hierarchy/traffic, departments, leader development, district editing/policies, environment and emergency response.

**Exit:** each subsystem meets its own acceptance criteria and passes integration/regression tests; performance remains within measured device budgets.

## Phase 3 — regional and historical systems (P2)

**Backlog:** Phase 3 requirements in the master backlog.

Add independently governed neighbouring settlements, regional commuting/trade/service agreements, organic physical merger with identity preservation, rural villages, historical/architectural eras, heritage, public transport, regional rail/tram/logistics and optional tourism.

**Exit:** cross-settlement systems preserve identity, ownership, capacity, ledgers and save integrity under long-run and offline tests.

## Phase 4 — optional depth (P3)

**Backlog:** Phase 4 requirements in the master backlog.

Consider elections/public opinion, local media, industrial relations, grants/insurance/contracts, advanced regeneration/property markets, major disasters, universities and specialist landmarks only when they improve the game without destabilising the core or exceeding device budgets.

**Exit:** each optional system has a clear player benefit, cost, scope, test plan and safe opt-out where appropriate.

## Delivery gates

The backlog defines G0–G8. No gate passes by documentation alone. G1 is the current blocker; G2–G6 establish the first playable town and offline proof; G7 covers regional/history; G8 is release-candidate acceptance.

## First playable exclusions

Second settlement and merger; full department hierarchy; individual agent for every citizen; full property speculation; elections; rail/tram/ports/airports; full era progression; major disasters; tourism; multiplayer; mandatory online services; forced ads or energy timers. These are later or excluded scope, not hidden dependencies of the first playable.
