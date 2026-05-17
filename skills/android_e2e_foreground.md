---
name: Android Foreground E2E Testing
description: Run E2E tests in a foreground Android emulator, capturing video, snapshots, and logs using existing scripts.
triggers: ["android e2e", "test android foreground", "android video", "android logs", "foreground test", "/e2e_android_test"]
---
# Skill: Android Foreground E2E Testing

## Objective
Run end-to-end test cases in the Android emulator in the foreground (visible UI) while capturing visual evidence (snapshots and video) and validating application logs, utilizing existing project scripts.

## Prerequisites
- Android SDK, Appium, and emulator dependencies must be properly configured.
- Emulator AVD must be created (e.g., `Pixel_9_API_36`).

## Workflow (Call-by-Reference)

This skill abstracts the complex logic into a globally-available, hookable Linux bash script: `ai_android_e2e_foreground.sh`.

1. **Configuration**:
   Projects can override the default emulator and feature toggles (logs, video, snapshots, etc.) by creating a `scripts/ai_e2e_config.env` file. By default, the script executes all lifecycle phases.

2. **Custom Hooks**:
   Projects can completely override individual lifecycle steps (e.g., `hook_run_e2e`) by creating a `scripts/ai_e2e_hooks.sh` file, enabling the script to seamlessly adapt to different frameworks.

3. **Triggering the Skill**:
   Simply execute the global bash script from the project root:
   ```bash
   bash ~/.gemini/antigravity/knowledge/global-brain/artifacts/core-skills/ai_android_e2e_foreground.sh
   ```
   *(Note: Emulator version can be overridden with `-e "Emulator_Name"`)*

4. **What the script automates (by default)**:
   - **Emulator Check**: Starts the target emulator in the *foreground* (visible window) if no emulator is running.
   - **Media & Log Capture**: Initializes `logcat` capture and starts `screenrecord` in the background.
   - **E2E Execution**: Triggers `scripts/run_e2e_android.sh` to run the actual tests on the visible emulator.
   - **Snapshots**: Takes a final `.png` screenshot and a `.xml` UI hierarchy dump.
   - **Artifact Retrieval**: Safely terminates the screen recording and pulls the `.mp4` video and logs to `test_results/`.
   - **Validation**: Scans the logcat file for exceptions and outputs a summary.

5. **Retrieving the Artifacts**:
   Once the script completes, you can review the generated files in the `test_results/` directory:
   - `e2e_test_evidence_[TIMESTAMP].mp4` (Video recording)
   - `snapshot_[TIMESTAMP].png` (Final screenshot)
   - `current_dump_[TIMESTAMP].xml` (UI dump)
   - `logcat_output_[TIMESTAMP].txt` (Raw logs)
   - `logcat_errors_[TIMESTAMP].txt` (Filtered exceptions, if any)

## Scripts Reference
- **Global Script**: `~/.gemini/antigravity/knowledge/global-brain/artifacts/core-skills/ai_android_e2e_foreground.sh`
- **Config**: `scripts/ai_e2e_config.env` (Project level)
- **Hooks**: `scripts/ai_e2e_hooks.sh` (Project level)
- `scripts/run_e2e_android.sh`: The core Appium/WebdriverIO pipeline invoked by default.

## Constraints
- Foreground testing requires a non-headless environment, which may be interrupted by host OS UI popups.
- Screen recording via ADB has a strict 3-minute limit per file; tests exceeding this duration will only capture the first 3 minutes.
