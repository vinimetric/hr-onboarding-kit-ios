# iOS Swift project: HR Onboarding Document Check with the FaceOnLive SDK

> Match a new hire's selfie to the identity document during onboarding.

**Engine:** On-device engine (framework)  
**Deployment:** Offline on device  
**Language:** Swift  
**SDK repo:** [Face-Recognition-SDK-iOS](https://github.com/FaceOnLive/Face-Recognition-SDK-iOS)

## About the use case

HR teams verify right-to-work checks in one step. Keep the process consistent for every new hire.

## Files

- `App/CheckView.swift`
- `App/FaceVerifier.swift`
- `App/Info.plist`

## Run it

1. Open the folder in Xcode 15 or newer.
2. Add `facerecognitionsdk.framework` as Embed & Sign.
3. Set your license key in `Verifier.swift`.
4. Run on a physical iPhone.

## How it works

```
Camera  ->  App (Swift)  ->  FaceOnLive engine on device  ->  decision
```

The SDK does the biometric work on-premise. This project only moves data between the screen and the SDK and turns the result into a decision.

## Troubleshooting

- **Activation fails.** Licenses are bound to the app ID or bundle ID. Check that the key was issued for this app.
- **UI freezes.** Run engine calls on a background thread, never the main thread.

## Contributing

Corrections and small fixes are welcome. For SDK licensing questions, use the contact details in the organization profile.
