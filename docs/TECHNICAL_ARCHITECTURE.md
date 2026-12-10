# Technical Architecture

**Status:** Proposed architecture; engine and exact implementation remain open. This document defines responsibilities and contracts, not a commitment to a specific engine.

## 1. Architecture principles
- Separate simulation logic from rendering, animation and UI.
- Give every system explicit data ownership and inputs/outputs.
- Prefer deterministic fixed-step simulation where practical.
- Use explicit events/commands for cross-system changes.
- Use versioned, validated, migratable save data.
- Expand the world without regenerating existing content.
- Scale simulation detail by distance and importance.
- Preserve correctness when visual detail is reduced.
- Build a small vertical slice before the full catalogue.

## 2. Proposed modules

| Module | Responsibility |
|---|---|
| World and terrain | World seed, terrain chunks, natural features, parcel geometry and expansion |
| Time/scheduler | Simulation clock, fixed ticks, cadence and offline elapsed time |
| Persistence | Save/load, schema versions, backups, integrity and migration |
| Land and zoning | Parcels, ownership, land-use rules and permissions |
| District management | Boundaries, identities, administrators, policies and local budgets |
| Buildings/catalogue | Types, instances, lifecycle, capacity and asset metadata |
| Construction | Projects, contractors, materials, labour, progress and blockers |
| Economy/trade | Treasury, taxation, business accounts, production, prices and trade |
| Population | Households, demographics, migration and needs |
| Infrastructure | Electricity, water, sewage, waste, telecoms and capacity |
| Transport | Road/rail graph, routes, travel costs, congestion and transit |
| Governance | Leaders, delegated authority, proposals, budgets and decisions |
| Environment | Pollution, weather, flood risk, habitats and land quality |
| Public/emergency services | Coverage, capacity, incidents and response |
| Rendering/interaction | Camera, map, selection, overlays and visual LOD |
| Reporting/UI | Dashboards, alerts, logs, offline summary and encyclopedia |

## 3. Data ownership and contracts

Authoritative state has one owner. The economy owns treasury balances; construction requests spending rather than editing balances. Transport owns road connectivity; construction requests validated network changes. Rendering reads state and sends player commands but is not the source of truth.

Use stable IDs for settlements, parcels, districts, buildings, households, businesses, leaders, projects, network nodes and incidents. Never rely on array position or rendered scene identity as persistent identity.

Cross-system events may include:
- Land acquisition requested/acquired.
- Construction proposed, approved, blocked and completed.
- Material shortage detected and shipment arrived.
- Utility capacity exceeded, outage started and service restored.
- Household moved in or migrated out.
- District boundary changed.
- Leader proposal submitted and decision recorded.
- Settlement connection established and settlements merged.

Events must be idempotent or carry unique event IDs where duplicate processing could double-spend, duplicate buildings or repeat migration.

## 4. Spatial/world representation

Use persistent spatial coordinates and stable IDs. Terrain may be chunked for streaming, but roads and utility networks should be explicit graphs with nodes and edges, not inferred only from visible meshes. District geometry is independent from zoning and building footprints.

Expansion generates only new areas, uses a persistent seed plus stored edits, preserves existing terrain and player-built content, maintains chunk-edge continuity, reserves corridors where needed and avoids purposeless empty land. The final implementation must choose a robust polygon/tile-region representation for district editing and define how boundary edits affect parcels and buildings.

## 5. Simulation scheduling

Authoritative state advances on a fixed or controlled simulation tick. Rendering frame rate must not determine economic or demographic outcomes.

Suggested cadence, to be tuned by profiling:
- Visible local movement/traffic: nearby only, bounded rate.
- Construction and local services: periodic ticks.
- Economy, supply chains and employment: periodic aggregate ticks.
- Population, household formation and migration: slower ticks.
- Environment and maintenance: periodic ticks with event-driven exceptions.
- Governance: scheduled decision cycles plus urgent triggers.
- Regional/external simulation: coarse aggregated ticks.

Do not run full-world pathfinding, citizen AI or leader reasoning every rendered frame. Cache results, batch work and invalidate only affected regions where possible.

## 6. Offline catch-up

On load:
1. Read and validate save and last trusted simulation timestamp.
2. Calculate elapsed real time defensively.
3. Apply a configured maximum/capped catch-up policy.
4. Advance using bounded steps or analytical aggregates where suitable.
5. Preserve causal order between dependent systems.
6. Check budgets, capacities, caps and invariants.
7. Commit state atomically.
8. Produce a concise report of important events and decisions.

Clock rollback, implausible elapsed time, interrupted catch-up and device time changes must not grant unlimited resources or corrupt state. Store checkpoints to resume or safely restart catch-up.

Analytical approximations must respect constraints: production cannot exceed inputs/storage; population cannot exceed suitable housing, jobs and desirability; construction cannot complete without materials and labour.

## 7. Persistence and save safety

Use versioned schemas, atomic/staged writes with a clear commit point, backup before risky migrations, integrity checks, reference/numeric validation, migration from older versions, graceful handling of missing optional data and recovery mode for damaged saves. Never overwrite the last known-good save with partially migrated or invalid state. Test interruption during saving and offline catch-up.

## 8. Android performance constraints

Target device class includes a MediaTek Dimensity 6100+, Mali-G57 MC2 and 4 GB RAM Android phone. Aim for stable 720p/60fps where feasible, but simulation correctness and stability outrank visual effects.

Use simulation LOD by distance/importance, aggregate distant citizens/vehicles/businesses/traffic, object pooling, efficient road graph/pathfinding, route caching, chunked streaming, bounded resident memory, asset LODs, controlled draw calls, background scheduling, save compression and profiling of CPU/GPU/memory/storage/battery/thermals on the actual device. Adapt visual quality under pressure without changing simulation outcomes.

Create explicit budgets during prototype for resident chunks, visible buildings, active agents, pathfinding work, save size, memory and frame time. Do not invent final numeric budgets before profiling.

## 9. Engine and implementation decision

Engine, renderer, language, map projection and asset pipeline are not locked. Evaluate candidates against Android export reliability, low-memory performance, world streaming, 2D/isometric/3D presentation, UI tooling, save support, automated testing and phone-first development workflow. Choose based on a tested prototype.

## 10. Additional authoritative contracts
See [CROSS_SYSTEM_LOGIC_AND_RULES.md](CROSS_SYSTEM_LOGIC_AND_RULES.md). Add explicit ownership for property registry, labour market, external trade interface, heritage registry, project/commitment registry, event journal, settlement identity/built-up footprint and service catchments. Commands are requests; owning domains validate permissions, preconditions, idempotency and reservations before mutation. Events record committed facts. Persist parcel provenance, settlement graph, ownership/leases/easements, ledgers, inventory reservations, leader mandates, project commitments, event cursor and offline cursor. Chunks are streaming units, not authoritative owners. District membership is a parcel relation; roads/utilities are explicit graphs.
