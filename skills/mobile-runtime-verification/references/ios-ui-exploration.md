# Exploratory iOS UI checks with XCUITest

Use the repo's existing seeded UI runner when available. Otherwise add [SeededUIExplorationTests.swift](../assets/ios/SeededUIExplorationTests.swift) to its Xcode UI test target when test setup is in scope. The example uses Apple's APIs and generates a small, repeatable sequence of taps and swipes. [Apple XCUIAutomation documentation](https://developer.apple.com/documentation/XCUIAutomation)

Run on a dedicated iOS Simulator or approved test device with a representative viewport. Launch the test build with approved fixture data and test services. Set up login, initial screen, and any permission prompts through the project's established test setup. The sample starts at the app's default launched state. Adapt that setup to reach the intended surface before exploring.

Set the project scheme, simulator UDID, UI test target name, and a new result bundle path in this command. Run it from the repo's Xcode project directory. For a workspace, add the repo's `-workspace` argument. [Apple xcodebuild test reference](https://developer.apple.com/library/archive/technotes/tn2339/_index.html)

```sh
xcodebuild test -scheme "$app_scheme" -destination "platform=iOS Simulator,id=$simulator_id" \
  -only-testing:"$ui_test_target/SeededUIExplorationTests/testAppSurvivesSeededInput" \
  -parallel-testing-enabled NO -resultBundlePath "$result_bundle"
```

Save the `.xcresult` bundle, seed, event count, build, simulator and OS, viewport, and starting fixture. Read the activity trace for the action immediately preceding a failure. The sample checks that the app is running in the foreground after each action. For an interaction that is expected to open another app or a system surface, adapt the expected state using the repo's test conventions. Restore the same fixture, viewport, and timing when rerunning the sequence. If a failure recurs, reduce it to a targeted test and preserve the original trace. Report when an iOS build, runner, or safe fixture is unavailable.
