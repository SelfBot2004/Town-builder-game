# Product Decisions Baseline

**Status:** Product-level defaults settled for planning. Technical values that require measurement remain open. This document supersedes speculative alternatives in older notes where they conflict.

## Settled defaults

1. **World:** one persistent regional world, one principal starting settlement, countryside and neighbouring settlements. Expand the playable region when there is a reason; do not make an endless empty map. The world should feel spatially continuous, with streamed chunks rather than separate city instances as the normal play model.
2. **Idle:** the world progresses while the app is closed. Offline progress is meaningful but bounded and resumable. No clicker loop, energy meter, mandatory ads or arbitrary waiting wall. Waiting comes from meaningful labour, materials, funding, access, demand, contractor and utility constraints.
3. **Player authority:** the player sets strategy and remains ultimate authority. Routine operations are delegated; the player is not expected to place every building or assign every worker.
4. **Leadership:** leaders act independently inside finite mandates, budgets, policy and project capacity. Routine reversible work may proceed. High-cost, irreversible, strategic, boundary-changing or policy-changing actions require player approval. Leaders cannot override player policy. Small towns combine departments; roles split only when workload justifies it.
5. **Appointments:** player appoints, reassigns and dismisses leaders. Competence/experience affect performance; personality affects working style and priorities, never arbitrary sabotage. Succession/recruitment pool can be added later.
6. **Districts:** core geographic feature with editable boundaries, names, types, administrator, local budget, policy and statistics. Districts are administrative areas, not zoning labels.
7. **Parcel rule:** one primary administrative district per parcel. Whole-parcel assignment is default; subdivision is explicit and preserves provenance, ownership, easements and building references. Disconnected multipart districts are allowed only if the editor can display and manage them clearly; otherwise use separate districts under shared policy.
8. **Zoning:** separate land-use permissions/intensity on parcels or areas. A residential district can contain shops, schools, parks, workshops and civic buildings.
9. **Settlements:** identity, built-up footprint, jurisdiction and service catchments are separate persistent concepts. Neighbouring settlements grow independently. Physical merger requires sustained, measurable continuity of developed land. A road, bridge or service route alone never qualifies. Preserve original names, centres, landmarks and history after merger; government does not automatically merge.
10. **Population:** aggregate households, demographic cohorts and workforce by default. Individual citizens are not simulated continuously at scale. Detail can be added locally only when it materially improves visible gameplay.
11. **Economy:** separate public, household, business and project ledgers; explicit inventory ownership/reservations; priced external imports to prevent bootstrap deadlocks. No unlimited credit or free exports.
12. **Construction:** reserve land, funding, materials, labour, contractor capacity, access and utility/transport capacity before a project begins. Cancellation accounts separately for committed, delivered, consumed and recoverable inputs.
13. **Housing:** households respond to affordability, jobs, services, safety, transport and environment. Empty housing alone does not cause guaranteed growth.
14. **Utilities:** separate capacity-limited networks with demand, upkeep, outage and recovery. No infinite invisible infrastructure.
15. **Transport:** a road gateway is required in the first playable. Public transport/rail is modular later. Travellers/freight enter and exit through external gateways, not arbitrary internal spawning.
16. **History:** overlapping eras and capability/style layers. Existing buildings persist until explicit renovation, repurposing, abandonment, restoration or demolition. No forced mass conversion.
17. **Unlocks:** no mandatory grind tree. Time, capability, economic milestones and player policy can contribute to unlocks. Player may delay or specialise.
18. **Disasters:** configurable, including peaceful mode. Major disasters are later scope.
19. **Visual direction:** prototype a readable stylised isometric/2.5D presentation first. Full 3D is not assumed; engine/renderer choice remains evidence-led.
20. **Monetisation:** core simulation remains playable offline after installation. No mandatory ads, energy timers or paid removal of core bottlenecks. Monetisation model is not a Phase 0 dependency.
21. **Multiplayer:** out of scope unless explicitly requested later.

## Pacing and recovery defaults

- First home/business should be achievable early; no long idle wait before the player sees a working town.
- A player returning after a short absence should see progress or a clear reason work paused.
- Shortages pause affected projects, not the entire simulation.
- Leaders may continue already-authorised work offline, but cannot bypass approval thresholds.
- New buildings require demand, valid land, access, finance, labour, materials and infrastructure; a timer alone never spawns development.
- Insolvency, business closure, leader vacancy, utility outage and blocked projects all have recovery paths.
- Alerts are grouped into a concise return report; low-priority events do not spam.
- Optional systems never become prerequisites for the basic town to function.

## Deliberately deferred technical decisions

These require prototypes/measurements, not more brainstorming:
- Engine and renderer (Godot is first candidate, not selected).
- Coordinate units, chunk dimensions, parcel tessellation and world expansion limits.
- District polygon algorithm and final multipart editing UX.
- Exact built-up continuity width/duration threshold for settlement merger.
- Simulation time ratio, maximum offline duration and aggregation tolerances.
- Save encoding, checkpoint interval and backup retention.
- Numeric frame-time, CPU/GPU, RAM, thermal, storage and battery budgets.
- Starting calendar date/era and exact era transition thresholds.
- Exact first-slice building counts and asset density.

Resolve each at its delivery gate using reproducible evidence. Do not guess numeric values or block product planning on them.
