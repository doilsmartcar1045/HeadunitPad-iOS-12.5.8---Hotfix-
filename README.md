# HeadunitPad — Wireless Android Auto for iPad mini 2

HeadunitPad turns a compatible iPad into an Android Auto display over Wi-Fi.

## Target device

- **iPad mini 2** (A7, arm64, 1 GB RAM)
- **iOS 12.5.8**
- Deployment target: **iOS 12.0**
- Default projection profile: **800×480 at 30 FPS**

This fork is being adapted specifically for the iPad mini 2. The device is old and memory-constrained, so higher resolutions may reduce stability.

## Wireless connection only

USB and wired Android Auto have been removed from this fork. No USB data cable, USB Host entitlement, TrollStore-only USB access, or TrollUSBHostKit dependency is required.

Supported wireless paths:

- **Wireless Helper** — connect through Headunit Revived Wireless Helper on the Android phone.
- **Direct Headunit Server** — connect to an Android Auto server over TCP port 5277.
- **Auto** — discover the available wireless paths.

Both devices must be connected to a network that allows local device-to-device communication. Some guest Wi-Fi networks isolate clients and will prevent discovery.

## Features

- H.264 video rendering
- PCM audio playback
- Touch input
- Microphone input for voice features
- GPS location forwarding where the iPad hardware and iOS permissions allow it
- Connection diagnostics and reconnect behavior

## Build

Open HeadunitPad.xcworkspace in a recent Xcode installation, run pod install, and build the HeadunitPad scheme for a generic iOS device.

The GitHub Actions workflow builds the arm64 iOS app bundle for the iOS 12 deployment target. The uploaded app bundle is unsigned; install/sign it using a sideloading method compatible with your device.

## Current validation status

The source is being ported to iOS 12. A successful remote build is not the same as a successful on-device test. Wireless connection, media, microphone, GPS, and reconnect behavior must still be verified on a physical iPad mini 2 running iOS 12.5.8 before the fork can be considered complete.

## License

AGPL-3.0. See LICENSE.txt.

Android Auto is a trademark of Google LLC. This project is not affiliated with or endorsed by Google.