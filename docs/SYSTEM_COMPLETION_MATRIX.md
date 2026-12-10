# System Completion Matrix

This matrix is the Town Builder equivalent of the rocket project's vehicle completion matrix. Track each system independently; do not let a working subsystem imply that its dependencies or the overall game are complete.

## Status definitions

Use the project status vocabulary in [AI Instructions](AI_INSTRUCTIONS.md). Each row must include evidence and a next step. Initial status is PLANNED unless otherwise stated.

| System / subsystem | Current status | Dependencies | Evidence / verification | Next concrete action |
|---|---|---|---|---|
| Product specification and scope | PARTIAL | User decisions, design documents | Master plan exists; open decisions remain | Complete Phase 0 decisions |
| Engine / Android application foundation | PLANNED | Engine evaluation, Android prototype | None | Compare engine candidates and test export feasibility |
| World coordinates / terrain generation | PLANNED | Engine, world representation | None | Decide spatial representation and chunk boundaries |
| Persistent world streaming / expansion | PLANNED | World model, persistence | None | Specify chunk lifecycle and continuity invariants |
| Parcels / land ownership | PLANNED | Spatial model | None | Define parcel geometry, ownership and stable IDs |
| Settlements / regional geography | PLANNED | World, parcels, growth model | None | Define settlement identity and growth boundaries |
| Physical settlement merging | PLANNED | Urban footprint model, settlements | None | Define continuous-built-up merger rule and preservation tests |
| Roads / access graph | PLANNED | Spatial model, parcels | None | Define road graph and access contracts |
| District boundaries / District Mode | PLANNED | Parcels, spatial model, UI | None | Decide connected/disconnected district geometry |
| Administrative district governance | PLANNED | Districts, leaders, finance | None | Define administrator authority and reporting |
| Land-use zoning | PLANNED | Parcels, policy hierarchy | None | Define zoning rules independently from admin districts |
| Building catalogue / instances | PLANNED | Asset pipeline, parcels, lifecycle | Initial catalogue document only | Define data schema and first-slice subset |
| Construction / contractors | PLANNED | Land, economy, materials, labour, roads | None | Define project/resource lifecycle |
| Economy / treasury / taxation | PLANNED | Businesses, population, services | None | Define money model and insolvency recovery |
| Supply chains / trade / materials | PLANNED | Economy, transport, industry | None | Define goods, inventories and import contracts |
| Population / households / migration | PLANNED | Housing, jobs, services, economy | None | Define aggregate model and migration rules |
| Utilities: electricity / water / sewage / waste | PLANNED | Networks, buildings, economy | None | Define capacity and coverage model |
| Transport / traffic / travellers | PLANNED | Roads, gateways, population, economy | None | Define local/regional traffic LOD |
| Public transport / rail | PLANNED | Transport graph, demand | None | Decide first-slice scope |
| Autonomous government / department leaders | PLANNED | Economy, districts, construction, policies | High autonomy confirmed; implementation none | Define delegated decision contracts |
| Environment / weather / pollution | PLANNED | World, industry, population | None | Define first-slice environmental variables |
| Emergencies / disaster response | PLANNED | Services, transport, governance | None | Define peaceful mode and incident scope |
| Historical eras / architecture | PLANNED | Building catalogue, unlock rules | Era concepts documented | Decide era progression model |
| Offline progression / catch-up | PLANNED | Simulation clock, persistence, all economic systems | Requirements documented only | Specify elapsed-time validation and caps |
| Save/load / migration / recovery | PLANNED | Entity IDs, all authoritative systems | Requirements documented only | Define atomic save and schema migration |
| UI / reporting / encyclopedia | PLANNED | All systems, UX architecture | Requirements documented only | Define first-slice screen/navigation map |
| Asset provenance / licensing | PLANNED | Asset pipeline, legal review | Rules documented only | Establish asset register/template |
| Automated QA / long-duration simulation | PLANNED | Engine, test harness, simulation contracts | None | Define test architecture and acceptance suites |
| Android performance / thermal acceptance | PLANNED | Build, renderer, target device | Target device class known; no measurements | Profile prototype on target hardware |

## Update rules

- Update only rows affected by the actual work.
- Link the commit, test and issue evidence; do not write “done” without proof.
- Separate implemented from automated-tested and device-tested.
- A subsystem can be PARTIAL while individual subfeatures pass.
- Record dependencies and blockers explicitly.
- Never promote all rows based on a successful build or a single vertical-slice test.