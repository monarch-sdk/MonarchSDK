# MonarchSDK

With [Monarch](https://usemonarch.dev), anyone on your team can record a bug in your iOS app. Each recording is called a
*replay*: a video of the app, in sync with a log of its touches, screens, and network requests. MonarchSDK is the
framework that records them, and your team watches and shares them on the Monarch website.

This package contains a prebuilt framework for iOS devices and Simulator. It has no third-party dependencies.

## Requirements

- iOS 18.0 or later
- Internal builds only: the ones your team and testers use. Keep MonarchSDK out of every build you release to the public.

## Add the package

> **Important:** Use MonarchSDK only in builds for testers. Put all the code that uses it, including your upload key, inside
> a compilation condition such as `INTERNAL_BUILD`, `STAGING`, or `TEST_FLIGHT`. You define the name yourself, or use one your
> app already has. With `DEBUG` alone, the recorder is usually missing from TestFlight builds. See
> [Limit Monarch to internal builds](#limit-monarch-to-internal-builds).

1. In Xcode, choose File > Add Package Dependencies.
2. Paste this address into the search field:

   ```
   https://github.com/monarch-sdk/MonarchSDK
   ```

3. Click Add Package.
4. Add the MonarchSDK library to your app target only, not to extensions or test targets.

## Limit Monarch to internal builds

Adding the package includes MonarchSDK in every build configuration, Release too. Follow these steps to keep it out of the
builds you release. If your app already has a compilation condition for testers, use it in place of `INTERNAL_BUILD`.
Neither Xcode nor MonarchSDK defines one for you.

1. In your app target’s build settings, set Excluded Source File Names to `MonarchSDK*` for Release.
2. In Active Compilation Conditions, add `INTERNAL_BUILD` to your internal configurations only.
   The compilation condition alone doesn’t keep the framework out of the app: it leaves out only your own code.
3. Put `import MonarchSDK`, and all code that uses it, inside `#if INTERNAL_BUILD`.
4. Make a separate build for the App Store with Release. A TestFlight build can be submitted to the App Store as it is.

To check a release, archive it, show the app’s package contents, and make sure `MonarchSDK.framework` isn’t in its
Frameworks folder.

If you don’t have a build configuration for internal builds yet, see
[Limit Monarch to internal builds](https://usemonarch.dev/docs#limit-monarch-to-internal-builds) in the docs.

If an app that’s public has to include MonarchSDK, make the recorder and uploads available only to people you know are
your testers.

## Create an upload key

Your app needs an upload key to send replays to your team. A team’s owner or admin creates one on Monarch, in
[Settings › Upload keys](https://usemonarch.dev/settings/upload-keys).

The key is part of your app, so anyone who has a copy of the app can extract it. It can only add replays to your team: it
can’t read, change, or delete them. [Daily limits](https://usemonarch.dev/docs/uploads#limits) cap how much can be uploaded
with it, and you can delete it at any time.

## Enable the recorder

The *recorder* is a small floating control that testers use to start and stop a replay. When your app launches, call
`uploadReplays(key:)` with your key:

```swift
#if INTERNAL_BUILD
import MonarchSDK
#endif

// In application(_:didFinishLaunchingWithOptions:), or your App structure’s initializer:
#if INTERNAL_BUILD
MonarchSDK.shared.uploadReplays(key: "monarch_…")
#endif
```

Then call `showRecorder()` from wherever suits your testers, such as a button in your app’s debug menu:

```swift
#if INTERNAL_BUILD
Button("Record a Replay") {
    MonarchSDK.shared.showRecorder()
}
#endif
```

If there’s nowhere to put a button, testers can shake the device instead. Set `opensRecorderOnShake` to `true` when your
app launches. In Simulator, choose Device > Shake.

Run the app, show the recorder, and tap Record. When you’re done, tap Stop, then Send, and your team can watch the replay
on [Monarch](https://usemonarch.dev). Testers don’t need an account.

## Learn more

- [Getting started](https://usemonarch.dev/docs)
- [Changelog](https://usemonarch.dev/docs/changelog)
- [Data collection and privacy](https://usemonarch.dev/docs/privacy)
- [Contact](https://usemonarch.dev/contact)

Your use of MonarchSDK is subject to the [Terms of Service](https://usemonarch.dev/terms).
