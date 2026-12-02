---
name: mobile-runtime-verification
description: Run and prove a mobile user journey on a built app, create a project-local mobile verifier, or reconcile a verification map with the running app. Use for runtime checks on Android or iOS that need observable evidence from an emulator, simulator, or physical device.
---

# Mobile Runtime Verification

Tie a claim about user behavior to a specific app build, entry path, and observed result. Use the repository's existing verifier and runtime tools whenever possible.

## Choose the work requested

- **Verify** a scenario. Use the existing feature map or reconstruct the requested path from current routes, tests, and screens. Keep new working notes in scratch and report in the handoff.
- **Set up** a repeatable verifier. When asked to create a repo-local skill or map, use [project-verifier.md](assets/project-verifier.md) and [journey-entry.md](assets/journey-entry.md). Verify at least one mapped path using the generated instructions.
- **Maintain** a verifier. Compare the requested entries with code and run them. Fix confirmed stale instructions or harness behavior within the requested scope. Report product regressions separately in the handoff.

## Select a representative viewport

For a UI run, use a commonly used logical viewport for the target platform and audience as the primary test and screenshot size. Prefer the project's recent device analytics or documented device matrix. When those are unavailable, check recent screen-size distribution for the target market and label web usage data as a proxy when applying it to a native app. Reuse a documented choice while its evidence is current. For layout and copy that may wrap, check a second relevant width and label any compact stress case separately.

Verify the actual test target before capture. Record the device and OS, logical size in dp or points, orientation, and screenshot pixel dimensions. Screen insets and system UI can reduce the usable app area. Use a dedicated emulator or simulator for display overrides and reset them during cleanup.

## Run the journey

1. **Find the target.** Read app build definitions, repo commands, existing test flows, and the map. Establish the app ID, build or revision, target device and OS, supported run command, and test data or role. Use test infrastructure and recorded fixtures for actions that mutate data. Prefer a dedicated target. Drive a given device session serially and avoid disturbing an active session.
2. **Check readiness.** Confirm the intended app is installed or launched on the selected target. Confirm the expected initial screen and prerequisites such as role, permissions, and available data. A booted emulator or a responding development server alone provides only infrastructure readiness.
3. **Follow the user path.** Enter through the route under test and interact through the running app with stable accessibility selectors or the repo's established harness. Use test hooks to prepare fixtures or inspect results where appropriate. Exercise the product action through its real entry point. When the feature map lists several entry paths, name the ones tested and report untested paths separately.
4. **Capture proof.** Save runnable commands or an action trace and the resulting assertion with the target and feature ID. Use a screenshot or recording for visible behavior. For persistence, restart and read back the state. For server-side effects, assert the relevant result through a test service, existing integration assertion, or read-only inspection. Keep per-run artifacts in a stable location outside disposable state.
5. **Explore with seeded input.** After the targeted UI checks, run a bounded pass on an isolated test build with resettable data. Use [Android Monkey](references/android-monkey.md) on Android. On iOS, use the repo's seeded runner or the [XCUITest procedure and template](references/ios-ui-exploration.md) when a UI test target is available. Record the result or the missing prerequisite. Reproduce findings from the same starting state and seed, then turn actionable defects into a targeted check when feasible.
6. **Reset and report.** Release sessions and remove only fixtures or resources created for the run. Confirm the evidence still exists after cleanup. Report each requested path as passed, failed, or blocked with its expected and observed result. Recheck readiness after an unexpected failure. Use the implementation loop for fixes when that work is in scope, and preserve the original assertion on retry.

For a repo-local setup, write actual commands, selectors, prerequisites, and cleanup steps supported by the repository. Seed one primary user journey from observed app behavior. Distinguish paths confirmed by the live run from paths that still require testing. Run the generated procedure once from launch through cleanup and confirm its artifacts survive. Describe any blocked portion with the exact command and missing prerequisite.
