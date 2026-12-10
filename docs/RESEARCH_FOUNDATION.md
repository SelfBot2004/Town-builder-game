# Research Foundation — Town Builder Game

**Status:** Living research dossier. This is a design and evidence reference, not a final engine selection or implementation specification.
**Last reviewed:** 2026-12-10
**Scope:** Technical architecture, mobile constraints, spatial modelling, urban growth, historical eras, economy, governance, idle/offline simulation, persistence, QA and visual research.

> Research conclusions are separated from confirmed product requirements. External sources are listed at the end. Re-check engine documentation and platform requirements before committing to a production dependency; versions and device support change.

## 1. Executive findings

1. The game should be designed as a **simulation-first, data-driven regional model**, with rendering as a replaceable view. Rendering frame rate must never determine economic, population, construction or governance outcomes.
2. A **hybrid spatial model** is the strongest fit: persistent terrain chunks for streaming; fine-grained parcel/building geometry where development occurs; coarser raster/cell fields for suitability, environment and regional density; explicit graph networks for roads, rail and utilities. No single grid should be forced to represent every system.
3. Districts should be stored as geographic geometry or stable parcel membership, not as a visual paint layer. Land-use zoning remains a separate parcel-level policy system. Boundary edits must preserve all underlying entities.
4. Settlement merger should be a derived, auditable operation based on connected built-up footprints and a configurable physical gap/adjacency rule. Road connectivity alone is insufficient.
5. For the Android-first and phone-first development context, **Godot is the leading candidate to prototype**, not yet an approved final choice. GDScript avoids the additional Android C# caveats; Godot has Android export documentation and an Android editor. However, a 4 GB device is a constrained development host: Godot's current documentation lists 3 GB RAM minimum for its native Android editor, so remote/CI builds and a small project are important. Test the actual export and runtime on the target device before locking it.
6. Bevy is technically interesting because it is data-oriented and supports Android, but Rust and a code-first UI workflow increase the learning and iteration burden. Unity is a capable alternative but needs a fair comparison of editor/build workflow, licensing, package size, memory and Android performance before adoption.
7. Use a **hybrid discrete-time simulation**: deterministic fixed or controlled simulation steps for authoritative state; event-driven updates for urgent changes; slower scheduled aggregates for economy, demographics and governance; local high-detail activity only near the camera or where gameplay requires it.
8. Offline progression must use the same causal rules as online simulation, but can process coarse aggregate steps or validated analytical summaries. Cap elapsed time, checkpoint catch-up, make operations idempotent, and never grant unlimited growth from a clock anomaly.
9. Historical eras should be **overlapping architectural/technological layers**, not hard resets. Unlock new construction methods and building families while old buildings remain, adapt, decline, become heritage, or are repurposed. Allow player-paced transitions rather than forcing a calendar reset.
10. The first slice should prove one coherent loop: land/parcel → road access → construction → money/materials/labour → household/business activity → bounded autonomous decisions → save/offline catch-up → return summary. Keep rail, airports, advanced politics, disasters and the full historical catalogue out of the first slice.

## 2. Product requirements that research must preserve

These are confirmed requirements from the project design, not research hypotheses:

- One persistent, expandable world: a principal town/city, countryside and neighbouring settlements. It should feel regionally connected without becoming endless or empty.
- The player is the ultimate authority. Highly independent leaders handle ordinary operations within delegated authority, budgets and policies.
- The town continues developing while the app is closed, without excessive grind or arbitrary waiting.
- The player can draw/paint, name, edit, merge and split geographical administrative districts, assign administrators and inspect their performance.
- Administrative districts and land-use zoning are separate systems.
- Neighbouring settlements grow independently and merge only when their built-up areas physically connect. A road by itself never merges settlements.
- Settlement merger preserves names, historic identity, centres, landmarks, records and local character.
- Travellers enter and leave through external highway/rail gateways rather than appearing anywhere inside the map.
- The game spans historical eras; earlier buildings may survive into later eras.
- The broad building catalogue and interconnected economy, population, construction, utilities, transport, environment, emergencies and save recovery remain long-term goals.
- Android-first, low-memory design; the target class includes a Galaxy A15 5G with 4 GB RAM. Stable 720p/60fps is an aim to test, not a guaranteed result.
- No implementation should begin until the first-slice architecture and dependencies are sufficiently decided.

## 3. Engine and Android platform assessment

### 3.1 Godot — leading prototype candidate

**Why it fits**
- Open-source engine with 2D and 3D workflows, scene tools, scripting, UI and Android export.
- GDScript is a direct, comparatively low-friction route for a solo/AI-assisted project. Keep simulation data in plain data structures/resources rather than coupling every entity to a scene node.
- The Android editor provides a potential phone-only workflow. Official documentation says Android-editor export can avoid separately installing the Android SDK and OpenJDK in that workflow; Gradle builds have additional setup.
- The Compatibility renderer targets OpenGL ES 3.0-class hardware; Mobile/Forward+ require Vulkan-capable devices. The exact Galaxy A15 driver path must be tested rather than inferred from the GPU name.

**Risks and constraints**
- Current Godot system-requirements documentation lists 3 GB RAM minimum for the native Android editor and 6 GB recommended. A 4 GB handset leaves little headroom for Android itself, the editor, browser and other apps. Do not assume comfortable on-device authoring.
- The editor running on a phone is not equivalent to the exported game running on the phone. Separate development-host constraints from player-device constraints.
- Large numbers of scene nodes, per-frame scripts, dynamic lights, shadows and excessive unique materials can undermine mobile performance. Use scene nodes for presentation, not as the authoritative representation of every simulated citizen, parcel or business.
- Godot C# Android export has had documented experimental/limitation caveats in some versions. Prefer GDScript for the initial prototype unless a measured need justifies another language.

**Prototype test**
- Build a minimal Android project with the intended camera, map rendering, UI, persistence and a simulated population/parcel workload.
- Export both Compatibility and Mobile renderer variants where supported; compare visual quality, stability, frame time, thermal behaviour, memory and driver errors.
- Run on the actual target phone and record engine version, Android version, renderer, build ID and measurements.
- Verify whether the phone editor is usable for editing this project. If not, use GitHub Codespaces or another remote development host for source editing and CI/remote export; do not make a desktop editor a hidden prerequisite.

### 3.2 Unity — comparison candidate

Unity offers a mature mobile ecosystem, extensive tooling, a large asset ecosystem and established profiling/build pipelines. It may be attractive if high-quality 3D rendering, animation, commercial asset availability or third-party integrations become decisive.

Risks to assess before selecting it:
- Editor authoring is not a native phone-first workflow; remote development/build infrastructure would be required.
- Evaluate actual runtime memory, build size, cold-start, thermal performance and draw-call costs on the target device.
- Review current licensing and service terms at the time of adoption; do not rely on remembered terms.
- A general-purpose GameObject/MonoBehaviour design can become expensive if every simulated object has its own active behaviour. Use data-oriented simulation and render proxies regardless of engine.

**Decision rule:** choose Unity only if a measured prototype demonstrates a material advantage that offsets the more demanding authoring/build workflow and project overhead.

### 3.3 Bevy — technical alternative

Bevy is a Rust-based, data-oriented engine with an Entity Component System (ECS) design and stated support for Android. Its data-driven architecture is conceptually aligned with a simulation-heavy game.

Risks:
- Rust adds a steeper learning and debugging curve than GDScript.
- Bevy's UI, editor-like authoring and asset workflow should be evaluated against the project's need for rapid content authoring.
- Android support at engine level does not prove a polished export/build workflow for this exact phone-first project.

**Decision rule:** keep Bevy as a research alternative, not the default, unless the project later requires Rust/ECS-level control and the team can sustain that workflow.

### 3.4 Provisional engine recommendation

Prototype Godot first, using GDScript and a renderer selected by actual device testing. Do not lock the engine until the prototype proves:
- Android export and install;
- stable launch, pause/resume and save/load;
- acceptable memory and sustained frame time;
- enough map/building rendering headroom;
- UI and camera usability on a phone;
- remote/phone-first development is workable.

The engine is still **OPEN / NOT LOCKED**.

## 4. Simulation architecture

### 4.1 Simulation-first separation

Keep five boundaries explicit:

1. **Authoritative simulation:** money, parcels, ownership, construction, population, business production, utilities, traffic aggregates, governance and settlement identity.
2. **Spatial data:** coordinates, terrain, parcels, district geometry, network graphs and built-up footprints.
3. **Presentation:** meshes/sprites, animations, camera, visual effects, map overlays and LOD.
4. **Interaction/UI:** player commands, selection, reports, dashboards, district editor and encyclopedia.
5. **Persistence:** versioned save schema, snapshots, event records, validation, migration and recovery.

A building's visual node is not the building's identity. A rendered crowd is not the population database. An animation finishing must not complete construction unless the authoritative project state says it is complete.

### 4.2 ECS versus modular domain systems

An ECS can be useful for high-volume entities that share simple data and need batch processing: vehicles, construction workers, visitors, utility consumers or local agents. It is not mandatory for every domain.

Recommended hybrid:
- Domain-owned records/services for treasury, projects, districts, settlements, save data and governance.
- ECS or packed arrays for high-volume transient entities.
- Stable IDs across all systems; do not use array indices or engine node IDs as permanent identity.
- Systems read declared inputs and submit commands to the owning system.
- A central scheduler controls update order.

Do not build a custom engine or adopt ECS solely because it is fashionable. Prove the data volume and profiling need first.

### 4.3 Time and update cadence

Use a simulation clock independent of rendering. Suggested logical cadence, to be calibrated:
- Immediate/event-driven: player commands, construction blockers, utility failures, leader vacancies and critical incidents.
- Frequent local step: visible traffic, active construction animation state and nearby service movement.
- Medium interval: business production, inventory movement, budgets and service demand.
- Slow interval: household change, migration, land demand, demographic aggregates and long-term environment.
- Governance cycles: scheduled reviews plus urgent triggers.
- Regional/off-map: coarse aggregate flows.

The simulation must be deterministic enough to reproduce key failures. Where full determinism is impractical, log random seeds, commands and state checkpoints for diagnosis.

### 4.4 Event and command model

Use commands for requested changes and events for accepted facts:
- RequestLandPurchase → LandPurchased
- ProposeConstruction → ProjectApproved or ProjectBlocked
- ReserveMaterials → MaterialsReserved or ShortageDetected
- CompleteConstruction → BuildingCommissioned
- ChangeDistrictBoundary → DistrictGeometryChanged
- SubmitLeaderProposal → ProposalAccepted, ProposalRejected or ProposalEscalated
- ConnectBuiltUpAreas → SettlementMergerQualified

Events that can spend money, move inventory or create entities must be idempotent. Every consequential decision should have an audit record with actor, authority, inputs, outcome and timestamp.

### 4.5 Autonomous leaders: bounded utility, not opaque AI

Leaders should be simulation agents with:
- role and remit;
- competence/experience;
- policy constraints;
- delegated spending and approval limits;
- available budget and staff;
- priorities and measurable objectives;
- proposal queue and current projects;
- confidence/uncertainty and escalation rules;
- performance history and succession record.

A practical first implementation is rule-based evaluation plus weighted utility scoring and cooldowns. Example: a town leader detects a school-capacity deficit, checks the budget and land, compares alternatives, submits a proposal and either executes within delegated authority or asks the player. Avoid a free-form LLM as the authority for economic transactions. Decisions must be explainable, bounded, testable and reproducible.

Player policy is the highest authority. Department leaders and district administrators cannot silently override it. Shared projects require coordination; duplicate proposals and repeated project loops need deduplication and resource reservations.

## 5. World, terrain, parcels and district geometry

### 5.1 Why a hybrid spatial representation

A single regular grid is simple for terrain and broad suitability but poor at representing irregular property boundaries, streets and historic plots. Pure polygons are expressive but can be expensive for large-area simulation. Use both at appropriate scales:

- **Terrain chunks:** fixed-size spatial blocks with persistent seed, terrain layers and stored edits.
- **Coarse cells/fields:** terrain suitability, fertility, pollution, noise, desirability, flood exposure and broad land-use pressure.
- **Parcels:** irregular polygon or multi-ring footprints with stable IDs, ownership, access, land-use rights, value and development state.
- **Buildings:** footprint geometry anchored to a parcel or explicitly owned site; stable instance IDs.
- **Networks:** graph nodes/edges for roads, paths, rail, power, water, sewage and freight links.
- **Districts:** geographic polygons or a validated set of parcel memberships, with explicit boundary geometry for editing and rendering.

A regular grid can support fast spatial queries and overlays, but it must not silently redefine the shape of a historic parcel or district.

### 5.2 Chunking and world expansion

Chunking is a memory/rendering lifecycle, not a reset of the world:
- Generate new terrain deterministically from a world seed and chunk coordinate.
- Store player changes and important simulation state as sparse overrides or authoritative records.
- Preserve chunk-edge continuity for terrain, roads, rivers, fields and procedural features.
- Unloaded chunks retain their authoritative state in compact form.
- Stream around the camera and active simulation hotspots; aggregate distant areas.
- Reserve external gateways and strategic corridors so future highways/railways can connect naturally.
- Avoid regenerating or changing already developed land when the world expands.

World dimensions and chunk size must be chosen through prototype measurements, not guessed in this research file.

### 5.3 Districts versus zoning

Administrative district:
- identity, name, type, boundary, administrator, local budget, policy, statistics, service outcomes and history.

Land-use zoning:
- parcel-level permitted or preferred uses, intensity, compatibility, restrictions and development conditions.

A district can contain many zoning types. A zoning change does not redraw a district. District edits should operate on geometry/parcel membership and preserve parcel/building IDs. Define deterministic boundary rules for parcels crossed by a line: assign by parcel centroid/majority/explicit split workflow; never duplicate or delete an asset silently.

Disconnected district geometry remains an open product choice. If allowed, represent it explicitly as a multi-part district; otherwise require separate districts.

### 5.4 Settlement growth and physical merger

Track each settlement's stable identity and built-up footprint separately from its road network. Built-up growth can be represented as connected developed parcels/building footprints with a physical adjacency or small-gap tolerance.

Merger qualification should require:
- continuous built-up connection between two settlement footprints under a documented spatial rule;
- a minimum persistence period or repeated validation to prevent flickering merges;
- a recorded pre-merge snapshot and audit;
- preservation of original settlement IDs as historic/locality identities under a new regional urban-area identity;
- preserved names, centres, landmarks, statistics and local representation.

A road, rail line, utility line or administrative boundary change must never trigger merger by itself. The exact gap tolerance, density rule and persistence window require prototype/gameplay calibration.

### 5.5 Outside-world gateways

Use explicit boundary gateways for highways, rail and later ports/airports. External demand is an aggregate source/sink: visitor flows, commuters, freight and migration. Vehicles/travellers enter through a gateway, route through the internal network, then leave through a valid exit. If no route exists, report unmet demand or reroute; do not teleport entities into the town.

## 6. Historical eras and architectural evolution

### 6.1 Core rule: eras add layers, they do not wipe the town

An era unlock should add:
- new building types and variants;
- materials and construction techniques;
- transport and utility technology;
- service expectations and public infrastructure;
- business/industry opportunities;
- planning patterns and architectural styles;
- maintenance, heritage and adaptation choices.

Existing buildings do not automatically transform. They may remain in use, be renovated, extended, converted, protected, abandoned, demolished or restored according to ownership, demand, condition, cost and policy.

### 6.2 Suggested historical framework

Dates are broad historical guideposts for a British/European-inspired setting, not strict universal cut-offs. Regional differences and overlapping styles are expected.

| Era layer | Approximate guide | Town form and visual vocabulary | Systems/content introduced |
|---|---|---|---|
| Early settlement / pre-urban | Before a formal town; highly variable | Scattered farmsteads, cottages, tracks, fields, water crossings, timber/earth structures | Agriculture, local crafts, paths, basic markets, wells, simple communal leadership |
| Early medieval | c. 5th–11th centuries | Small nucleated settlements, church/manor focus, irregular lanes, timber and local stone | Parish/church, mills, livestock, local trade, rudimentary road links |
| Medieval town | c. 11th–15th centuries | Market square/high street, church, walls or gates where justified, narrow plots, alleys, burgage plots, timber/stone buildings | Market rights, guild/craft production, inns, town governance, defensive works, fairs |
| Early modern / Georgian transition | c. 16th–18th centuries | Expansion beyond older core, more formal squares/streets, coaching routes, brick/stone townhouses, civic buildings | Improved roads, postal/coach services, larger workshops, banking/insurance, civic institutions |
| Industrial revolution | Late 18th–mid 19th centuries | Mills, canals/rail precursors, factories, worker housing, warehouses, dense mixed-use corridors | Mechanised production, coal/steam, freight, wage labour, mass migration, sanitation pressure |
| Victorian / Edwardian | c. 1837–1914 | Terraced streets, civic monuments, stations, parks, schools, hospitals, factories, docks, suburbs | Rail networks, gas/electric lighting, piped water/sewers, public health, municipal services, mass retail |
| Interwar | c. 1918–1939 | Garden suburbs, semi-detached housing, planned estates, arterial roads, cinemas and retail parades | Motor vehicles, bus services, planning controls, expanded public services, new construction methods |
| Post-war / mid-century | c. 1945–1970s | Council estates, new towns, tower blocks, pedestrian precincts, ring roads, large civic/industrial sites | Mass housing, concrete/steel systems, car-oriented planning, motorways, modern utilities and public transport |
| Late 20th century | c. 1970s–1999 | Retail parks, business parks, motorways, edge-of-town housing, regeneration and conversion | Container logistics, office/service economy, telecoms, environmental regulation, brownfield reuse |
| Contemporary | c. 2000–present | Mixed-use centres, infill, high-density housing, logistics hubs, active travel, renewable energy | Digital networks, modern energy systems, sustainable drainage, EV infrastructure, advanced healthcare/education |
| Future / speculative (optional) | Player/world milestone | Context-dependent; avoid generic sci-fi visual jump | Automation, advanced energy, climate adaptation and new mobility only if supported by the game's tone |

### 6.3 Era progression: recommended hybrid model

Do not use a simple date counter alone. Use a combination of:
- time passing (minimum historical pacing);
- population and settlement scale;
- economic capacity and trade connections;
- infrastructure/education/technical capability;
- milestone events or player-approved policy;
- regional access to materials and technology.

New eras should become available when the region has the capability to support them, not simply because a timer expires. Let the player delay adoption or preserve traditional character. Optional era settings can control pace, historical strictness and future content.

### 6.4 Heritage and building lifecycle

A building instance should retain:
- original construction era and type;
- later alterations and extensions;
- materials and structural condition;
- current use and occupancy;
- heritage status/significance;
- maintenance/repair history;
- energy/utility compatibility;
- conversion constraints.

Historic structures may have higher maintenance costs or limited capacity but provide identity, tourism, local satisfaction or civic value. Do not force every old building to be economically optimal; allow preservation as a meaningful strategic choice.

### 6.5 Materials and regional character

Architecture should be influenced by local geology, available timber, clay, stone, fuel, transport and skills. Historic England's regional guidance notes that Yorkshire and the Humber has a varied stone and brick palette shaped by geology, and that pre-industrial materials were often locally sourced. Therefore:
- establish regional material palettes rather than one universal brick/stone texture;
- make transport access affect availability and price;
- let industrialisation change supply scale and standardisation;
- retain local styles after national technologies change;
- support adaptive reuse of redundant mills, factories, warehouses and civic buildings.

## 7. Economy, construction and supply chains

### 7.1 Causal economy

Every building and project should have a clear relationship to:
- land and ownership;
- construction capital;
- materials and inventory;
- labour and skills;
- transport/access;
- utilities;
- operating costs;
- customers, residents or service demand;
- maintenance and lifecycle.

Do not create resources from nothing. Use explicit production recipes, storage capacities, delivery routes and loss/waste rules. If a material is imported, the external gateway/trade system records it as an import.

### 7.2 Avoiding grind

Idle progression should reward coherent long-term growth, not force repetitive taps or arbitrary timers. Prefer:
- meaningful automatic construction queues and procurement;
- multiple suppliers and import options;
- clear project blockers and estimated completion;
- strategic priorities rather than manual worker assignment;
- offline summaries of decisions, completed projects and risks;
- catch-up caps based on simulation stability, not punitive energy systems.

A project should not wait solely to make the player return. Waiting should represent a real constraint (materials, labour, funding, access, approvals or production time) and always explain the cause.

### 7.3 Land and property

Separate parcel ownership, zoning, land value and building ownership where the design needs it. Development suitability can consider access, slope, flood risk, utilities, nearby services, labour, market demand, environmental restrictions and policy. Avoid making every empty parcel automatically develop.

## 8. Population, mobility and regional life

For performance, use household and employment aggregates for most of the world. Individual named residents can be limited to selected visible/important characters or optional detail. Track population by meaningful cohorts (household size, age band, employment, income band, housing tenure and service needs) without simulating every person's daily schedule at all times.

Migration and travel should respond to jobs, housing availability, affordability, services, safety, environment and connectivity. Commuting, visitors, freight and migration are distinct flows. External travellers use gateways. Local visible traffic can be simulated in detail near the camera while distant flows are aggregated.

## 9. Offline progression and persistence

### 9.1 Safe catch-up sequence

1. Load the last committed save and validate schema, checksums and references.
2. Compare current wall-clock time with the last trusted timestamp; reject or clamp implausible negative/large jumps.
3. Calculate elapsed time and apply a documented maximum catch-up policy.
4. Advance systems in dependency order using bounded fixed steps or proven aggregate approximations.
5. Enforce budgets, capacity, inventory conservation, housing/workforce limits and governance authority.
6. Persist progress using staged/atomic commit semantics and a recovery checkpoint.
7. Show a return report: major developments, leader decisions, income/outgoings, shortages, incidents and items requiring player attention.

If catch-up is interrupted, resume from a checkpoint or safely restart from the last known-good state. A partial catch-up must not be committed as a complete state.

### 9.2 Persistence model

- Versioned schema with explicit migrations.
- Stable IDs and referential integrity.
- Separate static content definitions from mutable world state.
- Snapshot plus compact event/audit history where useful.
- Atomic save commit point; preserve a previous known-good save.
- Validate numeric ranges, inventory, ownership, references and duplicate IDs.
- Keep important settlement/district/building history through merges and upgrades.
- Test clock rollback, app termination during save, low storage and interrupted catch-up.

Avoid storing the entire rendered scene graph as the save format. Persist authoritative domain data and rebuild presentation from it.

## 10. Mobile performance and memory strategy

Treat 4 GB RAM as a hard design constraint, not a target allocation. Android OS and background apps need headroom.

Recommended strategy:
- Use compact records/arrays for high-volume simulation data; avoid one heavyweight node/object per resident or parcel.
- Keep distant regions aggregated; only nearby/important entities receive detailed updates.
- Use spatial indexes and cached queries; invalidate only affected areas.
- Use chunk streaming, object pooling where appropriate, instancing/batching and visual LOD.
- Limit real-time shadows, dynamic lights, transparent overdraw, post-processing and high-resolution textures.
- Use asynchronous loading with strict memory budgets and safe cancellation.
- Keep simulation tick cost bounded and spread non-urgent work across frames.
- Profile cold start, long play, background/foreground, long offline catch-up and thermal throttling.
- Reduce visual fidelity under pressure without changing authoritative simulation results.

Do not promise 60 fps until a representative workload is measured on the target phone. Record average and worst frame times, memory high-water mark, CPU/GPU load, thermal state, battery drain and save size.

## 11. First vertical slice — research-backed scope

**Goal:** Prove that a small town can develop coherently while the player is away.

Include:
- one compact but expandable map region;
- terrain, a small set of persistent parcels and one external road gateway;
- a main settlement plus a nearby independent hamlet (merger not required in the first slice);
- road graph and access checks;
- a limited residential, commercial, agricultural and civic catalogue;
- one or two construction material chains;
- treasury, simple income/outgoings and project budgets;
- households and jobs represented as aggregates;
- a basic utility/service capacity;
- one town leader with bounded authority;
- one editable administrative district, separate from zoning;
- save/load, capped offline catch-up and return summary;
- debug overlays for parcels, ownership, zoning, districts, road graph, resource flow and simulation cost.

Exclude initially:
- full rail network, airport, seaport and multi-city logistics;
- full citizen life simulation;
- elections, detailed political parties and public opinion;
- all historical eras and every building catalogue entry;
- complex disasters and weather simulation;
- multiplayer and cloud-hosted authoritative simulation.

### Acceptance criteria to prove
1. Create, save, close and reload the same world without losing or duplicating entities.
2. Expand the world without changing existing terrain, parcels or buildings.
3. Construct a valid building only when access, land, money, labour and materials are available.
4. Invalid construction reports a precise blocker and consumes no unreserved resources.
5. A business/household responds to jobs, housing, access or service constraints.
6. The leader proposes or performs a useful action within its budget and policy limits; an out-of-authority action is rejected/escalated.
7. Editing a district boundary does not delete, duplicate or reassign unrelated entities; zoning remains independent.
8. Offline catch-up advances the same core economy within a bounded time and preserves invariants.
9. Interrupted save/catch-up recovers to a known-good state.
10. A representative workload runs on the target Android phone with measured memory, frame-time and thermal results; numeric limits are set from the prototype.

## 12. Research risks and unanswered questions

- Exact map projection, tile/cell size, parcel geometry and chunk dimensions.
- District disconnected-region policy and parcel split/assignment rule.
- Built-up adjacency/gap threshold and persistence period for merger.
- Exact era pacing, optional future era and regional historical variations.
- Engine, renderer and editor workflow after target-device prototype.
- Time scale, offline maximum and aggregate approximation error tolerance.
- How many visible individual agents are needed for the desired visual life.
- Economy price/currency scale and debt/insolvency recovery.
- First-slice exact building list and initial resource recipes.
- Whether road/utility/rail networks share graph primitives or separate domain graphs.
- Numeric CPU, memory, frame-time, save-size and thermal budgets.

These remain open; do not silently convert the provisional recommendations into approved product decisions.

## 13. Reference sources

### Engine and Android
1. Godot Engine, **System requirements** — mobile renderer/API and memory requirements. https://docs.godotengine.org/en/stable/about/system_requirements.html
2. Godot Engine, **Exporting for Android** — Android export workflow and toolchain notes. https://docs.godotengine.org/en/latest/tutorials/export/exporting_for_android.html
3. Godot Engine, **Download for Android** — Android editor distribution and device requirements. https://godotengine.org/download/android/
4. Bevy Engine, **Quick Start** — Rust, ECS/data-oriented design and project goals. https://bevy.org/learn/quick-start/
5. Bevy Engine, **Official site/platform overview** — stated Android and iOS support. https://bevy.org/

### Urban morphology, growth and spatial modelling
6. Historic England, **Understanding Place: Historic Area Assessments** — character factors include topography, plot size/shape/use, street pattern, building morphology/materials, open-space enclosure and routes. https://historicengland.org.uk/images-books/publications/understanding-place-historic-area-assessments/heag146-understanding-place-haa/
7. Historic England, **London Historic Character Thesaurus** — historic urban core, burgage plots and mixed-use plot groups. https://historicengland.org.uk/research/methods/characterisation/historic-landscape-characterisation/london-thesaurus/
8. Tan et al. (2015), **A game-theory based agent-cellular model for use in urban growth simulation**. Computers, Environment and Urban Systems 49, 15–29. https://doi.org/10.1016/j.compenvurbsys.2014.09.001
9. **LandSys: an agent-based Cellular Automata model of land use change developed for transportation analysis** (2012). Journal of Transport Geography 25, 35–49. https://doi.org/10.1016/j.jtrangeo.2012.07.006
10. **Cellular automata models for the simulation of real-world urban processes: A review and analysis** (2010). Landscape and Urban Planning 96(2), 108–122. https://doi.org/10.1016/j.landurbplan.2010.03.001
11. **Urban Expansion Simulated by Integrated Cellular Automata and Agent-Based Models; An Example of Tallinn, Estonia** (2021). https://www.mdpi.com/2413-8851/5/4/85

### British historical townscape and buildings
12. Historic England, **Regional Case Studies — Streets for All** — regional townscape differences and Yorkshire/Humber materials and street patterns. https://historicengland.org.uk/advice/caring-for-heritage/streets-for-all/what-you-can-do/englands-regions/
13. Historic England, **Historic Townscape Characterisation: The Lincoln Townscape Assessment** — layered Roman, medieval, Victorian/Edwardian and later urban fabric. https://historicengland.org.uk/research/results/reports/7032/HistoricTownscapeCharacterisationTheLincolnTownscapeAssessmentacasestudy
14. Historic England, **Conserving Georgian and Victorian Terraced Housing** — industrial-era population growth, speculative terraces and housing near workplaces. https://historicengland.org.uk/images-books/publications/conserving-georgian-victorian-terraced-housing/heag277-conserving-georgian-and-victorian-terraced-housing/
15. Historic England, **Textile Mills** — mechanisation and factory production shaped distinctive industrial buildings and landscapes; later adaptive reuse. https://historicengland.org.uk/images-books/publications/iha-textile-mills
16. Historic England, **Building Stones of England** — local geology and stone sources as drivers of regional architectural identity. https://historicengland.org.uk/advice/technical-advice/buildings/building-stones-england/
17. Historic England, **Post-War Council Housing Estates** — estate planning, amenities, housing standards and construction methods. https://historicengland.org.uk/whats-new/in-your-area/midlands/post-war-council-housing-estates/
18. Historic England, **Park Hill, Sheffield** — post-war redevelopment, modernist housing and adaptive reuse. https://historicengland.org.uk/advice/planning/our-planning-services/advisory-service/case-study-park-hill
19. Historic England, **Newark-on-Trent Historic Area Assessment** — surviving medieval market-town street plan and historic centre. https://historicengland.org.uk/research/results/reports/67-2024

### Source-use note
These sources support broad technical and historical principles; they do not establish exact gameplay balance, dates for every region, engine performance on the Galaxy A15, or the correctness of the proposed game architecture. Those require project-specific prototypes and additional primary research. Verify publication/version details when revisiting this dossier.
