# Town Builder Game

A persistent, autonomous, historically evolving town and regional city-builder. The player is the town's ultimate authority, while a highly independent administration manages day-to-day development. The world grows while the app is closed, neighbouring settlements expand and can physically merge, and the player shapes the region through geographical districts, land-use policy, infrastructure and long-term decisions.

**Status:** Design/specification only. No gameplay implementation or testing has started.

## Documentation
- [Master Game Design](docs/MASTER_GAME_DESIGN.md) — gameplay vision, world, simulation, governance, districts, economy, population, transport and systems.
- [Building Catalogue](docs/BUILDING_CATALOGUE.md) — building families, historical variants, lifecycle and asset metadata.
- [Technical Architecture](docs/TECHNICAL_ARCHITECTURE.md) — system boundaries, data model, scheduling, offline progress, persistence and Android performance.
- [Development Roadmap](docs/DEVELOPMENT_ROADMAP.md) — implementation order and completion gates.
- [Risks and QA](docs/RISKS_AND_QA.md) — failure modes, recovery rules, tests and acceptance criteria.
- [Decisions and Open Questions](docs/DECISIONS_AND_OPEN_QUESTIONS.md) — confirmed requirements and unresolved choices.

## Non-negotiable principles
1. The town functions without constant player input.
2. Leaders act independently within delegated authority; the player remains the ultimate authority.
3. Districts are geographical areas with boundaries, administrators, policies and statistics.
4. Administrative districts and land-use zoning are separate.
5. Settlements merge only when their built-up areas physically connect.
6. Preserve settlement names, historic centres, landmarks and identity after merger.
7. The economy is interconnected: production, labour, materials, trade, services and public finance matter.
8. Residents respond to living conditions, not merely available houses.
9. Construction requires land, funding, labour, materials, access and suitable infrastructure.
10. Roads, utilities and transport have physical capacity and operational constraints.
11. Major systems have failure detection, recovery paths and safeguards against permanent softlocks.
12. Offline progress is meaningful, bounded and safe.
13. Simulation scale is practical on modest Android hardware.
14. Visual detail may scale with distance, but simulation remains coherent.
15. A feature is not complete until tested, documented and verified.

See the linked documents for the full specification.

## Cross-system rules
- [Cross-System Logic and Detailed Rules](docs/CROSS_SYSTEM_LOGIC_AND_RULES.md) — authoritative design rules for simulation, governance, settlements, land, economy, world geography, building lifecycle, offline progression, pacing, UI and first-slice scope.
