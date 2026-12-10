

## 2026-12-10 — Phase 0 Godot candidate prototype started
- Refreshed the mandatory handover files, active branch, HEAD, issue/PR state, recursive tree and latest workflow runs before repository work.
- Started isolated branch `phase0/godot-prototype` from development HEAD `88259b8beb4627e3d17042b3a6ff832863931c57`; main remains untouched.
- Added a Godot 4.7.2 GDScript candidate project with a small isometric scene, deterministic integer-coordinate terrain, disposable chunk cache, persistent cell edits, stable parcel IDs, explicit road graph references, idempotent treasury command IDs, logical ticks and versioned backup save/recovery code.
- Added headless smoke tests for negative chunk coordinates, deterministic terrain, edit persistence across chunk unload/reload, parcel/road reference validation, command idempotency, tick progression, save round-trip and corrupt-primary backup recovery.
- Added a pinned-version GitHub Actions headless smoke-test workflow and the engine evaluation dossier. Godot remains provisional; no engine lock has been made.
- External evidence reviewed: Godot 4.7.2 stable release; current Android renderer/editor requirements and Android export instructions; Android Developers engine overview; Unity Android compatibility; Defold platform/render documentation; libGDX OpenGL ES documentation. See `docs/ENGINE_EVALUATION.md`.
- Automated smoke tests: ADDED, NOT YET EXECUTED at checkpoint creation. CI result pending.
- Android export/install, phone editor workflow, renderer comparison, physical-device profiling, polygon parcel geometry, event journal and offline catch-up: NOT RUN / NOT IMPLEMENTED.
- Known prototype limitation: parcels are represented by explicit cell membership only to exercise stable IDs and references; this is not the final geometry model.
