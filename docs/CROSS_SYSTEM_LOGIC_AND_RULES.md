# Cross-System Logic and Detailed Rules
Status: design specification only. No gameplay implementation is implied. This document closes the major logic gaps identified in the master plan.

## 1. Simulation authority and causal order
Each domain owns its authoritative state. Other systems submit commands; the owner validates authority, preconditions, reservations and idempotency before committing. Commands have stable IDs; events record committed facts. Retries cannot duplicate money, goods, buildings or migration.

Recommended tick order: player/scheduled commands; land/access/policy; deliveries/inventory; production/employment; utilities/services; construction/maintenance; households/migration; transport/environment; governance proposals; invariant checks/event journal/checkpoint. Events are consumed in a defined later phase or next tick. Active and offline simulation use the same rules/order.

Invariants: money transfers use unique ledger transactions; goods have ownership/location/quantity/reserved stock; production is capped by inputs, labour, utilities, equipment and storage; construction requires land, access, funds, labour and delivered materials; workers cannot hold two jobs simultaneously; population cannot exceed suitable housing; utilities cannot exceed capacity; trips originate/destinate at valid nodes or external gateways. Demand is not an instruction to build. Growth also requires ownership, infrastructure, finance and lifecycle affordability.

## 2. Government and autonomous leaders
Hierarchy: player → town executive → department leaders → district administrators → delivery organisations. Player is ultimate authority. Physical settlement merger never merges government, budgets or leadership automatically.

Every leader has a mandate: jurisdiction, responsibilities, policies, budget period, per-project and total committed-spend limits, permitted project classes, reserved player decisions, risk tolerance and reporting cadence. Commitments reserve authority before cash is paid. Unspent budget is not a reason to spend.

Decision cycle: observe → diagnose → alternatives → forecast → mandate validation → coordination → execute/escalate → monitor → outcome review → report. Proposals show evidence, alternatives, beneficiaries, capital and recurring cost, land/occupancy, labour/material/utility/traffic demand, environmental impact, schedule, risks, reversibility, confidence and measurable success criteria.

Use deterministic explainable utility scoring; hard authority/policy rules override scores. Finite proposal/project slots, decision cadence, stable objective keys and duplicate reservations prevent runaway development. No restart without changed evidence. Forecast operating/maintenance liabilities. Leaders cannot create demand to justify their own projects. Emergency powers are separately bounded and reviewed. Shared projects have one accountable sponsor and dependency registry. Conflicts are resolved by player policy, legal/technical constraints, urgency, existing commitments and strategic priority; freeze only the conflicting proposal if unresolved. Leader replacement transfers projects, commitments and history. Cancellation accounts for contracts, delivered goods and completed work.

## 3. Settlement identity, urban footprint and jurisdiction
These are distinct persistent entities:
- Settlement identity: stable ID, name, founding history, historic centre, landmarks, reputation and local identity.
- Built-up area: current physical developed footprint.
- Administrative jurisdiction: government, budgets, districts and authority.
- Service catchments: operational coverage for schools, healthcare, fire, utilities and transport.

Settlements grow through feasible parcels, infill, edge expansion or planned extensions. A road, bridge, utility, isolated outbuilding or temporary site alone does not create merger. Merger requires continuous developed footprint under a tested physical adjacency rule, minimum connection width and persistence across multiple checks. Exact tolerances are prototype parameters.

Merger is a transaction: verify persistent continuity; snapshot identities/centres/landmarks/jurisdictions; create shared urban-region association; preserve both settlement IDs/history; reconcile networks/catchments without duplication; preserve administrations unless explicit reform is approved; record date/evidence/mapping. Former settlements remain named places. Budgets, taxes and leaders do not silently consolidate. Later physical separation does not erase history or automatically recreate governments; avoid merge/unmerge oscillation.

## 4. Land, parcels and property
World coordinates contain terrain; parcels are persistent land units; buildings have footprints; districts group whole parcels; zoning and overlays independently govern use. Parcel records have stable IDs, geometry, terrain/flood data, current use, ownership, access, utilities, restrictions and history. Split/merge is an explicit transaction with predecessor provenance; no building, road or easement may become orphaned.

Ownership, lease, occupation and maintenance responsibility are separate. Types include public, private household/business, institutional, community, utility/transport operator, protected trust and unowned. Acquisition can be purchase, lease, donation, inheritance or negotiated transfer. Compulsory purchase is optional later and requires player authority, public purpose, valuation, compensation, appeal/hold period and relocation plan. Property value is not cash until a transaction occurs.

District edits snap to whole parcels by default. Drawing through a parcel previews impact and offers cancel, snap or explicit subdivision. Each developed parcel has one primary administrative district; multipart districts require explicit components. A district label never forces parcel land use.

Demolition/conversion requires impact planning for occupants, households, businesses, jobs, heritage, utilities, hazardous materials and relocation/compensation. Occupied land cannot be cleared merely because zoning changed. Protected assets require extra approval.

## 5. Economy, labour and external trade
Keep separate public treasury, household, business and project ledgers. Every transfer has source, destination, amount, reason, tick and unique transaction ID. Goods have stable IDs, units, owner, location, quantity, reserved quantity, storage limits and recipes. Reservations prevent double allocation.

Initially aggregate labour by skill/cohort, available/employed count, wages, commute access and training. Jobs have requirements; allocations are exclusive. Commute distance and transport capacity constrain matching. Production requires inputs, labour, utilities, equipment and storage. Business closure releases jobs/premises without deleting building or silently erasing inventory.

External markets connect through gateways. Suppliers have price, availability, delivery time and capacity; they are not infinite/free. Imports support early settlement bootstrap and shortages but consume money and gateway/transport capacity. Export only genuine surplus after local commitments. Allow substitutions and alternative suppliers. Prevent circular bootstrap deadlocks with limited priced imports or external labour.

Public finance tracks recurring revenue, operating costs, maintenance liabilities, capital projects, commitments, debt principal/interest and reserves. No unlimited credit. Insolvency recovery pauses discretionary projects, protects essential services, restructures liabilities and may provide bounded recovery funding; debt is not erased. Construction reserves funds/materials before work. Delivered, consumed and recoverable goods are distinct. Cancellation refunds only unused/recoverable inputs. Salvage is condition/yield-based and costs handling/transport.

## 6. World geography and streaming
Use a hybrid model: stable world coordinates; streamed terrain chunks; coarse fields for elevation, water, soil, flood and suitability; persistent irregular parcels; explicit road/utility/rail graphs; district-to-parcel membership; settlement built-up footprints. Do not force all systems into one grid/polygon model.

A seed generates initial natural geography; generation is deterministic for seed/version, while player/simulation changes are persistent overrides. Chunk unload/reload never regenerates terrain, parcels, roads, buildings or landmarks. Chunks are memory/streaming units, not authoritative owners. Cross-chunk networks use stable IDs and explicit border references. Avoid cross-chunk parcel fragmentation in the first prototype unless ownership is robust.

Slope affects cost/road gradient; rivers/lakes have banks/flow/crossing constraints; bridges/culverts are explicit. Floodplains, habitats, contamination and steep slopes can restrict development. Expand only when player or feasible demand requires it. Highways and later rail/water connect to explicit external gateways. Trips include origin, destination, mode, purpose, route/cost and entry/exit state. No arbitrary internal spawning.

## 7. Building lifecycle and heritage
Separate building type definitions from persistent instances. Types define function, era/technology availability, footprint, recipe, capacity, staffing, utilities, outputs, upkeep, assets and upgrade/repurpose options. Instances store stable ID, location/parcels, owner/operator, occupants, condition, age, use, service links and history.

Lifecycle: proposed → land secured → site prepared → structure → fit-out → operating/occupied → maintenance → renovation/extension → vacant/closed → derelict/unsafe → restored/repurposed/demolished. Transitions have preconditions, costs and causes. Condition changes with age, material, use, weather, pollution, maintenance and incidents. Cosmetic wear and functional safety are distinct. Heritage is a separate protection record; restoration needs funds/specialist labour. Demolition requires authority, relocation, utility disconnection, hazardous-material handling and site clearance. Salvage is partial and costly.

Era unlocks methods/materials/styles; they never mass-convert existing buildings. Retrofits may improve insulation/access/fire/energy while preserving appearance when required.

## 8. Offline simulation and catch-up
Use monotonic elapsed time while running and persist trusted checkpoint timestamp plus simulation tick. Wall clock is untrusted; rollback/implausible jumps cannot award resources. Active/offline modes share phase order and rules. Analytical batching requires documented equivalence bounds and invariant preservation.

Define maximum elapsed catch-up, work/event limits and checkpoint intervals after profiling. Excess time uses transparent cap/staged catch-up, not unlimited growth. Leaders have finite decision/project slots and mandates; previously approved work continues, but high-impact choices wait for player. Catch-up is transactional with start checkpoint, progress cursor, deterministic IDs and durable checkpoints. Resume from last committed cursor or restore known-good state; never apply a tick twice. Migrate saves before catch-up. Return report groups finance, projects, shortages, population/jobs, incidents, leader decisions and approvals.

## 9. Building progression and game balance
Idle, not grind-driven. Meaningful delays arise from labour, contractor capacity, deliveries, weather, funding and site constraints. Progress tracks may include settlement capability, infrastructure, economic diversity, administration, construction technology, heritage and regional links. Era is a bundle of capabilities, not a forced global conversion. Unlocks can combine historical time, prerequisites, population/economic capability and player policy; player may delay or specialise.

Track time-to-first-home/business, blocked project causes, treasury runway, shortages, migration, vacancies, service coverage, interventions, alert volume and device performance. Test bootstrap, expansion, supplier failure, recession, leader vacancy, overbuilding, decline, utility outage, long absence, peaceful mode and heritage preservation.

## 10. Phone UI
Map-first navigation with overview, build/planning, districts, administration, economy and reports. Support pan, pinch zoom, tap selection and overlays for zoning, districts, ownership, value, utilities, traffic, flood/pollution, services and construction. District Mode previews whole-parcel changes before apply. Building placement preview shows footprint, ownership, zoning, access, utilities, terrain and heritage blockers. Project inspector shows capital/recurring cost, reservations, progress, dependencies, blocker and cancellation consequences. Leader views show mandate, jurisdiction, budget available/committed, projects and decisions. Alerts explain what/where/why/impact/responsible owner/recovery. Use readable scalable text, adequate touch targets and colour-independent status.

## 11. Required logic tests
Duplicate command/event replay; duplicate leader proposals; shared infrastructure arbitration; offline completion and interrupted report; leader replacement with active commitments; district line through occupied parcel/easement; occupied redevelopment; import bootstrap during supplier outage; era advancement with protected heritage; road/bridge without developed continuity; valid chunk-edge merger; utility capacity contested by proposals; cancellation after staged delivery; save/load of parcel provenance, settlement graph and ledgers.

## 12. First-slice boundaries
Include one settlement, one nearby expansion area, one external road gateway, limited residential/commercial/civic/agricultural buildings, one material chain plus imports, aggregate households/workforce, one utility, one district/administrator, one executive, basic dashboards and bounded offline progress. Exclude physical settlement merger/multiple settlements, full department hierarchy, elections, compulsory purchase, detailed individual citizens, full property speculation, rail/tram/ports/airports, all eras, major disasters and regional traffic simulation. Simplified first-slice contracts must be real and persistent, not throwaway mocks.