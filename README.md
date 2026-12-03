# Cynopta iOS SDK Distribution

Official binary distribution repository for the **Cynopta iOS SDK** (version 1.0.27, build 28).

Flutter apps don't need this repository directly: the [`cynopta_flutter`](https://github.com/Cynopta/cynopta-flutter)
plugin pulls it in through Swift Package Manager.

---

## 1. Quick Integration

### Step 1: Add the Package

**Swift Package Manager (recommended).** In Xcode, choose **File → Add Package Dependencies…**, enter
`https://github.com/Cynopta/ios-sdk-dist`, pick **Exact Version** `1.0.27`, and add the **Cynopta** product to
your app target.

*(Or in a `Package.swift`):*
```swift
dependencies: [
    .package(url: "https://github.com/Cynopta/ios-sdk-dist", exact: "1.0.27")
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
pod 'Cynopta', :podspec => 'https://raw.githubusercontent.com/Cynopta/ios-sdk-dist/1.0.27/Cynopta.podspec'
```

### Step 2: Add the License File (`cynopta.json`)
Download your app's `cynopta.json` for **iOS** from the Cynopta Portal and add it to your app target, so it ends up in
the app bundle (Xcode: drag it into the project and tick your app target; it then appears under
**Build Phases → Copy Bundle Resources**).

The license must list your app's bundle ID. An Android app's `cynopta.json` doesn't work on iOS: the API key is checked
per platform.

### Step 3: Automatic Initialization (Zero Code Changes)
The Cynopta SDK starts automatically when your app finishes launching. You don't need to add any code, in UIKit and
SwiftUI apps alike.

It doesn't start if `cynopta.json` sets `"autoStart": false` or the app called `Cynopta.stop()`; it then waits for
`Cynopta.start()`, across launches, as on Android. Set `"autoStart": false` if your app should start the SDK itself
later, for example after a consent screen, and call `Cynopta.start()` then.

The SDK only works while your app runs: it never schedules background tasks or asks iOS to wake your app, so it
needs no `UIBackgroundModes` or `BGTaskSchedulerPermittedIdentifiers` entries.

No permission prompts are needed.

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
  in the foreground. VoiceOver and Switch Control state is read so assisted taps aren't mistaken for a bot; it's never
  saved or sent.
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
| Trust report, daily | `gateway.cynopta.com` (the path and JSON key still say "microsegments", a legacy name on Cynopta's server) | Trust results (score, classification, bot probability and reasons, realness score and factors, integrity verdicts, share of simulated touches), device model, iOS version, app and SDK version, license and lease status, a random per-install report ID, your bundle ID and license API key | `Cynopta.setReportingEnabled(false)`, or `"reportingMode": "DISABLED"` in `cynopta.json` |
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

Copy and paste this prompt directly into your AI coding assistant:

````markdown
Integrate the Cynopta iOS SDK into this project:

1. Add the Swift package https://github.com/Cynopta/ios-sdk-dist at exact version 1.0.27 and link its
   "Cynopta" product to the app target. (In a Package.swift: `.package(url: "https://github.com/Cynopta/ios-sdk-dist", exact: "1.0.27")`
   and `.product(name: "Cynopta", package: "ios-sdk-dist")`. In a CocoaPods project instead:
   `pod 'Cynopta', :podspec => 'https://raw.githubusercontent.com/Cynopta/ios-sdk-dist/1.0.27/Cynopta.podspec'`, then `pod install`.)

2. Validate that `cynopta.json` exists in the project and is a member of the app target, so it is copied into the
   app bundle (this file should already be downloaded for iOS from the Cynopta Portal by the developer; if missing,
   prompt the developer to add it before proceeding).

3. No startup code is needed: the SDK starts itself when the app finishes launching.

4. Build and launch the app on a simulator or device to verify integration, for example:
   ```bash
   xcodebuild -scheme <YOUR_SCHEME> -destination 'platform=iOS Simulator,name=<SIMULATOR>' build
   ```
   Confirm the build succeeds cleanly and the app launches without errors.
````

---

## Technical Details

- **Minimum iOS:** 12.0
- **Architectures:** `arm64` (device), `arm64` and `x86_64` (Simulator)
- **Frameworks:** `CynoptaKit`, `CynoptaMetricsKit`, `CynoptaReportKit`, `CynoptaAppKit`
  (dynamic xcframeworks; each carries its `NOTICE` and privacy manifest)
- **Dependencies:** none
- **License:** proprietary, see `cynopta-sdk-license-agreement-v1.pdf`
