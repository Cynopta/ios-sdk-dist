# Cynopta iOS SDK Distribution

Official binary distribution repository for the **Cynopta iOS SDK** (version 1.0.24, build 25).

Flutter apps don't need this repository directly: the [`cynopta_flutter`](https://github.com/Cynopta/cynopta-flutter)
plugin pulls it in through Swift Package Manager.

---

## 1. Quick Integration

### Step 1: Add the Package

**Swift Package Manager (recommended).** In Xcode, choose **File → Add Package Dependencies…**, enter
`https://github.com/Cynopta/ios-sdk-dist`, pick **Exact Version** `1.0.24`, and add the **Cynopta** product to
your app target.

*(Or in a `Package.swift`):*
```swift
dependencies: [
    .package(url: "https://github.com/Cynopta/ios-sdk-dist", exact: "1.0.24")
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
pod 'Cynopta', :podspec => 'https://raw.githubusercontent.com/Cynopta/ios-sdk-dist/1.0.24/Cynopta.podspec'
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
`Cynopta.start()`, across launches, as on Android.

**Optional, background refresh:** to let the SDK refresh in the background, add `com.cynopta.sdk.refresh` to
`BGTaskSchedulerPermittedIdentifiers` and `processing` to `UIBackgroundModes` in your `Info.plist`, and call
`Cynopta.autoStart()` in `application(_:didFinishLaunchingWithOptions:)`. iOS only accepts the background task while the
app is still launching, which the automatic start comes just too late for:

```swift
import CynoptaAppKit

func application(_ application: UIApplication,
                 didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
    Cynopta.autoStart()
    return true
}
```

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

Called on the main thread it never blocks the UI: it skips the live device checks and uses the last background sample.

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

## 3. Automatic Integration with AI Agents (Cursor, Antigravity, Copilot, Claude)

Copy and paste this prompt directly into your AI coding assistant:

````markdown
Integrate the Cynopta iOS SDK into this project:

1. Add the Swift package https://github.com/Cynopta/ios-sdk-dist at exact version 1.0.24 and link its
   "Cynopta" product to the app target. (In a Package.swift: `.package(url: "https://github.com/Cynopta/ios-sdk-dist", exact: "1.0.24")`
   and `.product(name: "Cynopta", package: "ios-sdk-dist")`. In a CocoaPods project instead:
   `pod 'Cynopta', :podspec => 'https://raw.githubusercontent.com/Cynopta/ios-sdk-dist/1.0.24/Cynopta.podspec'`, then `pod install`.)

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
- **Frameworks:** `CynoptaKit`, `CynoptaConfigKit`, `CynoptaMetricsKit`, `CynoptaReportKit`, `CynoptaAppKit`
  (dynamic xcframeworks; each carries its `NOTICE` and privacy manifest)
- **Dependencies:** none
- **License:** proprietary, see `cynopta-sdk-license-agreement-v1.pdf`
