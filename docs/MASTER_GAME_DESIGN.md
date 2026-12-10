# Master Game Design

**Status:** Design specification; not implemented.  
**Genre:** Persistent idle town / city / regional simulation.  
**Platform:** Android-first.  
**Core promise:** Build and guide one evolving town and its surrounding region. The world continues while the player is away, with an autonomous administration handling ordinary operations.

## 1. Core experience

The game centres on one persistent, expandable world. It begins with a small settlement and can grow into a substantial town or city surrounded by countryside and other settlements. The map should feel large enough for highways, industrial areas, villages, regional travel and organic urban expansion, but should not become endless or empty.

The player is the overall authority. They decide the broad direction of the region, shape districts and land-use policy, set budgets and priorities, appoint or dismiss leaders, approve exceptional decisions and intervene when necessary. They are not expected to manually place every building, assign every worker or resolve every routine problem.

The town must run itself. Its leaders independently identify needs, propose and execute appropriate projects within delegated authority, coordinate departments and report meaningful outcomes. The player can inspect what happened while away and change direction.

Progress should be satisfying without excessive grind. Waiting should arise from meaningful constraints—construction capacity, materials, funding, labour, infrastructure and demand—not arbitrary timers designed to frustrate the player.

## 2. World structure and scale

The world includes:
- One principal settlement and surrounding countryside.
- Neighbouring villages and towns that grow independently.
- Undeveloped land, farmland, forests, hills, rivers, lakes and natural features.
- Residential, commercial, industrial, civic and specialist areas.
- Connected roads, regional highways and optional railways.
- External gateways through which travellers, freight and services enter and leave.

The world expands in a controlled manner. New terrain is revealed or generated when expansion requires it. Existing terrain, roads, buildings, landmarks and settlement history must never be regenerated or silently displaced. Avoid vast amounts of empty land with no purpose.

### 2.1 Multi-scale simulation
1. **Local/nearby:** individual buildings, residents, important vehicles, construction sites and visible services.
2. **Regional:** aggregated neighbourhoods, distant districts, neighbouring settlements, employment, traffic flows and service demand.
3. **External world:** abstract destinations, traveller origins, trade partners and gateway traffic.

Distance reduces simulation detail, not simulation validity. Distant places can be simulated statistically and become more detailed when approached or inspected.

### 2.2 Settlements and organic merging

Neighbouring settlements develop independently, with their own names, centres, identity, economy and history. A merger occurs only when continuous built-up areas physically connect through developed land. A road passing between two places is not sufficient.

After merger, preserve original names, historic identities, centres, landmarks, records and reputations. The joined area can operate as one continuous urban region, with coordinated services, transport, utilities and planning. Do not erase the history of formerly separate places.

## 3. Historical development and architecture

Potential eras:
1. **Early settlement:** timber and stone cottages, dirt tracks, farms, workshops and local markets.
2. **Medieval:** timber-framed and stone buildings, markets, churches, mills and civic structures.
3. **Industrial / Victorian:** brick terraces, factories, steelworks, warehouses, railways, dense streets and civic buildings.
4. **Early modern:** paved roads, terraced and semi-detached housing, schools, shops, buses and public utilities.
5. **Contemporary:** suburbs, apartments, commercial centres, logistics, motorways and modern utilities.
6. **Modern / future:** high-density towers, advanced transport and contemporary civic landmarks.

Era changes affect construction methods, materials, architecture, transport, economic activity and infrastructure. They must not force every older building to be demolished. Historic structures can remain, be restored, renovated, repurposed or protected. The town should show layers of history, not replace itself at every era transition.

Buildings need regional, wealth and material variation. A poor district, prosperous suburb, industrial quarter and historic centre should not all use identical assets.

## 4. Player authority and autonomous government

The player is the ultimate authority. The chosen model is **highly independent autonomy**: the administration performs most ordinary management without approval for every small action.

### 4.1 Governance hierarchy
1. Player — overall authority, strategy and intervention.
2. Central town administration — coordinates the town and arbitrates conflicts.
3. Department leaders — oversee specialist functions.
4. District administrators — manage local geographical areas.
5. Operational services and construction organisations — perform work.

Potential department roles:
- Town administrator / chief executive.
- Finance and treasury.
- Planning and construction.
- Transport and mobility.
- Economy, employment and commerce.
- Infrastructure and utilities.
- Environment and land management.
- Public services and community wellbeing.
- Emergency management and operational command.

Roles may be combined in small settlements and separated as the town grows.

### 4.2 Leader behaviour

Leaders have competence, experience, personality, management style, priorities and performance history. Personality influences priorities and working style, not arbitrary sabotage. The player can recruit, appoint, dismiss, reassign or replace leaders; retirement and succession may be added.

Decision cycle:

**Observe → identify need/opportunity → formulate proposal → assess cost, land, demand, labour, materials and infrastructure → check policies and authority → execute or request approval → monitor → report.**

Leaders monitor their remit, identify problems, propose practical projects with reasons/costs/benefits/dependencies, coordinate shared infrastructure, manage authorised budgets, avoid duplicate projects and endless restarts, adapt to changed conditions and report delays or failures.

### 4.3 Delegation and safeguards

Use delegated budgets and authority thresholds. Leaders cannot spend beyond authorised limits, ignore town-wide policy or make decisions reserved for the player. Routine maintenance and modest local projects can be delegated. Large, expensive, irreversible or region-shaping projects may require approval under configurable thresholds.

Central administration arbitrates conflicting proposals and prevents incompatible plans. Failed projects need recovery procedures. Significant decisions are recorded in a readable log. The player can intervene, pause, cancel, redirect or take direct control.

## 5. Districts and land-use planning

Districts are a core geographical management feature, not merely menu categories.

### 5.1 District mode and boundaries

A dedicated District Mode lets the player:
- Paint/select map land to create a district.
- Draw and edit district outlines.
- Use roads or geographical features as boundary guides.
- Name and rename districts.
- Change district type and identity.
- Expand or shrink boundaries.
- Merge or split districts.
- Assign or replace administrators.
- Set budgets, policies and development priorities.
- Inspect population, employment, services, buildings, infrastructure and finances.
- Toggle coloured overlays and district labels.

Boundaries should follow geography and readable map shapes rather than rigid square grids. The implementation must decide how to handle disconnected pieces of one district. Each land parcel should have one primary administrative district. A building is assigned by a stable parcel/anchor rule; boundary edits must not destroy buildings or their history.

### 5.2 Administrative districts versus zoning

These are separate systems:
- **Administrative district:** who manages an area, its local budget, reporting and priorities.
- **Land-use zoning:** what may be built on individual parcels or areas.

A residential district can contain a commercial high street, school, park and small workshop. Zoning is not dictated solely by the district label.

Initial district identities:
- Residential
- Commercial
- Industrial
- Agricultural
- Downtown / town centre
- Mixed-use
- Historic / heritage
- Civic / administrative
- Education
- Healthcare
- Transport / logistics
- Leisure / entertainment
- Parks / recreation
- Custom names and categories

### 5.3 Policies and statistics

Policies may cover preferred/allowed/restricted/prohibited land uses, density, building height, architecture, heritage, green space, environmental standards, traffic, parking, freight, public transport, development priorities and service provision.

Town-wide rules take precedence over district rules. District rules take precedence over ordinary parcel preferences, subject to legal and technical constraints. Leaders can recommend changes but cannot override player authority.

Each district has a name, type, boundary, administrator, policies, budget, priorities, population, employment, service coverage, infrastructure status, local reputation and development statistics.

## 6. Land, ownership and development

Land may be public, privately owned, undeveloped, agricultural, protected, reserved for infrastructure or otherwise restricted. The town may acquire land through purchase or negotiation. Compulsory acquisition is a possible later mechanic.

Development considers parcel availability and ownership, zoning, terrain/slope/flood risk/environmental constraints, road access and utility connections, funding, materials, labour, contractor capacity, demand and heritage. Automated systems must not build over occupied structures, block essential corridors or create impossible access without a valid redevelopment process.

## 7. Economy and supply chains

The economy is interconnected, not a simple passive money generator.

Sectors include agriculture, extraction, manufacturing, construction, retail, hospitality, logistics, professional services, public services, transport, energy and utilities.

Supply chains: farms and mines provide inputs; factories process them; warehouses store and distribute goods; shops sell goods and services; construction firms consume materials, labour and equipment; transport moves inputs and outputs. Support imports/exports where local production is insufficient or surplus. Shortages affect prices, production and project schedules.

Public finance includes taxation, fees, expenditure, construction, maintenance, service operation, investment, borrowing/debt and reserves. Businesses have revenue, costs, staffing and may open, expand, shrink or close. Residents have different incomes and affordability constraints.

Include changing demand, business failure, recessions and recovery. Prevent permanent insolvency traps through spending controls, restructuring and recovery options.

## 8. Population and households

Residents are more than a population counter. Simulated attributes, at appropriate detail, include age group, household composition, employment, income, education, skills, housing type/quality/affordability, access to services, safety, environment, wellbeing and travel needs/preferences.

Population changes through births, deaths, ageing, household formation, migration, immigration and emigration. Residents decide whether to move in, remain or leave based on housing, employment, affordability, services, safety, transport, entertainment, environment and quality of life. Available houses alone must not guarantee growth. Vacancy and decline are possible and should be recoverable.

## 9. Construction and building lifecycle

Buildings follow a lifecycle:
1. Land acquisition/preparation, clearance where valid, surveys and utility planning.
2. Construction using labour, materials, funding, access and contractor capacity.
3. Occupation or business opening.
4. Operation: housing, services, production or other function.
5. Maintenance and repair.
6. Renovation, extension or upgrade.
7. Vacancy, closure or abandonment.
8. Repurposing, redevelopment, demolition, restoration or replacement.

A vacant shop might become housing; an old industrial building might be restored or repurposed. Protected historic buildings require safeguards. Not every building automatically levels up: investment, demand, services, occupant needs and economic conditions determine change.

## 10. Utilities and infrastructure

Interconnected, capacity-limited networks:
- Electricity generation and distribution.
- Water supply, storage, pumping and treatment.
- Sewage and wastewater collection and treatment.
- Waste collection, transfer, recycling and disposal.
- Telecommunications and data infrastructure.
- Heating/fuel systems where appropriate.
- Roads, bridges, maintenance and drainage.

Each network has capacity, demand, coverage, operating cost, maintenance and failure states. New development is constrained by inadequate infrastructure. Shortages and outages are visible and affect residents/businesses. Leaders plan upgrades before critical overload.

## 11. Transport and regional movement

Road hierarchy:
- Footpaths and pedestrian links.
- Local/residential streets.
- Collector roads.
- Arterial roads.
- Highways/motorways.
- Industrial and service roads.

Modes may include walking, private cars, buses, trucks, deliveries, taxis, trains, trams and regional freight. Bus stops, stations, depots, interchanges, car parks, park-and-ride and freight facilities can be developed. Rail is a potential major system, not mandatory for the first prototype.

Highways and railways connect to external gateways. Travellers enter and leave through valid connections; they must not simply spawn inside town. Travellers include residents, commuters, visitors, freight operators and through-traffic. Traffic responds to congestion, travel time, access and services. Avoid routing every journey through one central road. Distant traffic is aggregated.

## 12. Environment, public services and emergencies

Environment includes air/noise pollution, water quality, contaminated land, green space, flood risk, weather and habitats. Conditions affect health, property desirability, business activity and development. Industrial growth offers employment and tax revenue but imposes environmental costs.

Public and emergency services include police, fire/rescue, ambulance/healthcare, disaster coordination and civil protection. Events may include fire, flood, severe weather, infrastructure failure, industrial accident and public-health emergency. Frequency/severity are configurable, including a peaceful sandbox option. Emergency leaders independently allocate resources and coordinate response.

## 13. Idle and offline progression

The world advances while the app is closed. Offline progress covers supported construction, business operations, population changes, leadership decisions, maintenance, finances, trade and aggregated traffic/environment.

On return, calculate elapsed time and catch up using bounded simulation steps or analytical/aggregated calculations, not replaying every rendered frame. Validate elapsed time; handle clock rollback, implausibly long absences, interrupted catch-up and device time changes. Bound catch-up to prevent runaway growth, unlimited wealth or impossible queues. Preserve reproducible outcomes where practical. Save catch-up checkpoints safely and provide a concise report of important events and decisions.

Analytical approximations must respect causal constraints: production cannot exceed inputs/storage; population cannot exceed suitable housing/jobs/desirability; construction cannot complete without materials and labour.

## 14. User interface and information

Phone-readable interface with:
- Main town/world view, zoom and navigation.
- District Mode and geographical boundary editing.
- Building and parcel inspection.
- Department/leader management and decision logs.
- Budget, economy and supply-chain summaries.
- Population, housing, employment and service coverage.
- Infrastructure/network overlays.
- Construction/project status.
- Searchable building catalogue/encyclopedia.
- Concise offline-return report.

Prefer readable information and meaningful alerts over constant notifications. Explain why a problem exists and which leader/system is responsible.

## 15. Scope discipline

The long-term vision is broad, but the first playable simulation must be a small interconnected vertical slice. Do not implement every building, person, transport mode or era at once. Build core data and simulation rules so content can expand without rewriting systems.

Multiplayer is not currently in scope. Advanced politics/elections, tourism, media, property markets, airports/ports and highly detailed individual citizens are candidates for later consideration, not launch assumptions.

## 16. Normative cross-system clarifications
See [CROSS_SYSTEM_LOGIC_AND_RULES.md](CROSS_SYSTEM_LOGIC_AND_RULES.md) for detailed rules. Mandatory distinctions: settlement identity, built-up footprint, administrative jurisdiction and service catchments are separate persistent concepts. Physical merger never merges governments automatically. District edits snap to whole parcels by default; subdivision is explicit. Demand alone never triggers construction; leaders forecast ownership, access, labour, materials, utilities, finance and recurring costs. Era changes unlock capabilities/styles but never mass-convert historic buildings. First slice uses simplified but real contracts for one district/admin, one executive, aggregate households/workforce, one material chain, one utility and bounded offline progression.
