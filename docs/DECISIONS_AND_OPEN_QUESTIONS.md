# Decisions and Open Questions

**Authority:** `PRODUCT_DECISIONS_BASELINE.md` is the source of truth for settled product decisions. `MASTER_REQUIREMENTS_BACKLOG.md` is the source of truth for scope, priority, dependencies and acceptance. This file is only an index of decisions that remain open; it must not restate settled decisions as unresolved.

## Settled decisions

Refer to [Product Decisions Baseline](PRODUCT_DECISIONS_BASELINE.md). In summary: one persistent expandable regional world; autonomous but bounded leadership; player as ultimate authority; parcel-based administrative districts separate from zoning; aggregate households/workforce; causal ledgers and construction; physical settlement merger only through continuous built-up land; historical layers that preserve existing buildings; meaningful bounded offline progress; Android-first; no mandatory ads/energy timers; no multiplayer in current scope.

## Technical decisions awaiting evidence

These are not to be resolved by guesswork. Each must be closed by the corresponding Phase 0 prototype or measured evidence:

| Decision | Current provisional direction | Evidence required |
|---|---|---|
| Engine and renderer | Godot is the first prototype candidate; not selected | Reproducible Android export, runtime, rendering and memory comparison |
| World coordinates and chunks | Stable world coordinates with streamed terrain chunks | Border continuity, persistence and large-coordinate tests |
| Parcel geometry | Persistent parcel entities with stable IDs | Split/merge, ownership, access and save/reload tests |
| District geometry | Whole-parcel assignment by default | Touch-friendly editing, polygon validity and parcel-reference tests |
| Settlement merger | Continuous developed footprint; road alone is insufficient | Measurable continuity rule tested on realistic growth patterns |
| Simulation clock | Deterministic fixed logical ticks | Replay determinism and frame-rate independence |
| Offline catch-up | Bounded, resumable and transaction-safe | Long-absence, interruption, clock anomaly and parity tests |
| Save format | Versioned staged/atomic save with backups | Corruption, interrupted write and migration recovery |
| Android budgets | No numeric budget assumed yet | Measured CPU/GPU, frame time, RAM, thermals, storage and battery on target device |
| Starting era and era transitions | Layered eras; no forced conversion | Content prototype and progression/balance review |

## Later product decisions — not Phase 0 blockers

- Final game title, visual identity and setting flavour.
- Exact launch catalogue size and regional architectural packs.
- Final monetisation and distribution model, while preserving the no-mandatory-ads/no-energy-wall product rule.
- Optional cloud backup/sync and analytics policy; core play must remain offline-capable.
- Exact disaster defaults, politics/elections and optional late-game systems.

These decisions must be made before the relevant release or feature gate, not used to delay the technical proof.

## Decision process

1. State the decision and affected requirement IDs.
2. Record viable options and the costs/risks of each.
3. Define a reproducible prototype or evidence source.
4. Record the selected option, rejected alternatives and migration consequences.
5. Update the baseline, architecture, backlog and issue only where they are affected.
6. Do not mark a decision resolved merely because a preference or recommendation was written down.
