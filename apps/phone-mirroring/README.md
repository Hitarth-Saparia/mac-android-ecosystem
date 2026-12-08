# MacDroid Mirror

MacDroid Mirror is a separate MacDroid Bridge application for showing and interacting with a real Android device over Wi-Fi. This first milestone establishes the native macOS interface, the Android onboarding/pairing-guide interface, and the technical/security boundaries. Pairing, capture, streaming, and remote input are **not implemented yet**.

## Current status

- macOS opens to an empty device list and an explicitly blank “no live screen” canvas.
- Android presents onboarding and a wireless-debugging setup guide.
- No ADB connection is attempted, no screen capture permission is requested, and no remote input is sent.
- There is no fake screen feed, sample connected device, cloud service, or mirroring dependency.
- Android has no sensitive permission declarations in this milestone.

## Structure

```text
apps/phone-mirroring/
├── macos/
│   ├── App/
│   ├── Components/
│   ├── Features/
│   │   ├── Devices/
│   │   ├── Mirroring/
│   │   └── Pairing/
│   ├── Models/
│   ├── Networking/
│   ├── Resources/
│   ├── Services/
│   ├── Tests/
│   └── Package.swift
├── android/
│   ├── app/src/main/
│   └── core/
│       ├── capture/
│       ├── input/
│       ├── networking/
│       └── pairing/
└── docs/
    └── ARCHITECTURE.md
```

The application is independent of [Messages](../messages/). It must reuse MacDroid Bridge's eventual shared identity, security, and protocol components instead of creating another backend. The root architecture currently describes those shared components as `packages/protocol` and `packages/security`; no implementation exists yet.

## Build

macOS (requires macOS 14+ and Xcode with the macOS SDK):

```sh
cd apps/phone-mirroring/macos
swift build
swift run
```

Android (requires Android Studio, JDK 17+, Android SDK 35, and the Gradle wrapper):

```sh
cd apps/phone-mirroring/android
./gradlew :app:assembleDebug
```

## Platform and privacy notes

- Wireless ADB pairing is a developer feature, not a cable-free bypass. On phones it requires Android 11+, Developer Options, Wireless debugging enabled, the Mac and phone on the same local network, and user approval of the pairing code. HyperOS behavior and persistent reconnection must be tested on the actual device.
- ADB authorization gives a workstation powerful debugging access. Never expose an ADB port to the internet, and do not bundle Android Platform Tools until its redistribution/licensing requirements have been reviewed.
- A genuine Android screen stream should use Android `MediaProjection` after the user approves each capture session. Android 14+ applies one-use projection tokens and foreground-service type requirements. The system can stop a session, and secure/DRM content may be blank.
- Android `AccessibilityService` is a sensitive, user-enabled service, not an unrestricted input API. Its use and distribution eligibility need policy review; it must not be used to bypass app restrictions.
- Ordinary Android APIs cannot guarantee unrestricted control of lock screens, protected apps, or all system UI. Root access is not a requirement.
- Version 1 is local-network-only. No remote relay, cloud video storage, or recording is included.

See [the architecture and permission evaluation](docs/ARCHITECTURE.md).
