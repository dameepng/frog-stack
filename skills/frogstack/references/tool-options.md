# Choose a mobile verification tool

Keep the existing runner if it can reach the relevant surface and assert the expected state. Ask whether the scenario needs app internals, system UI, a second device, or physical hardware. Then check the selected tool against the repo's versions and platform targets.

| Surface | Example when there is a gap |
| --- | --- |
| Android Compose UI | Compose UI tests can assert semantics in an instrumented target. Use the existing Android test target for other UI stacks where possible. [Android testing docs](https://developer.android.com/develop/ui/compose/testing) |
| iOS app UI | Use XCTest with XCUIAutomation to interact with the app and assert visible state. [Apple XCUIAutomation docs](https://developer.apple.com/documentation/XCUIAutomation) |
| Flutter app UI | Use `integration_test` for an app-level scenario driven through Flutter. Choose a device-level runner when the scenario must interact with native platform UI. [Flutter integration testing docs](https://docs.flutter.dev/cookbook/testing/integration/introduction) |
| Black-box Android or iOS UI | Consider Maestro for an installed app that exposes usable selectors. Flutter can expose identifiers through semantics. React Native can expose selectors through `testID`. [Maestro CLI](https://docs.maestro.dev/maestro-cli) · [Flutter selectors](https://docs.maestro.dev/get-started/supported-platform/flutter) · [React Native selectors](https://docs.maestro.dev/get-started/supported-platform/react-native) |
| Exploratory device verification | Use an available device control tool or document manual steps. Keep the observed result and relevant evidence. Promote repeatable scenarios to the existing runner when they justify automation. |

## Optional Maestro smoke test

Adapt [smoke.yaml](../assets/maestro/smoke.yaml) for a flow that navigates from one screen to another. Replace `home-open-settings` and `settings-title` with stable identifiers already exposed by the app on the test target. If there is an onboarding or authentication prerequisite, set up the corresponding test fixture first. Install the test build, then run this from the repo root once the flow is saved there as `.maestro/smoke.yaml`.

```sh
maestro --device=DEVICE_ID test -e APP_ID=com.example.app --test-output-dir=mobile-artifacts .maestro/smoke.yaml
```

Use the package name or bundle ID of the installed build. Omit `--device` if only one target is available. Keep `mobile-artifacts/` out of source control if you write evidence there. [Maestro CLI options](https://docs.maestro.dev/maestro-cli/maestro-cli-commands-and-options)
