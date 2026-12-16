# HeadunitPad Wireless Android Auto — iPad mini 2 / iOS 12.5.8

## Product goal

Run HeadunitPad on an iPad mini 2 (A7, arm64, 1 GB RAM) running iOS 12.5.8 and connect to Android Auto over Wi-Fi only. USB, AOA, USB Host entitlements, TrollUSBHostKit, and wired connection modes are not part of this product.

## Supported device and OS

- Device: iPad mini 2 (Wi-Fi or Cellular), A7, arm64.
- OS: iOS 12.5.8. The Xcode deployment target is iOS 12.0 so the app can run on 12.5.8.
- Installation: unsigned/ad-hoc IPA suitable for the user's sideloading workflow; no private USB entitlements.
- Architecture: arm64 only for the target device.
- Resource budget: 1 GB RAM. Default projection profile is 800x480 at 30 FPS; 1280x720 may be offered as an optional higher-load setting.

## User-visible requirements

- Wireless Helper mode: discover and accept a Headunit Revived Wireless Helper connection.
- Direct Headunit Server mode: discover and connect to an Android Auto server on TCP port 5277.
- Auto mode: try both existing wireless paths.
- Preserve the existing AAP handshake, TLS, authentication, service binding, H.264 video, audio, touch, microphone, and GPS flows wherever the APIs are available on iOS 12.
- Clearly state that connection is wireless and requires both devices to be on a compatible local network.
- No USB connect button, USB diagnostics, USB entitlement checks, or wired connection settings.
- Use a single-window AppDelegate lifecycle on iOS 12. iOS 13+ scene support may remain only where it does not block iOS 12.

## Compatibility requirements

- Remove APIs and UI components introduced after iOS 12, or guard optional newer behavior with availability checks.
- Avoid Swift Concurrency runtime dependencies (async/await, Task) on the iOS 12 execution path.
- Use UIKit controls available on iOS 12; do not use UIButton.Configuration or SF Symbols.
- Use Network.framework APIs available from iOS 12 for TCP discovery and transport.
- Keep the project buildable with current Xcode while targeting iOS 12.0.
- Keep CocoaPods dependencies compatible with iOS 12 and arm64.
- Do not require TrollStore, USB Host entitlements, or USB-related packages.

## iPad mini 2 performance profile

- Default to landscape, 800x480, 30 FPS.
- Avoid 1080p and 60 FPS defaults.
- Keep video buffering bounded and release stale frame/audio buffers on disconnect.
- Keep discovery, TLS, and media processing off the main thread.
- Do not create additional windows on iOS 12.

## Acceptance gates

1. Project and CocoaPods resolve with iOS 12.0 deployment target.
2. Generic arm64 iOS Release build succeeds without USB dependencies or private entitlements.
3. App launches on an iPad mini 2 running iOS 12.5.8 and presents the wireless connection screen.
4. Wireless Helper and Direct Headunit Server connect to AAP running.
5. Video, audio, touch, microphone, and GPS behavior is checked on the physical iPad mini 2; unsupported capabilities are documented rather than assumed.
6. Disconnect/reconnect and foreground/background behavior do not crash or leak unbounded buffers.
7. README and harness records reflect actual build and device-test evidence.

## Out of scope

- USB, AOA, USB accessory mode, USB Host, TrollStore-specific entitlements.
- CarPlay, ADB, scrcpy, Wi-Fi Direct, and changes to the Android Auto protocol.
- Claims of full hardware acceptance without a physical iPad mini 2 test.