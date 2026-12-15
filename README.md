# lenge

A native SwiftUI iOS 17+ app. The first implementation step is a **personal,
offline daily habit tracker**: Today, add habits, check/undo today, a Never miss
twice series and a read-only 12-week heatmap per habit. English UI, system font,
system light/dark mode and a fixed **Europe/Berlin** day boundary, even on trips.

Progress is saved atomically in the app's Application Support directory as a
versioned JSON document. No dependencies, account, backend, analytics or sync.
This is **not the complete V1**: Apple sign-in, sync and private challenges remain
planned. Rename/archive/delete and reminders are not part of this step.
Deleting the app removes the local tracker; no in-app restore/export yet.
Product decisions and the remaining V1 plan live in [docs/](docs/README.md).
The legacy repositories are read-only.

## Run (Mac with Xcode)

Open `ios/Lenge.xcodeproj`, select **Lenge** and an iPhone Simulator, then Run.
For a physical device, select your own signing team first.

```sh
xcodebuild -project ios/Lenge.xcodeproj -scheme Lenge -configuration Debug \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath .build/ios \
  CODE_SIGNING_ALLOWED=NO build
```

For the workspace's warm Simulator, run `./.wieland/setup`, then:

```sh
UDID=$(cat ~/.wieland-warm-simulator)
xcodebuild -project ios/Lenge.xcodeproj -scheme Lenge -configuration Debug \
  -destination "platform=iOS Simulator,id=$UDID" -derivedDataPath .build/ios \
  CODE_SIGNING_ALLOWED=NO build
xcrun simctl install "$UDID" .build/ios/Build/Products/Debug-iphonesimulator/Lenge.app
xcrun simctl launch "$UDID" com.micamaus.lenge
```

Use a booted iPhone Simulator's UDID if the warm-device file is absent.

## App icon

The selected **Origin · Long Shoulder (round 37 · 09)** is saved in
[design favorites](docs/design/favorites/README.md) and wired into the iOS target
as `Assets.xcassets/AppIcon.appiconset` for Debug and Release. Its 1024px RGB PNG
has no alpha channel or baked-in corner mask; iOS handles scaling and masking.
After installing on Simulator/iPhone, check the Home Screen icon in standard,
dark and tinted appearances. Native visual verification is still pending.

## Verify

`swift test` runs the same Foundation/Observation core used by the app (Swift
5.9+). On Linux with Docker: `docker run --rm -v "$PWD:/workspace" -w /workspace
swift:6.0-noble swift test`. CI runs core tests and an iOS Simulator build on macOS.
Linux tests **do not** establish that the SwiftUI app builds or looks correct.

Before accepting on Mac/iPhone:
- Add two habits; check, undo and re-check independently. Force-quit and relaunch
  offline: names and checks must persist. Try an empty/overlong name and Cancel.
- Open each history: today is open/done, earlier due days missed/done; future and
  pre-creation cells not due. A single miss preserves the series without adding
  a success; two closed misses reset it. Today is not a miss before midnight.
- Cross Berlin midnight with Today/detail/add sheet open and after backgrounding.
  A stale pre-midnight tap must not edit yesterday or accidentally check today.
- Check system light/dark, narrow portrait/landscape, largest Dynamic Type,
  VoiceOver (separate check and history actions, dated heatmap cells) and Reduce
  Motion. Confirm errors never claim unsaved changes were saved.
