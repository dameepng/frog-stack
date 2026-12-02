# Exploratory Android UI checks with Monkey

Use Monkey to explore unexpected taps, gestures, and navigation after verifying the requested user journey. Run it on a dedicated Android emulator or test device with a resettable fixture and test services. Confirm the app package, selected serial, logical viewport, and initial fixture. Random input can submit real app actions, so use only synthetic or approved disposable data.

Use the repo's established Monkey command when it exists. Otherwise start with a fixed seed, a short event budget, and a delay between events. This command disables system-key events for emulators that lack physical keys. Package filtering limits which activities Monkey can launch. Keep the default behavior of stopping on crashes and hangs. [Android Monkey command reference](https://developer.android.com/studio/test/other-testing-tools/monkey)

```sh
device_serial=emulator-5556
app_id=com.example.app
artifact_dir=./mobile-artifacts/monkey-12345
mkdir -p "$artifact_dir"
started=$(adb -s "$device_serial" shell "date '+%m-%d %H:%M:%S.000'" | tr -d '\r')
monkey_status=0
adb -s "$device_serial" shell monkey -p "$app_id" -s 12345 --throttle 100 --pct-syskeys 0 -v 200 \
  > "$artifact_dir/monkey.log" 2>&1 || monkey_status=$?
printf '%s\n' "$monkey_status" > "$artifact_dir/exit-status.txt"
adb -s "$device_serial" logcat -d -b crash -b system -b main -v threadtime -T "$started" \
  > "$artifact_dir/logcat.txt"
```

Check the Monkey summary for completion, crashes, and application-not-responding errors. Correlate failures with the tested package and the captured log window. Keep the seed, count, throttle, build, device configuration, and starting fixture with the evidence. Repeat a failure with the same settings before simplifying it into a deterministic reproduction. Report the Monkey pass separately from feature assertions and record findings or blockers in the handoff.
