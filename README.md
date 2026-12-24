# MonarchSDK

With [Monarch](https://usemonarch.dev), anyone on your team can record a bug in your iOS app. Each recording is called a
*replay*: a video of the app, in sync with a log of its touches, screens, and network requests. MonarchSDK is the
framework that records them, and your team watches and shares them on the Monarch website.

This package contains a prebuilt framework for iOS devices and Simulator. It has no third-party dependencies.

## Requirements

- iOS 18.0 or later
- Internal builds only: the ones your team and testers use. Keep MonarchSDK out of every build you release to the public.

## Add the package

1. In Xcode, choose File > Add Package Dependencies.
2. Enter `https://github.com/monarch-sdk/MonarchSDK` in the search field.
3. Set Dependency Rule to Up to Next Minor Version, then click Add Package. MonarchSDK is still at 0.x,
   so this gets you fixes without moving you to a new minor version.
4. Add the MonarchSDK library to your app target only, not to extensions or test targets.

## Limit Monarch to internal builds

Adding the package includes MonarchSDK in every build configuration, Release too. To keep it out of the builds you
release:

1. In your app target’s build settings, set Excluded Source File Names to `MonarchSDK*` for Release.
2. In Active Compilation Conditions, add `INTERNAL_BUILD` to your internal configurations only.
   The compilation condition alone doesn’t keep the framework out of the app: it leaves out only your own code.
3. Put `import MonarchSDK`, and all code that uses it, inside `#if INTERNAL_BUILD`.

To check a release, archive it, show the app’s package contents, and make sure `MonarchSDK.framework` isn’t in its
Frameworks folder.

If you don’t have a build configuration for internal builds yet, see
[Limit Monarch to internal builds](https://usemonarch.dev/docs#limit-monarch-to-internal-builds) in the docs.

## Enable the recorder

The *recorder* is a small floating control that testers use to start and stop a replay. To show it when someone shakes the
device, set `opensRecorderOnShake` to `true` when your app launches:

```swift
#if INTERNAL_BUILD
import MonarchSDK
#endif

// In application(_:didFinishLaunchingWithOptions:), or your App structure’s initializer:
#if INTERNAL_BUILD
MonarchSDK.shared.opensRecorderOnShake = true
#endif
```

Then run the app, shake the device, and tap Record. In Simulator, choose Device > Shake. When you’re done, tap Stop, then
Sign In to Upload, so your team can watch the replay on Monarch.

## Learn more

- [Getting started](https://usemonarch.dev/docs)
- [Changelog](https://usemonarch.dev/docs/changelog)
- [Data collection and privacy](https://usemonarch.dev/docs/privacy)
- [Contact](https://usemonarch.dev/contact)

Your use of MonarchSDK is subject to the [Terms of Service](https://usemonarch.dev/terms).
