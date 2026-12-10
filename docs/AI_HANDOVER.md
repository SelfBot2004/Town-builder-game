# Live AI Handover — Town Builder Game

Mandatory start gate: read `AGENTS.md`, this file, then `docs/AI_INSTRUCTIONS.md` in full. Refresh actual branch/HEAD, workflow runs, issues and PRs before work.

## Current checkpoint
- Repository: https://github.com/SelfBot2004/Town-builder-game
- Active branch: `development`.
- GitHub default branch: `main`; it remains intentionally untouched. Do not merge, change the default branch or push to main without explicit user approval.
- Audit checkpoint commit: `b6ca32eeefd2a4e7ed3370520198ade7cc0246ba`.
- Previous checkpoint workflow: run 48558255963 (run 39), PASS — https://github.com/SelfBot2004/Town-builder-game/actions/runs/48558255963.
- Audit checkpoint workflow: run 48559363069 (run 40), PASS — https://github.com/SelfBot2004/Town-builder-game/actions/runs/48559363069.
- Run 40 verified both per-commit handover enforcement and the new Markdown/link/requirement-reference checks. This is documentation/process validation only.
- State: PLANNED — documentation/specification only. No gameplay source, gameplay tests, Android project, build or APK exists.
- Canonical task register: `docs/MASTER_REQUIREMENTS_BACKLOG.md`.
- Product defaults: `docs/PRODUCT_DECISIONS_BASELINE.md`.
- Cross-system invariants: `docs/CROSS_SYSTEM_LOGIC_AND_RULES.md`.
- Current blocker: issue #1 OPEN — https://github.com/SelfBot2004/Town-builder-game/issues/1.

## Product direction
One persistent expandable regional world; one starting settlement; neighbouring settlements later; physical merger only through continuous developed land; player ultimate authority; autonomous but bounded leaders; parcel-based districts separate from zoning; aggregate households/workforce; causal economy/construction/utilities/transport; layered history; safe offline progress; Android-first and low-memory.

## First playable boundary
One settlement, nearby expansion area, one external road gateway, limited homes/shops/farm/workshop/civic/service buildings, one material chain plus priced imports, aggregate households/workforce, one capacity-limited utility, one editable district/administrator, one executive, dashboards, safe save/load and bounded offline catch-up. Exclude second settlement/merger, full departments, individual citizen agents, full era progression, rail/tram/airports/ports, elections, major disasters, tourism and property speculation.

## Repository audit findings
- The repository currently contains 20 tracked files, all documentation or GitHub workflow/template files; no game source, test harness, engine project, assets or build pipeline exists.
- `development` is 23 commits ahead of `main` at the audit starting point; no open PR exists. Keep main untouched unless explicitly authorised.
- The only workflow before this checkpoint was the AI handover gate; it did not validate Markdown links or backlog references.
- Found and corrected local documentation links that omitted the `docs/` directory.
- Replaced the stale roadmap phase ordering with the canonical backlog phases.
- Rewrote the decisions index so settled product choices are not presented as open questions.
- Removed an undefined `LAN-003` reference from the system matrix.
- Added CI checks for local Markdown targets, unique backlog IDs and matrix-to-backlog requirement references; PR validation now checks each individual commit.
- Repository has no LICENSE, .gitignore, game project, asset files or release workflow. Do not invent a source/asset licence or engine-specific ignore rules before those choices are made. Choose a licence before accepting external contributions or distributing source/assets.
- Branch listing reports `main` and `development` as unprotected. The branch-protection details endpoint was not accessible to this integration; required status checks were therefore not independently verified.

## Current blocker and next task
Complete issue #1 / backlog FND-001–FND-015: compare engine/renderer options with a reproducible Android prototype; prove world/chunk/parcel/persistence/tick/offline contracts; measure the target device. Godot is the first candidate, not a pre-approved lock. Do not begin broad gameplay implementation before the technical proof gate. After G1 passes, proceed to G2/domain kernel, then the first playable slice in dependency order.

## Verification boundaries
- Previous run 48558255963 (run 39) PASS for the old handover gate only.
- Markdown/link and requirements-reference CI checks: PASS in run 48559363069 (run 40).
- Manual repository inventory and document consistency review performed.
- Gameplay/unit/integration/soak/offline tests: NOT RUN.
- Android project build/export/install and physical-device profiling: NOT RUN.
- Save/load and offline simulation: NOT RUN.
- CI success does not prove design correctness, gameplay or Android runtime.

## Session rules
During active work, check in at least every 10 minutes with concrete task/status, changed files, actual tests, blockers and next action. Commit coherent work with applicable handover/log/QA/matrix records. Never claim background execution after session closure. If two actions yield no new information, change diagnostic approach.


## Evidence refresh checkpoint
- Audit commit b6ca32eeefd2a4e7ed3370520198ade7cc0246ba passed run 48559363069 (run 40): https://github.com/SelfBot2004/Town-builder-game/actions/runs/48559363069.
- QA/handover evidence commit f2d26ccc07e7aa1651cb5839638e9fb6359b2308 passed run 48559489428 (run 41): https://github.com/SelfBot2004/Town-builder-game/actions/runs/48559489428.
- Both runs passed the per-commit handover check and the Markdown/link/requirement-reference checks. They do not validate gameplay or Android runtime.


- Documentation evidence checkpoint: commit 58dfb2496bf5b7adc7f42c4de5b646af88af17a5 passed run 48559601176 (run 42): https://github.com/SelfBot2004/Town-builder-game/actions/runs/48559601176.
