# MonarchSDK

With [Monarch](https://usemonarch.dev), anyone on your team can record a bug in your iOS app and share it as a *replay*: a
video of the app, in sync with a log of its touches, screens, and network requests. MonarchSDK is the framework that
records them. It requires iOS 18.0 or later, and has no third-party dependencies.

**To set it up, follow [Getting started](https://usemonarch.dev/docs) on our site.**

## Add the package

> **Important:** Use MonarchSDK only in builds for testers. Put all the code that uses it, including your upload key, inside
> a compilation condition such as `INTERNAL_BUILD`, `STAGING`, or `TEST_FLIGHT`. You define the name yourself, or use one your
> app already has. With `DEBUG` alone, the recorder is usually missing from TestFlight builds. See
> [Limit Monarch to internal builds](https://usemonarch.dev/docs#limit-monarch-to-internal-builds).

1. In Xcode, choose File > Add Package Dependencies.
2. Paste this address into the search field:

   ```
   https://github.com/monarch-sdk/MonarchSDK
   ```

3. Click Add Package.
4. Add the MonarchSDK library to your app target only, not to extensions or test targets.

## Use it in your app

An *upload key* is required to send replays to your team. A team’s owner or admin creates one in
[Settings › Upload keys](https://usemonarch.dev/settings/upload-keys). To show the recorder, the small floating control that
testers use to start and stop a replay, call `showRecorder()`:

```swift
#if INTERNAL_BUILD
import MonarchSDK

// When your app launches
MonarchSDK.shared.uploadReplays(key: "monarch_…")

// Anywhere you like, such as a debug menu
MonarchSDK.shared.showRecorder()
#endif
```

To let testers say what’s wrong as they record, and read it beside the video, add `NSMicrophoneUsageDescription` to your
app’s Info.plist. It’s optional, and requires iOS 26 or later. See
[Let testers speak while they record](https://usemonarch.dev/docs/recording#let-testers-speak).

The package is included in every build, Release too, and the compilation condition leaves out only your own code. Before you
release your app, [exclude the framework](https://usemonarch.dev/docs#limit-monarch-to-internal-builds).

## Documentation

- [Getting started](https://usemonarch.dev/docs)
- [Recording replays](https://usemonarch.dev/docs/recording)
- [Uploading replays](https://usemonarch.dev/docs/uploads)
- [MonarchSDK reference](https://usemonarch.dev/docs/sdk)
- [Data collection and privacy](https://usemonarch.dev/docs/privacy)
- [Changelog](https://usemonarch.dev/docs/changelog)

Questions? [Contact us](https://usemonarch.dev/contact). Your use of MonarchSDK is subject to the
[Terms of Service](https://usemonarch.dev/terms).
