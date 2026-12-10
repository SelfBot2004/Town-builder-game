# Godot Phase 0 candidate prototype

This is a technical proof project, not the game and not an engine lock.

- Candidate version: Godot 4.7.2 stable.
- Script language: GDScript (keeps Android C# export caveats out of the first test).
- Initial renderer: Compatibility / OpenGL ES 3.
- Visual proof: small stylised isometric terrain view.
- Domain proof: deterministic terrain coordinates, disposable chunk cache, persistent cell edits, stable parcel IDs, explicit road-node/edge references, idempotent treasury commands and logical ticks.
- Persistence proof: versioned JSON save, temporary write, backup rotation and backup recovery.

## Open in Godot

Open this folder as a project in Godot 4.7.2. The Android editor can open projects and export Android builds; the official documentation says the Android-editor export path does not require a separately installed JDK or Android SDK. The Android editor itself is a substantial install, so check available storage before installing it.

## Run the smoke tests

From a desktop/CI Godot 4.7.2 executable:

```sh
godot --headless --path prototype/godot --script res://tests/phase0_smoke.gd
```

The same script can be run from the editor's script runner on Android if the editor exposes the project run/debug controls. Record actual device observations separately; a headless CI pass is not a device test.

## Current limits

This prototype does not yet implement polygon parcels, district geometry, utility graphs, a production-grade save format, migration, event journal, offline catch-up, touch navigation, renderer comparison, Android export or performance profiling. The cell-based parcel membership is a temporary geometry harness only. Do not reuse it as the final parcel model without the required split/merge and ownership tests.
