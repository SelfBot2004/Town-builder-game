# Engine and Renderer Evaluation — Phase 0

**Status:** IN PROGRESS — evidence review and Godot candidate prototype started; no final engine/renderer selection.
**Last reviewed:** 2026-12-10
**Owner:** Project technical proof gate, issue #1.
**Decision rule:** A candidate is not selected until the same representative prototype is exported, installed, launched and measured on the target Android device.

## Target constraints

- Android-first; development must remain practical from an Android phone because a desktop PC is not part of the available workflow.
- Reference device class: Samsung Galaxy A15 5G, MediaTek Dimensity 6100+, Mali-G57 MC2, 4 GB RAM.
- Visual target: readable stylised isometric/2.5D town; 720p/60fps is an aim to measure, not a promise.
- Simulation must be deterministic and headless-testable; rendering must not own authoritative state.
- Persistent world chunks, parcel/building references, explicit road/utility graphs, safe saves and offline progression are required.
- Prefer open-source/free tooling and avoid mandatory subscriptions.

## Candidate comparison

| Candidate | Strengths for this project | Material risks / costs | Current assessment |
|---|---|---|---|
| Godot 4.7.2 stable | Open-source; integrated 2D/3D; GDScript; Android export; Android editor; headless execution; Compatibility renderer uses OpenGL ES 3 and has a broad fallback path. | Android editor is large; official minimum for native Android editor is 3 GB RAM, leaving little headroom on a 4 GB phone. Mobile renderer needs Vulkan 1.0. Android export/runtime and target performance remain unproven. | **Prototype first.** Best current fit for phone-first iteration, but not selected. |
| Unity 6 | Mature mobile toolchain, large ecosystem, Android support, URP and established profiling. | Editor workflow is desktop-centric; licensing/terms and project footprint need review; likely heavier workflow for a phone-only developer. No target-device comparison yet. | Retain as a comparison candidate only if Godot fails a required capability or measured workload. |
| Defold | Open-source, Android runtime, Lua, profiler, headless build variant, scriptable renderer; 3D meshes/materials are supported despite a 2D focus. | Official editor is desktop-only; less direct fit for a phone-first isometric world editor and large simulation UI. | Viable lightweight alternative; not the first prototype. |
| libGDX | Java/Kotlin ecosystem, Android backend, direct OpenGL ES 2/3 access, code-first control. | Framework rather than integrated game editor; significantly more custom tooling and rendering/UI work. | Fallback if engine overhead or control proves unacceptable and custom tooling becomes justified. |

## Current evidence

- Godot's official release page identifies **4.7.2 stable** as the current maintenance release (18 August 2026): https://github.com/godotengine/godot/releases/tag/4.7.2-stable
- Godot's current system requirements list Android Compatibility renderer support from Android 7.0 / OpenGL ES 3.0, and Forward+/Mobile from Android 9.0 / Vulkan 1.0. The documented minimum Android editor RAM is 3 GB: https://docs.godotengine.org/en/latest/about/system_requirements.html
- Godot's Android export guide states that exporting from the Android editor does not require a separate JDK or Android SDK; desktop export setup uses OpenJDK 17 and Android SDK: https://docs.godotengine.org/en/latest/tutorials/export/exporting_for_android.html
- Godot's official Android editor APK is listed at 656 MB for 4.7.2; install size and practical memory headroom must be checked before treating phone-only authoring as reliable: https://godotengine.org/download/android/
- Android Developers describes Godot as suitable for both 2D and 3D, and Defold as 2D-focused with 3D rendering and native extensions: https://developer.android.com/games/engines/engines-overview
- Unity's Android compatibility documentation lists Vulkan and OpenGL ES support, but this does not establish that Unity's editor workflow is suitable on the target phone: https://docs.unity.com/en-us/engine/6000.7/manual/platform-specific/android/introducing/requirements-and-compatibility
- Defold's official FAQ lists Android runtime support and a desktop editor; its render pipeline documents Android OpenGL ES 3.0 or Vulkan 1.1: https://defold.com/faq/faq/ and https://defold.com/manuals/render/
- libGDX documents Android OpenGL ES 2.0/3.0 support: https://libgdx.com/wiki/graphics/opengl-es-support

These are platform capability references, not performance evidence for this game or device.

## Provisional prototype choice

Use **Godot 4.7.2 stable + GDScript** as the first reproducible candidate. Begin with the Compatibility renderer (OpenGL ES 3) to reduce Vulkan-driver dependency; build an otherwise identical Mobile-renderer variant only after the baseline opens correctly. Keep the engine decision reversible until Android installation, renderer comparison and memory/thermal tests are recorded.

The first prototype is deliberately small:
1. Stylised isometric terrain view at a fixed internal resolution.
2. Stable integer world coordinates, including negative chunk coordinates.
3. Deterministic 16×16 terrain chunks; chunk cache can unload/reload without losing edits.
4. Persistent cell-edit overlays independent of the chunk cache.
5. Stable parcel identifiers and explicit road-node/edge references.
6. Headless deterministic command/tick tests.
7. Versioned JSON save with temporary write, backup rotation and corrupt-primary recovery.
8. A CI smoke-test runner pinned to the exact Godot version.

The current cell-based parcel membership is a harness, not a final geometry decision. Polygon parcel splitting, ownership/easements, district editing and utility graph persistence remain open.

## Required comparison and exit evidence

| Test | Evidence required | Status |
|---|---|---|
| Headless import and smoke tests | Exact Godot version, command, CI run and logs | Added; first run pending |
| Android editor authoring feasibility | Editor installed, project opened, memory/storage observations, touch workflow | NOT RUN |
| Android export | Reproducible APK/AAB export from clean checkout | NOT RUN |
| Target install/launch/pause/resume | Device model/OS, build hash, logs and observed result | NOT RUN |
| Compatibility vs Mobile renderer | Same scene, same resolution/workload, frame-time distribution and crash logs | NOT RUN |
| World/chunk persistence | Chunk-edge, negative-coordinate, unload/reload and save/load assertions | Initial automated harness added; execution pending |
| Save interruption/corruption | Fault injection at each write/rename boundary and recovery result | Initial corrupt-primary backup test added; execution pending |
| Offline catch-up | Deterministic online/offline parity, resumable cursor and clock anomaly tests | NOT IMPLEMENTED |
| Performance/thermal/storage/battery | Named workload, frame-time percentiles, CPU/GPU, peak RAM, temperature, storage and battery | NOT RUN |

## Risks and decision gates

- Do not use the 4 GB device's RAM as if it were all available to the editor or game; Android OS and background apps consume part of it.
- A 656 MB editor APK is a significant install and storage cost. Check the actual installed footprint before recommending it as the user's daily authoring tool.
- The compatibility renderer is the baseline candidate, not a proven fastest renderer. The Mobile renderer may perform better on a supported GPU; benchmark both.
- Do not add a large 3D asset pipeline before the spatial and simulation proof passes.
- If Godot's Android editor is too memory-heavy or touch-hostile, use GitHub-hosted CI/Codespaces for builds and retain Android for review/testing; assess Defold/libGDX before accepting that workflow cost.
- No measured frame-rate, RAM, thermal, battery or export claim is made in this document.

## Decision

**PROVISIONAL:** Godot 4.7.2 + GDScript + Compatibility renderer for the first prototype only.
**FINAL ENGINE SELECTION:** OPEN / BLOCKED on issue #1 until the same project is exported, installed, launched and measured on the target phone.


## Target-device execution procedure
Use [ANDROID_DEVICE_TEST_CHECKLIST.md](ANDROID_DEVICE_TEST_CHECKLIST.md) for the phone-first import, run, APK export/install, renderer comparison and measurement procedure. The checklist is not evidence of execution. The current CI pass is headless Linux only.
