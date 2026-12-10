# Town Builder Game

A persistent, autonomous, historically evolving town and regional city-builder. The player is the town's ultimate authority, while a highly independent administration manages day-to-day development. The world grows while the app is closed, neighbouring settlements expand and can physically merge, and the player shapes the region through geographical districts, land-use policy, infrastructure and long-term decisions.

**Status:** Design/specification only. No gameplay implementation, automated gameplay tests or Android build have been created.

## Project status and branch policy

- Active work is on `development`.
- GitHub's default branch is currently `main`; it is intentionally not the active development line.
- Do not merge, change the default branch or push to `main` without explicit user approval.
- Current delivery blocker: [Issue #1 — Phase 0 technical proof](https://github.com/SelfBot2004/Town-builder-game/issues/1).

## Documentation

- [Master Game Design](docs/MASTER_GAME_DESIGN.md)
- [Master Requirements Backlog](docs/MASTER_REQUIREMENTS_BACKLOG.md) — canonical IDs, priorities, dependencies, acceptance criteria and delivery gates.
- [Product Decisions Baseline](docs/PRODUCT_DECISIONS_BASELINE.md) — settled gameplay defaults and deliberately deferred technical decisions.
- [Building Catalogue](docs/BUILDING_CATALOGUE.md)
- [Technical Architecture](docs/TECHNICAL_ARCHITECTURE.md)
- [Cross-System Logic and Detailed Rules](docs/CROSS_SYSTEM_LOGIC_AND_RULES.md)
- [Research Foundation](docs/RESEARCH_FOUNDATION.md) — sourced technical and historical research; recommendations still require project-specific validation.
- [Development Roadmap](docs/DEVELOPMENT_ROADMAP.md)
- [Risks and QA](docs/RISKS_AND_QA.md)
- [QA Test Register](docs/QA_TEST_REGISTER.md)
- [System Completion Matrix](docs/SYSTEM_COMPLETION_MATRIX.md)
- [Decisions and Open Questions](docs/DECISIONS_AND_OPEN_QUESTIONS.md)
- [Repository Audit](docs/REPOSITORY_AUDIT.md)

## Non-negotiable principles

1. The town functions without constant player input.
2. Leaders act independently within delegated authority; the player remains ultimate authority.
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

The requirements backlog is the task source of truth. The product decisions baseline resolves gameplay defaults; prototype-dependent engineering choices remain evidence-led.
