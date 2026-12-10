# Android Device Test Checklist — Godot Phase 0

**Status:** READY FOR MANUAL TARGET-DEVICE TESTING; no physical-device test has been performed.
**Candidate:** Godot 4.7.2 stable / GDScript / Compatibility renderer.
**Target:** Samsung Galaxy A15 5G class, 4 GB RAM.

## 1. Install the editor

1. Open the official [Godot Android download page](https://godotengine.org/download/android/).
2. Select the Godot 4.7.2 stable Android editor APK. The official download listing showed a 656 MB APK; check the actual download and free storage before installing.
3. Install it and open it once. The official Android editor path does not require you to separately install a JDK or Android SDK to export a normal Android project.
4. If Android reports low storage, the editor is unstable, or the phone becomes unresponsive, stop. Do not keep retrying on a memory-constrained device; record the result and switch to a remote build workflow.

Official references:
- [Godot Android editor download](https://godotengine.org/download/android/)
- [Godot Android export guide](https://docs.godotengine.org/en/4.7/tutorials/export/exporting_for_android.html)
- [Godot system requirements](https://docs.godotengine.org/en/4.7/about/system_requirements.html)

## 2. Download and import this exact project

1. Download the [Phase 0 prototype branch ZIP](https://github.com/SelfBot2004/Town-builder-game/archive/refs/heads/phase0/godot-prototype.zip).
2. Extract it using the phone's file manager.
3. In Godot's project manager, import the folder:
   `Town-builder-game-phase0-godot-prototype/prototype/godot`
4. Select the `project.godot` file if the importer asks for a project file.
5. Wait for the first filesystem scan/import to finish before running the project.

If the Android editor cannot import the project, record the exact message and available RAM/storage. Do not edit or delete project files to work around an unexplained import failure.

## 3. Run the prototype inside Godot

1. Open the imported project.
2. Confirm the main scene is `res://scenes/main.tscn`.
3. Press Run Project.
4. Confirm that the stylised isometric terrain appears and the application remains responsive.
5. Pause the project, return to the editor, run it again, then background the editor briefly and resume.
6. Record any parser errors, rendering glitches, crashes, freezes, heat or abnormal battery drain.

The scene is intentionally simple. It is not a playable town and has no production UI.

## 4. Export a standalone APK

1. In the project, open Project → Export.
2. Add an Android preset if one is not already present.
3. Use a unique package identifier such as `com.selfbot.townbuilder.phase0`.
4. Export a debug APK to a known folder.
5. Install the APK on the same phone and launch it independently of the editor.
6. Confirm cold launch, pause/resume, force-close/relaunch and basic stability.

The project does not contain a committed Android export preset yet. Create the preset in the editor for this proof run; record the exact options and export result before deciding which settings should be committed.

## 5. Record measurements

Do not estimate values. Use Android system information and Godot's available monitors/logs where possible.

| Field | Record |
|---|---|
| Device model / RAM | |
| Android version / build | |
| Godot editor version | |
| Free storage before / after install | |
| Renderer used | Compatibility / Mobile |
| Editor import result | PASS / FAIL + details |
| In-editor run result | PASS / FAIL + details |
| APK export result | PASS / FAIL + details |
| Standalone install / launch | PASS / FAIL + details |
| Pause / resume / relaunch | PASS / FAIL + details |
| Observed frame rate / stutter | Measured value or NOT MEASURED |
| Peak memory / CPU / GPU | Measured value or NOT MEASURED |
| Temperature / thermal throttling | Observation or NOT MEASURED |
| Battery change / test duration | Observation or NOT MEASURED |
| Crash / error logs | Exact message or NONE OBSERVED |

## 6. Renderer comparison

Only after Compatibility works:
1. Duplicate the project folder.
2. Change the duplicate's renderer settings to Godot's Mobile renderer.
3. Import and run the duplicate on the same device under the same conditions.
4. Record startup, stability, frame pacing, memory and heat.
5. Keep the renderer that is supported and stable on the target hardware; do not choose solely by peak FPS.

The renderer comparison is NOT RUN until both variants have been tested on the physical phone.

## 7. Completion rule

A successful editor run is not an APK export. An APK export is not an installation. An installation is not a performance test. Mark each stage independently in the QA register and keep issue #1 open until the full Phase 0 acceptance criteria are evidenced.
