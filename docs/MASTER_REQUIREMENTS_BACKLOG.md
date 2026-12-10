# Master Requirements Backlog

**Status:** PLANNED — specification only. This is the canonical, extensible implementation register. The master design describes the experience; CROSS_SYSTEM_LOGIC_AND_RULES.md defines domain invariants; this document defines priority, dependencies and acceptance. Requirements are not implemented merely because they are documented.

## Priority and delivery rules
- **P0 Foundation:** must be proven before dependent gameplay.
- **P1 First playable:** required to prove a coherent idle town loop.
- **P2 Core expansion:** full town, regional and historical depth.
- **P3 Optional/late:** only after core stability and device budgets are proven.
- Every requirement starts PLANNED. Status changes require evidence.
- Every new task must cite requirement IDs, dependencies, acceptance tests and failure recovery.
- Do not create issues for every future feature. Create/reuse issues for active blockers, defects or ready-to-work tasks.
- Fixed product direction is settled in PRODUCT_DECISIONS_BASELINE.md. Technical numbers remain evidence-led.

## Product contract
One persistent, bounded-feeling but expandable regional world. One main settlement begins small and grows organically. Nearby settlements have their own identities and develop independently. The town advances while the app is closed. The player is the ultimate authority; autonomous leaders handle routine work within mandates, budgets and policy. Districts are geographic administrative areas, separate from land-use zoning. Settlements physically merge only when built-up land genuinely connects; a road alone never merges them. Historic buildings and identities persist. The economy is causal and interconnected. Android-first, low-memory and idle without clicker grind.

## Phase 0 — technical proof (P0)

| ID | Requirement | Depends on | Acceptance |
|---|---|---|---|
| FND-001 | Select engine/renderer using a reproducible Android prototype; Godot is first candidate, not a lock. | — | Compare Android export, renderer, memory, streaming, UI, tests and phone-first workflow; selected option launches on target hardware. |
| FND-002 | Establish repeatable Android build/export/install pipeline. | FND-001 | Clean checkout builds; app installs, launches, pauses and resumes with diagnostics. |
| FND-003 | Separate authoritative simulation from rendering, UI and animation. | FND-001 | Headless domain tests run without renderer; frame rate/visual LOD cannot change outcomes. |
| FND-004 | Define stable world coordinates and spatial precision. | FND-001 | Coordinates and entity locations survive chunk and save cycles without drift. |
| FND-005 | Prototype deterministic terrain chunks and persistent edits. | FND-004 | Chunk unload/reload and border generation preserve terrain, roads, parcels and edits. |
| FND-006 | Choose parcel geometry and stable parcel IDs. | FND-004,FND-005 | Split/merge provenance preserves ownership, access, easements and building references. |
| FND-007 | Define explicit road/utility graphs and stable cross-chunk links. | FND-004 | Connectivity is independent of rendered meshes and survives reload. |
| FND-008 | Define parcel-based district geometry and zoning separation. | FND-006 | Whole-parcel assignment by default; subdivision is explicit; no loss/duplication. |
| FND-009 | Define deterministic simulation clock, tick order and random streams. | FND-003 | Same seed/commands produce equivalent authoritative state regardless of frame rate. |
| FND-010 | Implement versioned atomic save/load, backups and migration. | FND-003,FND-009 | Round-trip, interruption, corruption and migration recover known-good state. |
| FND-011 | Add idempotent command/event IDs and event journal. | FND-009,FND-010 | Replays cannot duplicate money, goods, population, buildings or projects. |
| FND-012 | Define bounded resumable offline catch-up. | FND-009,FND-010,FND-011 | Online/offline rules share phase order; interruption resumes safely; clock anomalies cannot award resources. |
| FND-013 | Create headless deterministic simulation/test harness. | FND-003,FND-009 | Seeded scenarios and replayable fixtures cover domain invariants. |
| FND-014 | Measure Android performance/storage/thermal budgets. | FND-001,FND-002 | Report frame time, CPU/GPU, memory, thermals, storage and battery under named workload; no guessed numeric budget. |
| FND-015 | Define diagnostics and user save recovery/export. | FND-002,FND-010 | Recoverable saves and useful logs without unnecessary personal data. |

**Phase 0 exit:** FND-001, 003–013 must be sufficiently proven before broad gameplay; FND-014 before fixing visual/simulation budgets. GitHub issue #1 is the active blocker.

## Phase 1 — first playable town (P1)

| ID | Requirement | Depends on | Acceptance |
|---|---|---|---|
| WRL-001 | One persistent main settlement and bounded expandable countryside. | FND-004,FND-005,FND-010 | Seeded start; expansion never regenerates existing content. |
| WRL-002 | Terrain layers: elevation, slope, water, soil, flood susceptibility, vegetation. | WRL-001 | Geography affects suitability/access/cost where relevant. |
| WRL-003 | One external highway/road gateway. | FND-007,WRL-001 | Travellers/freight enter and leave only through explicit gateways. |
| LAN-001 | Persistent parcels with ownership, use, access and constraints. | FND-006,WRL-001 | Every building/project references valid land; ownership survives save/load. |
| LAN-002 | Independent administrative districts and zoning. | LAN-001,FND-008 | Mixed-use district is valid; zoning edits do not change district identity. |
| ECO-001 | Public treasury with revenue, expenditure, commitments, reserves and liabilities. | FND-011 | Every transaction ledgered; forecasts include recurring costs and committed spend. |
| ECO-002 | Separate household, business and project ledgers. | ECO-001 | Transfers are explicit; no cross-ledger creation or double-spend. |
| ECO-003 | Priced external imports for bootstrap and shortages. | ECO-001,WRL-003 | Imports cost money/capacity; only genuine surplus exports. |
| ECO-004 | One complete material supply chain. | ECO-001,LAN-001 | Inputs, outputs, storage, labour, transport and consumption reconcile. |
| ECO-005 | Solvency forecasting and recoverable insolvency. | ECO-001 | Discretionary spend pauses before essential collapse; debt bounded; recovery is not free. |
| POP-001 | Aggregate households/cohorts and workforce, not one agent per resident. | ECO-001 | Totals reconcile with occupied housing, jobs and capacity. |
| POP-002 | Migration responds to affordability, jobs, services, safety and quality of life. | POP-001 | Empty homes alone do not guarantee growth; decline can recover. |
| POP-003 | Exclusive worker allocation and skill/availability constraints. | POP-001,ECO-004 | No worker double-booking; employment/wages reconcile. |
| BLD-001 | Data-driven building types separate from persistent instances. | FND-010,LAN-001 | Stable IDs, type/variant, owner, age, condition, use and history persist. |
| BLD-002 | First content set: homes, shops, farm, workshop, civic hall/town hall, basic service. | BLD-001 | Each type defines footprint, capacity, cost, staffing, inputs/outputs, utility and upkeep. |
| BLD-003 | Building lifecycle and maintenance basics. | BLD-001,ECO-001 | Construction, operation, vacancy, maintenance and unsafe states have explicit causes. |
| CNS-001 | Staged construction transaction. | LAN-001,ECO-001,ECO-004,POP-003 | Land, access, funding, labour, materials and capacity reserved before work. |
| CNS-002 | Project blockers, forecasts, dependencies and safe cancellation. | CNS-001 | Exact blocker and owner shown; cancellation refunds only unused/recoverable inputs. |
| RDS-001 | Basic road graph, access, junctions and maintenance. | FND-007,WRL-001 | Buildings require valid access; graph edits preserve references/connectivity. |
| UTL-001 | One capacity-limited utility network. | FND-007,BLD-002,ECO-001 | Demand, connection, capacity, upkeep, outage and recovery affect operation. |
| GOV-001 | One town executive with finite mandate, budget and project slots. | ECO-001,CNS-001 | Routine actions within authority; strategic/irreversible/high-cost actions escalate. |
| DST-001 | One real geographic district and administrator. | FND-008,LAN-001,GOV-001 | Player can draw/edit/name/inspect; entities and parcel history remain intact. |
| UI-001 | Map-first phone UI: pan, zoom, select, inspect, place and district edit. | FND-002,WRL-001 | Readable on phone with practical touch targets and clear overlays. |
| UI-002 | Dashboards for treasury, population, jobs, projects, utilities and leaders. | ECO-001,POP-001,GOV-001,UTL-001 | Every metric traces to authoritative data and has clear units/time period. |
| OFF-001 | Offline progress for supported economy, construction, households and leadership. | FND-012,ECO-004,CNS-001,POP-001,GOV-001 | Bounded catch-up, no duplicate outputs, concise return report. |
| QA-001 | First-slice invariant, integration, save, offline and fault-injection suites. | All Phase 1 | VS-01–VS-10 pass; device acceptance reported separately from CI. |

**First playable definition:** a small town grows through real construction, trade and household demand; one administrator and one executive perform bounded routine management; the player can inspect and redirect them; save/load and offline progress are safe. It is not a disposable mock. Its IDs, districts, ledgers, governance, parcels and save rules must be extensible.

## Phase 2 — full town systems (P2)

| ID | Requirement | Depends on | Acceptance |
|---|---|---|---|
| ECO-010 | Expand production chains, warehouses, wholesale/retail, prices, taxes and business accounts. | ECO-004 | Goods and money reconcile; no runaway money/price loops. |
| POP-010 | Add age bands, household composition, education, income and skills. | POP-001 | Cohorts reconcile and evolve under explicit rules. |
| POP-011 | Add ownership/renting, affordability, vacancy, abandonment and housing recovery. | POP-002,LAN-001 | Costs reflect incomes/supply; displacement has safe relocation paths. |
| POP-012 | Add education, healthcare, safety, leisure and service catchments. | POP-001,UTL-001,RDS-001 | Capacity/access affects wellbeing and migration; shared services possible. |
| CNS-010 | Add contractors, procurement, concurrent projects and worksite logistics. | CNS-001,ECO-010 | Finite contractor capacity and transparent resource contention. |
| BLD-010 | Expand full building catalogue and data-driven era/regional/wealth variants. | BLD-001 | Schema, footprint, dependencies, licence and fallback validate per type. |
| UTL-010 | Add electricity, water, sewage, waste and telecoms as distinct networks. | UTL-001 | Capacity, demand, outage, maintenance and cost are distinct. |
| RDS-010 | Add road hierarchy, traffic, parking, freight, crossings, signals, bridges/tunnels. | RDS-001,POP-003 | Capacity-aware routes; congestion/deadlocks detectable. |
| GOV-010 | Add departments and scale leadership roles with town workload. | GOV-001,DST-001 | Small towns combine roles; growth separates them without bureaucracy spam. |
| GOV-011 | Add leader competence, experience, working style, succession and performance. | GOV-010 | Personality affects style, not arbitrary sabotage; player controls appointments. |
| DST-010 | Add district create/split/merge, policies, budgets, multipart UX and overlays. | DST-001,FND-008 | Parcel/property/building/easement/history invariants pass. |
| ENV-001 | Add air/noise/water/soil pollution, green space, weather and flood effects. | WRL-002,BLD-010,UTL-010 | Spatial, bounded, visible effects on residents and businesses. |
| SRV-001 | Add police, fire, ambulance and emergency dispatch/coverage. | RDS-010,POP-012,GOV-010 | Staffing/capacity/travel time affect response; failures recover. |
| OFF-010 | Extend offline simulation to all supported systems. | FND-012,Phase 2 | Long-absence, interruption and clock-change tests preserve invariants. |

## Phase 3 — regional and historical systems (P2)

| ID | Requirement | Depends on | Acceptance |
|---|---|---|---|
| REG-001 | Multiple independently governed neighbouring settlements. | WRL-001,LAN-001,GOV-010 | Stable identity, centre, economy, footprint, jurisdiction and history. |
| REG-002 | Regional commuting, trade, service agreements and shared infrastructure. | REG-001,RDS-010,ECO-010 | Cross-boundary flows have explicit capacity and cost. |
| REG-003 | Organic physical settlement merger. | REG-001,WRL-002 | Sustained continuous developed footprint required; road-only connection rejected. |
| REG-004 | Preserve identities, centres, landmarks and records after merger. | REG-003 | Unified urban region does not erase historical identities or force government merger. |
| REG-005 | Rural villages, resource zones and optional settlement founding. | REG-001,WRL-002 | Growth obeys land, access, resources and service constraints. |
| HIS-001 | Layered historical eras, materials, architecture and technology. | BLD-010,ECO-010 | Unlocks options; no mass conversion of existing buildings. |
| HIS-002 | Heritage register, conservation, restoration and adaptive reuse. | HIS-001,BLD-003 | Protected assets require explicit process and preserve provenance. |
| HIS-003 | Optional research/milestone unlocks where they improve decisions. | HIS-001 | No mandatory grind tree; time, capability and policy can contribute. |
| TRN-001 | Buses, stops, depots, routes, schedules and passenger demand. | RDS-010,POP-012 | Capacity and access affect service; operating costs are real. |
| TRN-002 | Rail/tram and regional passenger/freight interchanges. | REG-002,RDS-010 | Modular, demand-led and geographically optional. |
| TRN-003 | Ports/airports only when scale and device budgets justify. | REG-002,TRN-002 | Gateway traffic and logistics are integrated; not mandatory for small towns. |
| VIS-001 | Tourism, hotels, visitors, events and visitor spending. | REG-001,TRN-001,BLD-010 | Visitors use gateways and spend; distinct from resident migration. |

## Phase 4 — optional depth (P3)

| ID | Requirement | Depends on | Acceptance |
|---|---|---|---|
| POL-001 | Optional public opinion, consultation and elections. | GOV-011,POP-010 | Adds trade-offs; player remains ultimate game authority. |
| MED-001 | Local media, reputation and public communication. | POP-010,GOV-011 | Reports reflect actual events and have explainable effects. |
| LAB-001 | Unions, strikes and industrial relations. | POP-010,ECO-010 | Disputes emerge from wages/conditions and have negotiation/recovery. |
| FIN-001 | Insurance, grants, subsidies, contracts and town agreements. | ECO-010,REG-002 | Transfers are ledgered, bounded and have obligations/expiry. |
| URB-001 | Regeneration, brownfield, land speculation and advanced property market. | POP-011,LAN-001,HIS-002 | No hidden irreversible displacement; controls and recovery visible. |
| DIS-001 | Major disasters, industrial accidents and advanced evacuation. | ENV-001,SRV-001 | Configurable, bounded, recoverable; peaceful mode respected. |
| EDU-001 | Universities, research campuses and specialist institutions. | HIS-003,POP-012 | Measurable benefits, staffing and operating costs. |
| SPEC-001 | Specialist landmarks, military, exhibition and theme-park content. | BLD-010,REG-001 | Uses standard building, traffic, service and asset contracts. |

## Cross-cutting mandatory rules (P0/P1)

| ID | Rule | Acceptance |
|---|---|---|
| XSYS-001 | One owning domain and stable ID per authoritative entity. | No scene-node/array-position identity in persistent references. |
| XSYS-002 | All money/goods/population changes ledgered and idempotent. | Replay cannot duplicate resources or events. |
| XSYS-003 | Budgets include commitments and recurring liabilities. | Delegated spending cannot violate reserves or authority. |
| XSYS-004 | Reserve labour, utility, contractor and transport capacity before approval. | No double-booking or hidden overload. |
| XSYS-005 | Explain and audit significant autonomous decisions. | Need, options, constraints, cost, authority and result recorded. |
| XSYS-006 | Detect and recover deadlocks. | Stalled leaders/projects/services escalate with recovery choices. |
| XSYS-007 | District edits preserve parcels, ownership, buildings and history. | Occupied/easement boundary tests pass. |
| XSYS-008 | Offline uses the same authoritative rules as active play. | Equivalent elapsed scenarios remain within documented aggregation tolerance. |
| XSYS-009 | Save migration is staged and rollback-safe. | Failed migration preserves last known-good save. |
| XSYS-010 | Rendering LOD cannot alter simulation. | Same seed/commands yields same authoritative state at all zoom/quality levels. |
| XSYS-011 | Critical alerts identify cause, impact, owner and recovery. | No generic un-actionable critical warning. |
| XSYS-012 | Content data validates before use. | Invalid record fails validation and only tracked fallback is used. |
| XSYS-013 | Core game works offline after installation. | No server needed for simulation, save or catch-up; cloud sync optional. |
| XSYS-014 | Monetisation cannot undermine idle fairness. | No mandatory ads, energy timers or pay-to-remove core bottlenecks. |
| XSYS-015 | Accessibility and phone usability are built in. | Scalable text, contrast, colour-independent states, touch targets and reduced motion. |

## Explicit first-playable exclusions
Second settlement/merger; full department hierarchy; individual agent for every citizen; full property speculation; elections; rail/tram/ports/airports; full era progression; major disasters; tourism; multiplayer; mandatory online services; forced ads or energy timers. These remain possible later, not launch prerequisites.

## Delivery gates
- **G0 Product contract:** product defaults settled; requirements reviewed.
- **G1 Technical proof:** Phase 0 prototype and target-device evidence; issue #1 accepted.
- **G2 Domain kernel:** IDs, ticks, ledgers, parcels, project transactions, save/replay tests.
- **G3 Spatial playable:** terrain/chunks, settlement, parcels, roads, gateway, camera on Android.
- **G4 Economic playable:** construction, material chain/imports, households/workforce and one utility.
- **G5 Governed playable:** district/admin and executive with finite authority, audit and player intervention.
- **G6 Offline proof:** catch-up, return report, interruption/fault injection and long-run tests.
- **G7 Regional expansion:** multiple settlements, trade and physical merger.
- **G8 Release candidate:** performance, accessibility, content provenance, migration and device acceptance.

## Change control
New work receives an ID, priority, dependency and acceptance criterion. Changes to the product contract require explicit user approval. Technical decisions may remain provisional only with a measurable evidence plan and fallback. Features may be deferred with rationale, never silently removed. Documentation CI does not promote gameplay status.

**Current status:** every requirement PLANNED. First active task: Phase 0 / issue #1.
