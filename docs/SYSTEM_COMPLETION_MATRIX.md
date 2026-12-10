# System Completion Matrix

This matrix tracks each system independently. A working subsystem does not imply that its dependencies or the overall game are complete.

## Status definitions

Use the project status vocabulary in [AI Instructions](AI_INSTRUCTIONS.md). Each row includes dependencies, evidence, next action and a first-slice acceptance target where applicable. Initial status is PLANNED unless otherwise stated.

## First vertical-slice acceptance baseline

The slice proves one small settlement can be created, expanded, economically active, governed within limits, saved, advanced offline and safely resumed. These criteria are planning targets, not test results.

| ID | Acceptance criterion | Required evidence |
|---|---|---|
| VS-01 | Create, save, close and reload the same world without lost or duplicated authoritative entities. | Automated round-trip test; stable IDs and state comparison. |
| VS-02 | Expand/unload/reload the world without regenerating or changing existing terrain, parcels or buildings. | Deterministic chunk-edge and persistence integration tests. |
| VS-03 | A valid building project completes only when land, access, funding, labour and required materials are available. | Construction integration test and resource ledger. |
| VS-04 | Invalid construction reports the exact blocker and consumes no unreserved money/materials. | Negative-path tests for each blocker and inventory conservation. |
| VS-05 | At least one household/business aggregate responds to housing, jobs, access or service constraints. | Simulation test with controlled inputs and expected direction/range. |
| VS-06 | One autonomous leader takes or proposes a useful action within delegated budget/policy; an out-of-authority action is rejected or escalated. | Authority-boundary tests and decision audit record. |
| VS-07 | One administrative district can be edited without deleting/duplicating parcels/buildings; zoning remains independent. | Boundary-edit invariants, district/zoning separation tests. |
| VS-08 | Offline catch-up advances core economy within a configured bound and preserves causal/resource invariants. | Offline elapsed-time tests, caps and interrupted-catch-up recovery. |
| VS-09 | Save interruption or catch-up interruption recovers to a known-good state. | Fault-injection tests across save commit points. |
| VS-10 | Representative workload runs on target Android device with measured frame time, memory and thermal behaviour. | Physical-device report with build ID, device/OS, workload and measurements. |

## System matrix

| System / subsystem | Current status | Dependencies | Evidence / verification | First-slice acceptance target | Next concrete action |
|---|---|---|---|---|---|
| Product specification and scope | PARTIAL | User decisions, design documents | Master plan and research dossier exist; open decisions remain | VS-01 to VS-10 define slice target; no runtime proof | Resolve Phase 0 decisions |
| Engine / Android application foundation | PLANNED | Engine evaluation, Android prototype | Research recommends Godot first prototype; no engine locked or build run | VS-10 plus install/launch/pause/resume | Prototype Godot and compare renderers on target phone |
| World coordinates / terrain generation | PLANNED | Engine, world representation | Hybrid spatial recommendation in research; no implementation | VS-02 | Choose coordinate units, terrain layers and chunk dimensions through prototype |
| Persistent world streaming / expansion | PLANNED | World model, persistence | Chunk lifecycle principles researched; no implementation | VS-02 | Specify chunk persistence, edge continuity and unload invariants |
| Parcels / land ownership | PLANNED | Spatial model | Irregular persistent parcel recommendation; no implementation | VS-03, VS-04 | Define parcel geometry, ownership, access and stable IDs |
| Settlements / regional geography | PLANNED | World, parcels, growth model | Independent neighbouring settlements confirmed | One main settlement and nearby hamlet can retain separate IDs | Define settlement identity and built-up footprint |
| Physical settlement merging | PLANNED | Urban footprint model, settlements | Merger rule researched; no implementation | Out of first slice; later merger must preserve identity | Define built-up adjacency/gap and persistence rule |
| Roads / access graph | PLANNED | Spatial model, parcels | Explicit graph recommended; no implementation | VS-03, VS-04 | Define road node/edge/access contracts |
| District boundaries / District Mode | PLANNED | Parcels, spatial model, UI | Geographic district editor confirmed; geometry options open | VS-07 | Decide polygon/multipart policy and parcel-boundary rule |
| Administrative district governance | PLANNED | Districts, leaders, finance | Separate administrative layer confirmed | VS-07 with one district and preserved entity references | Define local authority, budgets and reporting |
| Land-use zoning | PLANNED | Parcels, policy hierarchy | Must remain separate from districts | VS-07 | Define parcel-level permitted-use and intensity rules |
| Building catalogue / instances | PLANNED | Asset pipeline, parcels, lifecycle | Initial catalogue plus era/variant research | Limited residential, commercial, agricultural and civic set | Define data schema and first-slice subset |
| Construction / contractors | PLANNED | Land, economy, materials, labour, roads | Causal project lifecycle researched | VS-03, VS-04 | Define project states, reservations and blockers |
| Economy / treasury / taxation | PLANNED | Businesses, population, services | Causal ledger principles researched | VS-03 to VS-06 | Define currency, treasury ledger and insolvency recovery |
| Supply chains / trade / materials | PLANNED | Economy, transport, industry | Resource conservation and external imports researched | At least one or two material chains for VS-03 | Define goods, recipes, inventory and delivery |
| Population / households / migration | PLANNED | Housing, jobs, services, economy | Aggregate household model recommended | VS-05 | Define cohort aggregates and migration drivers |
| Utilities: electricity / water / sewage / waste | PLANNED | Networks, buildings, economy | Capacity-based modelling identified | One basic service/utility capacity constraint | Define first-slice utility and outage rules |
| Transport / traffic / travellers | PLANNED | Roads, gateways, population, economy | External gateway flow model researched | One road gateway and valid internal routes | Define local/regional traffic LOD |
| Public transport / rail | PLANNED | Transport graph, demand | Long-term scope only | Excluded from first slice | Stage rail/tram after road network is proven |
| Autonomous government / department leaders | PLANNED | Economy, districts, construction, policies | High autonomy confirmed; bounded utility-scoring recommended | VS-06 | Define delegated decision contracts and audit format |
| Environment / weather / pollution | PLANNED | World, industry, population | Spatial fields recommended | Basic terrain suitability only; full system excluded | Choose initial variables after core simulation |
| Emergencies / disaster response | PLANNED | Services, transport, governance | Recovery principles documented | Excluded from first slice | Define peaceful mode and incident scope |
| Historical eras / architecture | PLANNED | Building catalogue, unlock rules | Era framework and heritage lifecycle researched | First slice may use one starting era; no era transition required | Decide progression triggers and initial era |
| Offline progression / catch-up | PLANNED | Simulation clock, persistence, all economic systems | Bounded catch-up sequence researched | VS-08, VS-09 | Set time scale/cap after simulation prototype |
| Save/load / migration / recovery | PLANNED | Entity IDs, all authoritative systems | Versioned/atomic persistence principles researched | VS-01, VS-09 | Define schema, commit point, backup and migration |
| UI / reporting / encyclopedia | PLANNED | All systems, UX architecture | Phone-first interaction requirements known | Show blockers, leader decisions and return summary | Map first-slice screens and touch navigation |
| Asset provenance / licensing | PLANNED | Asset pipeline, legal review | Attribution/licence policy exists | Every incorporated asset has source/licence/author record | Establish asset register/template |
| Automated QA / long-duration simulation | PLANNED | Engine, test harness, simulation contracts | Acceptance baseline added; no harness exists | VS-01 to VS-09 automated; VS-10 device report | Define test harness after engine selection |
| Android performance / thermal acceptance | PLANNED | Build, renderer, target device | Galaxy A15 class known; no measurements | VS-10 | Profile target device and set numeric budgets from evidence |

## Research checkpoint

- Research dossier: [RESEARCH_FOUNDATION.md](RESEARCH_FOUNDATION.md).
- Branch: development.
- Research commit: 21c77c07dcb16d3d974849123e3142a6f2e60d70.
- No gameplay system has been implemented or tested. All affected systems remain PLANNED; Product specification remains PARTIAL because Phase 0 decisions remain open.

## Update rules

- Update only rows affected by actual work.
- Link the commit, test and issue evidence; do not write "done" without proof.
- Separate implemented from automated-tested and device-tested.
- A subsystem can be PARTIAL while individual subfeatures pass.
- Record dependencies and blockers explicitly.
- Never promote all rows based on a successful build or a single vertical-slice test.


## Specification hardening checkpoint
Cross-system rules are documented in CROSS_SYSTEM_LOGIC_AND_RULES.md but remain PLANNED (documentation is not implementation): simulation invariants; governance mandates/audit; settlement identity/merger; ledgers/labour/inventory/trade; land/property/displacement; persistent geography/chunks; building lifecycle/heritage; offline transaction/catch-up; balance/era pacing; phone UI.

New dependency gates: before gameplay, stable IDs/tick order/idempotency/save/ledger; before construction, parcel ownership/access/labour/material/import/project reservation; before leadership, mandate/finite slots/commitments/objective keys; before offline progress, parity/bounded catch-up/resumable cursor/fault injection; before district editor, parcel snap/explicit subdivision/stable references.

Issue #1 tracks remaining prototype/device validation. No system status is promoted by this documentation work.


## Canonical requirements alignment — 2026-12-10

See [MASTER_REQUIREMENTS_BACKLOG.md](MASTER_REQUIREMENTS_BACKLOG.md) for all IDs and acceptance criteria, [PRODUCT_DECISIONS_BASELINE.md](PRODUCT_DECISIONS_BASELINE.md) for settled defaults, and [REPOSITORY_AUDIT.md](REPOSITORY_AUDIT.md) for repository-level findings.

| Gate | Requirements | Status | Evidence / next action |
|---|---|---|---|
| G0 Product contract | Product decision baseline and requirements register | PARTIAL | Written baseline exists; manual consistency review only, no implementation. |
| G1 Technical proof | FND-001–FND-015; GitHub issue #1 | BLOCKED | Prototype and measured Android evidence absent. Complete issue #1. |
| G2 Domain kernel | FND-003,FND-009–FND-013,XSYS-001–012 | PLANNED | Headless deterministic tests for IDs, ticks, ledgers, replay, save and recovery. |
| G3 Spatial playable | FND-004–FND-008,WRL-001–003,LAN-001–002,RDS-001 | PLANNED | Android spatial prototype with persistence/chunk-edge tests. |
| G4 Economic playable | ECO-001–005,POP-001–003,BLD-001–003,CNS-001–002,UTL-001 | PLANNED | Construction/material/household/utility integration tests. |
| G5 Governed playable | GOV-001,DST-001,UI-001–002 | PLANNED | Authority tests, district invariants, audit and player intervention. |
| G6 Offline proof | FND-012,OFF-001,QA-001 | PLANNED | Bounded catch-up, interruption, clock anomaly and device soak tests. |
| G7 Core town expansion | Phase 2 backlog | PLANNED | Complete each subsystem acceptance independently. |
| G8 Regional/history | Phase 3 backlog | PLANNED | Multiple settlements, merger, heritage and transport regression tests. |
| G9 Optional depth | Phase 4 backlog | DEFERRED | Require product benefit/performance review before scheduling. |

Documentation-quality validation is now part of CI: local Markdown targets and requirement references are checked. This validates repository consistency only. No gameplay requirement is IMPLEMENTED, AUTOMATED TESTED, DEVICE TESTED or RELEASED. The only current blocker is Phase 0 technical proof, issue #1.
