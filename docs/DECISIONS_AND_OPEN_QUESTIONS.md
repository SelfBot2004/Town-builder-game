# Decisions and Open Questions

This document separates confirmed requirements from choices that must not be silently assumed.

## 1. Confirmed decisions

| Topic | Decision |
|---|---|
| Genre | Persistent idle town/city builder and regional simulation |
| Main world | One persistent, expandable world |
| Scale | Larger than a tiny town map, controlled rather than endless/empty |
| Neighbouring settlements | Included; develop independently |
| Settlement merger | Only when continuous built-up areas physically connect; roads alone do not count |
| External movement | Highways and potentially railways connect to outside gateways; travellers enter and leave |
| Offline progress | Town develops while app is closed |
| Grind | Avoid excessive grind and arbitrary waiting |
| Player role | Overall authority; strategic control and intervention |
| Autonomy | Highly independent leaders manage most routine operations |
| Districts | Core feature with geographical boundaries and dedicated selector/editor |
| District actions | Create, name, paint/draw, expand, shrink, merge, split, retype, assign administrators, set policies and inspect statistics |
| District/zoning | Administrative districts and land-use zoning are separate |
| Building content | Broad catalogue across residential, commercial, industrial, agricultural, civic, education, healthcare, emergency, utility, transport, leisure, cultural, public-space, construction and landmark categories |
| History | Multiple eras; historic buildings can remain and be restored |
| Platform | Android-first; modest memory and processing budgets |
| First implementation | Small interconnected vertical slice, then expand |
| Multiplayer | Not currently in scope |
| Project state | Planning/specification only; implementation has not started |

## 2. Open design decisions

### World and geography
- Exact world representation and map projection for the desired visual style and district geometry.
- World dimensions and expansion limits as presented to the player.
- Terrain chunk generation and seamless borders.
- Exact threshold for continuous built-up areas and settlement merger.
- Whether a district can contain disconnected areas or each disconnected area must be separate.
- Which geographical features can guide district boundaries.

### Historical progression
- Era unlocks by time, population, economy, research, milestones or a combination?
- Can the player delay or specialise historical development?
- How do old technologies/buildings remain viable?
- Formal research mechanic or unlocks through economic/social milestones?

### Economy and land
- Currency and price scale.
- Initial tax types/rates and player controls.
- Land values, ownership, rent and purchase calculations.
- Local versus imported/exported trade balance.
- Borrowing/debt rules that avoid unlimited credit and unrecoverable insolvency.
- Individual business accounting versus sector aggregates.

### Governance
- Leader recruitment and selection.
- Number of departments at each settlement size.
- Projects requiring player approval and thresholds.
- Fair measures of competence/performance.
- Succession when a leader leaves.
- Whether administrators can manage multiple districts.
- Handling conflict between player policy and local administrator priorities.

### Time and offline simulation
- In-game time scale relative to real time.
- Maximum offline catch-up interval.
- Which systems can be analytically approximated versus stepped.
- Handling clock changes and very long absences.
- Automatic save/checkpoint frequency.

### Content and scope
- Eras and building families included in first release.
- Building unlock rules.
- Launch-critical transport modes.
- Whether airports, ports, tourism, politics/elections, public opinion, newspapers and property markets are launch or later features.
- Required level of individual citizen detail.
- Default disaster settings.

### Technology and presentation
- Engine and renderer for Android performance, streaming and phone-first development.
- Isometric 2D, 2.5D or full 3D presentation.
- Actual frame-time, memory, asset and simulation budgets after profiling.
- Asset formats and licence standards.
- Final UI navigation model for a complex phone simulation.

## 3. Recommended decision order
1. Engine and Android prototype feasibility.
2. World coordinates, terrain/chunk model and parcel geometry.
3. Stable entity IDs, persistence and simulation time.
4. District geometry and zoning representation.
5. Construction, economy and infrastructure data contracts.
6. Population and governance update cadence.
7. Offline catch-up rules and save recovery.
8. Art direction, asset pipeline and era unlock model.
9. Detailed balance, content scope and optional advanced systems.

Do not lock numeric performance budgets, world dimensions, economic prices or time scales until a prototype or simulation model provides evidence.

## 4. Provisional specification defaults (not engine locks)
| Topic | Default | Still open |
|---|---|---|
| Geography | World coordinates + streamed terrain chunks + persistent parcels + explicit network graphs + district-to-parcel membership | Projection, units, chunk dimensions, parcel tessellation |
| Districts | Whole-parcel assignment by default; explicit parcel split transaction | Geometry algorithm, multipart UX |
| Settlement | Separate identity, built-up footprint, jurisdiction and service catchments | Continuity threshold/width/duration |
| Leadership | Deterministic utility scoring, finite project/proposal slots, hard authority constraints | Numeric weights/thresholds |
| Economy | Separate ledgers, unique transaction IDs, inventory reservations, limited imports | Currency, rates, price curves |
| Time | Shared deterministic online/offline phase order | Time scale and maximum catch-up |
| Persistence | Versioned schema, staged atomic save, backups, resumable cursor | Storage format/checkpoint interval |
| Eras | Overlapping capability/style layers; no forced conversion | Trigger weighting and calendar |
| First slice | One settlement, one district/admin, one executive, aggregate household/labour, one material chain and utility | Content counts and workload |
| UI | Map-first phone interface, contextual inspectors and grouped reports | Visual style/navigation detail |

## 5. Decisions requiring prototype or user approval
Engine/renderer and visual representation; coordinate units/chunk size/parcel geometry/map bounds; district geometry/multipart policy; exact urban continuity rule; time scale/catch-up cap/aggregation limits; save format/atomic commit/backup retention; measured A15 performance budgets; era triggers/starting era; first-slice asset scope. Defaults are guidance, not silently approved numeric choices.
