# Cynopta iOS SDK Distribution

Official binary distribution repository for the **Cynopta iOS SDK** (version 1.0.34, build 35).

**Requirements:** iOS 12.0 or later, Xcode 26.4 or later.

Flutter and React Native apps don't need this repository directly: the
[`cynopta_flutter`](https://github.com/Cynopta/cynopta-flutter) plugin pulls it in through Swift Package Manager, and
[`@cynopta/react-native`](https://github.com/Cynopta/cynopta-react-native) downloads this repository's CocoaPods zip
at `pod install`. Use a plugin release whose README covers iOS; its install section names the first one.

---

## 1. Quick Integration

### Step 1: Add the Package

**Swift Package Manager (recommended).** In Xcode, choose **File → Add Package Dependencies…**, enter
`https://github.com/Cynopta/ios-sdk-dist`, pick **Exact Version** `1.0.34`, and add the **Cynopta** product to
your app target.

*(Or in a `Package.swift`):*
```swift
dependencies: [
    .package(url: "https://github.com/Cynopta/ios-sdk-dist", exact: "1.0.34")
],
targets: [
    .target(
        name: "YourApp",
        dependencies: [.product(name: "Cynopta", package: "ios-sdk-dist")]
    )
]
```

**CocoaPods.** The SDK isn't on CocoaPods trunk; add it by URL in your `Podfile`:
```ruby
pod 'Cynopta', :podspec => 'https://raw.githubusercontent.com/Cynopta/ios-sdk-dist/1.0.34/Cynopta.podspec'
```

### Step 2: Add the License File (`cynopta.json`)
Download your app's `cynopta.json` for **iOS** from the Cynopta Portal and add it to your app target, so it ends up in
the app bundle (Xcode: drag it into the project and tick your app target; it then appears under
**Build Phases → Copy Bundle Resources**).

The license must list your app's bundle ID. An Android app's `cynopta.json` doesn't work on iOS: the API key is checked
per platform.

Without a valid license the SDK still starts and sends its license report, so Cynopta's setup page can show what's
wrong, but every evaluation returns a blocked result: score `-1`, classification `UNAUTHORIZED_LICENSE`. (Android's
SDK doesn't start at all in that case.)

### Step 3: Automatic Initialization (Zero Code Changes)
The Cynopta SDK starts automatically when your app finishes launching. You don't need to add any code, in UIKit and
SwiftUI apps alike.

It doesn't start if `cynopta.json` sets `"autoStart": false` or the app called `Cynopta.stop()`; it then waits for
`Cynopta.start()`, across launches, as on Android. Set `"autoStart": false` if your app should start the SDK itself
later, for example after a consent screen, and call `Cynopta.start()` then.

The SDK only works while your app runs: it never schedules background tasks or asks iOS to wake your app, so it
needs no `UIBackgroundModes` or `BGTaskSchedulerPermittedIdentifiers` entries.

No permission prompts are needed.

### Optional framework identification

For a direct native integration, set the string `CynoptaIntegrationFramework` to `native` in the app target's
`Info.plist`. This adds `sdk.framework` to license reports. Flutter and React Native wrappers that include a Cynopta
integration marker supply `flutter` or `react_native` automatically. If there is no marker or the markers disagree,
the SDK omits this field. License checks and usage counts work the same either way.

### Step 4: Verify Your Integration
1. **Run the app** on the Simulator or an iPhone.
2. **Find the SDK's start line** in Xcode's console, or in Console.app filtered to subsystem `com.cynopta.sdk`. From
   Terminal, for the Simulator:
   ```bash
   xcrun simctl spawn booted log show --last 5m --predicate 'subsystem == "com.cynopta.sdk"'
   ```
   - `Cynopta SDK 1.0.34 started for <bundle ID>: license authorized.` means the SDK is running and licensed.
   - `…but trust evaluations are blocked (UNAUTHORIZED_LICENSE, score -1). <status>: <reason>.` names what's wrong
     with the license, for example `PackageMismatch` when it doesn't list your bundle ID.
   - `Check the file: …` means `cynopta.json` was made for another platform or another app: download the iOS one for
     this bundle ID.
3. **In code,** `Cynopta.getLicenseResult()` returns the same status and reason, and `Cynopta.isAuthorized()` is `true`
   once the license is valid.
4. **On Cynopta's setup page,** the app shows as connected once its first license report arrives.

On the Simulator, or with Xcode's debugger attached, a trust score of `0` is expected: the SDK treats both as signs of
automation or tampering. Real scores need an iPhone, with the app started from the home screen.

### What `cynopta.json` Can Set
| Key | Meaning |
|---|---|
| `license` | The signed license (also read from `license.token`, `license.licenseToken` or a top-level `token`, as on Android) |
| `apiKey` | Your app's key for Cynopta's reports |
| `reportingMode` or `enableReporting` | `FULL`, `BOT_ONLY`, `DISABLED`, or `true` / `false` |
| `autoStart` or `enableAutoStart` | `false` to start the SDK yourself with `Cynopta.start()` |
| `enableCrashReports`, `sentryDsn` | Whether and where SDK crash reports go |
| `platform`, `package` | Written by the setup page; the start line warns when they don't match this app |

Android-only keys (`reportBaseUrl`, `sdk_key`, `reportApiKey`, `clientName`, `sentry_dsn`) are ignored on iOS.

---

## 2. Trust Score API Usage

### Asynchronous (Main Thread)
```swift
import CynoptaAppKit

Cynopta.evaluateActionTrust("CHECKOUT_SUBMIT") { result in
    switch result {
    case .success(let evaluation):
        if evaluation.score < 0 {
            // License or lease inactive (-1.00): apply your fallback policy
        }
        else if evaluation.score < 0.35 {
            // Trigger MFA or block the request
        }
        else {
            // Forward evaluation.attestationPayload in the X-Cynopta-Attestation header
        }
    case .failure(let error):
        // Handle evaluation failure
        print(error)
    }
}
```

The callback runs on the main thread.

### Synchronous (Background Thread)
```swift
let evaluation = Cynopta.evaluateActionTrustSync("CHECKOUT_SUBMIT")
let score: Double = evaluation.score // 0.00 (untrusted) to 1.00 (verified human), -1.00 when inactive
```

Called on the main thread it never blocks the UI: it skips the live device checks and uses the last device sample.

### Objective-C
```objc
@import CynoptaAppKit;

[CynoptaSDK evaluateActionTrust:@"CHECKOUT_SUBMIT" callback:^(CynoptaTrustEvaluation *evaluation, NSError *error) {
    // evaluation.score, evaluation.classification, evaluation.reasons, evaluation.attestationPayload
}];
```

### Other Calls
`Cynopta.start()`, `Cynopta.stop()` / `stop(deleteAllData:)`, `isStarted()`, `isAuthorized()`, `getLicenseResult()`,
`setReportingEnabled(_:)`, `isReportingEnabled()`, `getLatestTrustEvaluation(callback:)`, `getVersionName()`,
`getVersionCode()`.

---

## 3. Privacy and App Review

The Cynopta SDK is a fraud-prevention SDK: it tells your app how likely an action comes from a real person on a real
phone. Everything it does is in this section; nothing in the binary can be switched on later from a server. The one
thing Cynopta's servers decide is licensing: if your app's license is suspended or revoked, Cynopta's license server
says so in its signed answer to the license report, and evaluations then return a blocked result (score `-1`, reason
`LEASE_<STATUS>`) until it's active again. That stops scoring; it can't turn anything on.

### What it reads on the device
- **How the app is used, for bot detection:** the timing, contact size and straightness of taps and swipes in your app,
  kept as counts (no screen positions, no content, no keystrokes), and the accelerometer once a second while the app is
  in the foreground. VoiceOver, Switch Control and AssistiveTouch state is read so assisted taps aren't mistaken for a
  bot; it's never saved or sent.
- **Device integrity:** Simulator or Mac, jailbreak signs (known files, a test write outside the app's folder that is
  deleted again, whether `fork()` is allowed), a debugger, injected or hooking libraries, automation tools
  listening on the phone itself (loopback only), the app's signing profile, screen recording or mirroring, and how
  often the app was reinstalled (the last 10 install times, in the app's own keychain).
- **Signs of a lived-in phone** (the realness score): app sessions, battery level and charging, whether Face ID or Touch
  ID is set up (no prompt), an Apple Pay card, a paired Apple Watch (only if your app uses WatchConnectivity), Bluetooth
  audio or car accessories, and how many Wi-Fi networks the phone joins (each known only by its local address and
  mask).

The SDK never asks for a permission, needs no `Info.plist` usage strings and doesn't use location at all (it doesn't
link Core Location), whatever permissions your app has.

Raw readings are kept 8 days, touch and motion counts 30 days. None of it goes into device backups: the database
(`Library/Application Support/com.cynopta.sdk/`) and the SDK's saved state, including its random installation ID
(`…/com.cynopta.sdk.state/`), are excluded from iCloud and computer backups, and the install times in your app's
keychain are "this device only", so they never move to another phone. `Cynopta.stop(deleteAllData: true)` deletes the
SDK's database and saved state; the keychain's install times stay, so a reinstall can still be counted.

### What it sends, and where
| Report | To | Contents | Turned off by |
|---|---|---|---|
| Trust report, daily | `gateway.cynopta.com` (the path and JSON key still say "microsegments", a legacy name on Cynopta's server) | Trust results (score, classification, bot probability and reasons, realness score and factors, integrity verdicts, share of simulated touches), device model, iOS version, app and SDK version, license and lease status, a random per-install report ID, a random ID for each report (the same when it's resent), your bundle ID and license API key | `Cynopta.setReportingEnabled(false)`, or `"reportingMode": "DISABLED"` in `cynopta.json` |
| License report | `license.cynopta.com` | Bundle ID, app and SDK version, whether it's a debug build or Simulator, daily evaluation counts, license IDs | Not optional (licensing) |
| Crash and error reports | Sentry (EU) | Crashes inside the SDK, SDK error types, device model, iOS, app and SDK version | `com.cynopta.enable_crash_reports` = `false` in `Info.plist`, or `"enableCrashReports": false` in `cynopta.json` |

All three go over HTTPS; the two Cynopta reports never follow a redirect. Nothing is shared with third parties or used
for advertising.

### What it never does
No installed-app detection (`canOpenURL`), no advertising identifier, no tracking, no permission prompts, no remote
configuration, downloaded code or push commands, no location, no background tasks or wake-ups, no network names
(SSID), no contacts, photos or keystrokes, nothing in device backups.

### App Store Connect: App Privacy
Each framework ships a privacy manifest (`PrivacyInfo.xcprivacy`). For the data the SDK sends, answer:

| Data type | Linked to the user | Used for tracking | Purpose |
|---|---|---|---|
| Identifiers → Device ID (the per-install report ID) | No | No | App Functionality |
| Usage Data → Product Interaction (simulated-touch share, evaluation counts) | No | No | App Functionality |
| Diagnostics → Crash Data, Other Diagnostic Data | No | No | App Functionality |
| Other Data (fraud-risk results) | No | No | App Functionality |

Apple counts fraud prevention and security as App Functionality. If your app links these reports to an account on
your own servers, answer "Linked" there.

### Notes for Review
You can adapt this paragraph for App Store Connect → App Review Information → Notes:

> This app uses the Cynopta SDK for fraud prevention. When the user performs a sensitive action, the SDK scores on the
> device how likely it is that a real person on a real iPhone is acting: it looks at how taps and swipes are made,
> device integrity (jailbreak, debugger, hooking, automation tools) and general device use (app sessions, battery,
> Bluetooth accessories, how many Wi-Fi networks the phone joins). The SDK asks for no permissions, doesn't use
> location, doesn't run in the background or keep anything in device backups, doesn't detect installed apps, and has
> no remote configuration or downloadable code; Cynopta's server can
> only suspend scoring for an unlicensed app. It sends a daily summary of the trust results to Cynopta (can be turned
> off; its endpoint keeps the legacy name "microsegments"), a licensing report, and crash reports.

---

## 4. Automatic Integration with AI Agents (Cursor, Antigravity, Copilot, Claude)

Cynopta's setup page gives you a prompt with your app's license link already in it: use that one if you have it. This
one assumes you have downloaded `cynopta.json` for iOS yourself. Copy and paste it into your AI coding assistant:

````markdown
Integrate the Cynopta iOS SDK into this iOS app. Work only on the app target.
Docs: https://github.com/Cynopta/ios-sdk-dist

1. Read the app's bundle ID: PRODUCT_BUNDLE_IDENTIFIER of the app target in the Release configuration
   (xcodebuild -showBuildSettings). Use the app target, not an extension, widget or test target.
   If this is a Flutter app (pubspec.yaml exists), stop: it needs the cynopta_flutter plugin instead
   (https://github.com/Cynopta/cynopta-flutter). If it is a React Native app (package.json depends on
   react-native), stop: it needs the @cynopta/react-native package instead
   (https://github.com/Cynopta/cynopta-react-native), in a release whose README covers iOS (older releases are
   Android only and don't score on iOS). For Unity or anything else, stop and tell me.

2. Check that cynopta.json, downloaded for iOS and this bundle ID from Cynopta's setup page, is in the app's
   source folder and a member of the app target (Copy Bundle Resources). If it's missing, stop and ask me to
   add it. Do not rename, edit or print the file.

3. Add the Swift package https://github.com/Cynopta/ios-sdk-dist with Exact Version 1.0.34, and add its
   product Cynopta to the app target. If the project uses CocoaPods instead, add
   pod 'Cynopta', :podspec => 'https://raw.githubusercontent.com/Cynopta/ios-sdk-dist/1.0.34/Cynopta.podspec'
   to the app target, run pod install, and from then on build the .xcworkspace. If you cannot edit the Xcode
   project safely, stop and ask me to add the package in Xcode (File > Add Package Dependencies).
   The SDK starts by itself: add no start code, no Info.plist keys, no permissions or usage strings.
   Requirements: iOS 12.0+, Xcode 26.4+.

4. Build and list the files you changed:
     xcodebuild -scheme <scheme> -destination 'generic/platform=iOS Simulator' build
   Confirm the built .app contains cynopta.json and Frameworks/CynoptaKit.framework.

5. Run the app on the iOS Simulator (xcrun simctl boot "<simulator>", xcrun simctl install booted <path to
   .app>, xcrun simctl launch booted <bundleId>), then read the SDK's start line:
     xcrun simctl spawn booted log show --last 5m --predicate 'subsystem == "com.cynopta.sdk"'
   "license authorized" means it's done. If it says evaluations are blocked, or "Check the file", tell me
   what it says. A trust score of 0 on the Simulator is expected; do not try to fix it.

6. Tell me what's left for me: the App Privacy answers and the Notes for Review from this README's
   "Privacy and App Review" section.
````

---

## Technical Details

- **Minimum iOS:** 12.0
- **Minimum Xcode:** 26.4 (the SDK is built with Xcode 26.4.1 and Swift 6.3; older Xcode versions aren't tested)
- **Architectures:** `arm64` (device), `arm64` and `x86_64` (Simulator)
- **Frameworks:** `CynoptaKit`, `CynoptaMetricsKit`, `CynoptaReportKit`, `CynoptaAppKit`
  (dynamic xcframeworks; each carries its `NOTICE` and privacy manifest)
- **Dependencies:** none
- **License:** proprietary, under the [Cynopta SDK License Agreement](https://www.cynopta.com/sdk-license.html), also in `cynopta-sdk-license-agreement-v1.pdf`
