# MacDroid Bridge

MacDroid Bridge is a local-first project for connecting a Mac with Android phones and tablets.

The goal is to make common tasks feel natural on both devices without sending personal data to the cloud. Direct USB or local-network connections come first. Cloud services will only support features that need them.

Read [why this project exists](WHY.md), the [planned architecture](docs/ARCHITECTURE.md), or the [project context](PROJECT_CONTEXT.md).

## Current status

The project is an early UI and architecture prototype. These apps have been started:

| App | What it can do now | What it cannot do yet |
|---|---|---|
| [MacDroid Files](apps/file-manager/) | Native macOS file-browser UI and Android setup UI | Pair devices or move real files |
| [MacDroid Messages](apps/messages/) | Native macOS and Android app structure | Read, send, or synchronize SMS |
| [MacDroid Mirror](apps/phone-mirroring/) | Native macOS and Android setup UI | Stream or control an Android screen |

The apps use clearly marked sample data only. They do not make real connections or pretend to perform real transfers.

## Planned features

- Browse and transfer Android files
- Use Android storage through real macOS APIs
- Mirror an Android screen
- Share the clipboard
- Synchronize supported notifications
- Pair and discover devices securely
- Investigate Android camera and tablet display features

Some features may require macOS or Android permissions and may not be possible through public APIs. The project will only advertise features after they are confirmed and tested.

## Repository layout

```text
apps/
  file-manager/       File browser app
  messages/           SMS interface
  phone-mirroring/    Screen mirroring app
docs/                 Architecture documentation
packages/             Future shared protocols and security code
services/             Future backend services
```

## Build a prototype

Requirements:

- macOS: macOS 14 or newer and Xcode
- Android: Android Studio and JDK 17 or newer

Build the macOS UI with Swift:

```sh
cd apps/file-manager/macos
swift build
swift run
```

Build the Android app with Gradle:

```sh
cd apps/file-manager/android
./gradlew :app:assembleDebug
```

Each app has its own README and build instructions:

- [File Manager](apps/file-manager/)
- [Messages](apps/messages/)
- [Phone Mirroring](apps/phone-mirroring/)

## Privacy and security

- Personal files stay on paired devices unless sharing is explicitly requested.
- Cloud services are used only for coordination or optional remote features.
- Pairing and communication should be authenticated and encrypted.
- ADB ports and sensitive Android APIs are never exposed to the public internet.
- Secrets and private keys are never committed to this repository.

## Proprietary software notice

Copyright © Hitarth Saparia. All rights reserved.

This repository is publicly visible, but the software is proprietary. No license to use, copy, modify, distribute, or sublicense the software is granted without explicit written permission from the copyright owner.
