---
name: Testing & Quality Assurance
description: Automated verification using TDD, E2E frameworks, and Android automation fallbacks.
triggers: ["test", "tdd", "qa", "verification", "android", "playwright"]
---
# Skill: Testing & Quality Assurance

## Objective
Automate the verification of application flows and logic using TDD and E2E frameworks.

## Workflow
Follow the **Red-Green-Refactor** cycle defined in the [Testing Strategy Rule](../rules/testing_strategy.md) — that file is the single source of truth for the RGR process.

1. **Setup**: Initialize environment (dev server, emulator, or test runner).
2. **Red**: Create a failing test case (Unit or Integration).
3. **Green**: Implement minimal code to pass the test.
4. **Refactor**: Optimize code while maintaining Green state.
5. **Document**: Create an independent **Plain Language Test Case** file in `test_docs/` as per the [Test Documentation Rule](../rules/test_documentation.md).
6. **E2E Validation**: Run high-level flow tests for visual and flow verification.

## Tools
- `browser`: Interacting with web pages.
- `run_command`: Executing test runners (e.g., `npm test`, `adb shell`).
- `view_file`: Reviewing test logs and screenshots.

---

## Android Automation (Coordinate-Based Fallback)

When Playwright's web-first locators cannot reach elements inside a native Android WebView, use coordinate-based ADB interaction as a fallback. Referenced by the [Playwright Rule](../rules/playwright.md).

### Prerequisites
- Device/emulator connected and verified via `adb devices`.
- Know the target screen resolution (e.g., `1080x2424`). Obtain via `adb shell wm size`.

### Workflow
1. **Capture a reference screenshot** to identify element positions:
   ```bash
   adb shell screencap -p /sdcard/screen.png && adb pull /sdcard/screen.png ./screen.png
   ```
2. **Calculate coordinates** as a percentage of screen width/height to stay resolution-agnostic:
   ```bash
   # Example: tap at 50% x, 70% y on a 1080x2424 screen
   adb shell input tap 540 1697
   ```
3. **Scroll** using swipe gestures:
   ```bash
   # Swipe up (scroll down) from 50%,70% to 50%,30%
   adb shell input swipe 540 1697 540 727 500
   ```
4. **Wait for UI** to settle between interactions:
   ```bash
   sleep 1  # or use a polling loop checking for expected element
   ```
5. **Record video** of the interaction for evidence:
   ```bash
   adb shell screenrecord /sdcard/test.mp4 &
   # ... run test steps ...
   adb pull /sdcard/test.mp4 ./artifacts/test.mp4
   ```

### Constraints
- Prefer Playwright web-first locators (see [Playwright Rule](../rules/playwright.md)) over coordinate-based approaches.
- Coordinates must be recalibrated when the target device resolution changes.
- Scripts using coordinates must define `SCREEN_WIDTH` and `SCREEN_HEIGHT` as variables, never as magic numbers.
