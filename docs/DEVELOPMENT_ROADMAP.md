# Development Roadmap

**Current state: PLANNED.** Design/specification only; no implementation or tests have been claimed.

Every feature follows:
**PLANNED → IN DEVELOPMENT → IMPLEMENTED → AUTOMATED TESTED → DEVICE TESTED → RELEASED**

“Implemented” means code exists, not that it is reliable or complete.

## Phase 0 — Specification and technical decisions
Finalise system responsibilities/data ownership; world representation and engine; simulation time, offline catch-up and persistence; district geometry, settlement merging and governance authority; performance budgets through a minimal device prototype; feature register, dependencies, risks and acceptance criteria.

**Exit:** no unresolved architecture question that invalidates the first vertical slice; requirements trace to tests.

## Phase 1 — Technical foundation
Android project/export pipeline; world/time controller and deterministic tick; versioned persistence, atomic save and backup; stable IDs, event/command layer and diagnostics; basic camera, selection and debug overlays.

**Exit:** target-device launch, create/save/load world, interrupted-save tests pass, stable simulation ticks.

## Phase 2 — Terrain, parcels and settlements
Persistent terrain chunks and natural features; parcels/land ownership; main settlement plus one neighbour; controlled expansion; settlement identity and basic urban footprint tracking.

**Exit:** expand/unload/reload without losing or changing existing content.

## Phase 3 — Roads, construction and buildings
Road graph/access; initial catalogue and placement; acquisition/zoning validation; projects with labour, materials, funding and blockers; basic lifecycle and variants.

**Exit:** valid projects complete; invalid projects explain blockers; no overlap or resource duplication.

## Phase 4 — Economy, materials and utilities
Treasury, taxes, operating costs and budgets; business production/consumption and trade; construction materials/delivery; electricity, water, sewage and waste; maintenance, shortages and outages.

**Exit:** functioning supply chain and utility network with visible constraints and recovery.

## Phase 5 — Population and services
Households, housing demand, jobs and migration; age/income/employment aggregates; education, healthcare and basic service coverage; response to affordability, jobs and quality of life.

**Exit:** growth and decline emerge from conditions; no automatic population inflation.

## Phase 6 — Districts and zoning
District Mode and boundary editing; names, types, budgets, statistics and overlays; separate administration/zoning; administrators and policy hierarchy; merge/split/expand/shrink operations.

**Exit:** boundary changes preserve buildings, history and parcel invariants.

## Phase 7 — Autonomous governance
Department leaders and district administrators; competence, priorities, budgets and authority; proposal/evaluation/execution/report cycle; conflict arbitration, duplicate prevention and decision log; player intervention.

**Exit:** town runs for a long simulation period without constant input, authority violations or deadlocks.

## Phase 8 — Transport and regional connections
Near/far traffic LOD; external highway gateways and traveller flows; freight/logistics; public transport; rail/tram as staged additions; congestion detection and route alternatives.

**Exit:** travellers use valid gateways; no systemic route concentration or deadlock.

## Phase 9 — History, building evolution and settlement merger
Historical eras; renovation, restoration, repurposing and heritage; organic growth and physical settlement merging; preserve names, landmarks and historic centres.

**Exit:** era transitions preserve valid historic structures; merger requires physical urban continuity.

## Phase 10 — Environment and emergencies
Pollution, weather, flood risk and green space; emergency incidents and response; disaster controls including peaceful sandbox; environmental effects on desirability/economy.

**Exit:** incidents are detectable, bounded, explainable and recoverable.

## Phase 11 — Idle/offline progression and balance
Full supported offline catch-up; long absence/clock-change handling; economic/population balancing; return report; save migration and recovery tests.

**Exit:** extended offline tests are coherent and bounded, with no corruption, runaway growth or permanent insolvency.

## Phase 12 — Optimisation, content and release
Expand catalogue/assets; searchable encyclopedia; device performance, thermal and memory optimisation; accessibility, UI, tutorial and settings; release packaging and diagnostics.

**Exit:** release candidate passes automated, integration, long-duration and physical-device tests.

## First playable vertical slice

Start with one small persistent settlement and limited region; terrain, parcels, roads and modest building set; construction using money, labour and materials; basic economy and household model; small utility network; one autonomous town leader and one district administrator; one editable district; basic offline progress and safe save/load.

The slice must prove the central promise: the player guides the town, leaves the app, returns later and finds a coherent town that continued to operate.

## 14. Corrected first-slice sequencing (supersedes conflicting phase descriptions above)
The vertical slice is cross-cutting, not a requirement to complete all later systems. Before playable work, define stable IDs/idempotent commands, world/chunk persistence, parcel assignment, deterministic tick order, ledger/inventory reservation, project transaction, basic access/one utility, one district/admin, one executive with finite mandate, bounded resumable offline catch-up and UI for blockers/decisions/return report.

Build order: (A) engine/render/export feasibility spike; (B) headless domain prototype for clock, IDs, ledgers, inventory, parcels, projects, ticks and save/load; (C) rendered settlement with terrain/chunks/roads; (D) construction, one material chain, import fallback and labour aggregate; (E) household/service response and one utility; (F) one district/admin and one executive with audit; (G) offline catch-up, return report and fault injection; (H) target-device profiling.

Included: one settlement, nearby expansion area, one external road gateway, limited residential/commercial/civic/agricultural content, one material chain plus imports, aggregate households/workforce, one utility, one district/admin, one executive, dashboards and bounded offline progress. Excluded: actual merger/multiple settlements, full departments, elections, compulsory purchase, individual citizen agents, full property speculation, rail/tram/airports/ports, all eras, major disasters and regional traffic simulation. Governance/district contracts are simplified but real. VS-01 to VS-10 remain exit criteria.
