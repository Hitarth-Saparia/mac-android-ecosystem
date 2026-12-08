# MacDroid Files

MacDroid Files is a standalone MacDroid Bridge application for accessing user-authorized Android files from macOS over a direct local connection. This first milestone establishes the native interfaces and architecture only. Pairing, remote browsing, file operations, transfer queues, and Finder integration are **not implemented yet**.

## Status

- The macOS application starts disconnected, with an empty file browser. Sample file rows exist only in a clearly labelled SwiftUI preview.
- The Android application presents onboarding and a wireless setup guide. It does not pair, start a network service, access storage, or request permissions.
- No file content is read, written, uploaded, downloaded, or stored.
- This app does not create a backend. The wire protocol and device identity must align with the planned MacDroid Bridge shared packages.

## Structure

```text
apps/file-manager/
├── macos/
│   ├── App/
│   ├── Components/
│   ├── Features/
│   │   ├── Browser/
│   │   ├── Devices/
│   │   ├── Pairing/
│   │   └── Transfers/
│   ├── Models/
│   ├── Networking/
│   ├── Resources/
│   ├── Services/
│   ├── Tests/
│   └── Package.swift
├── android/
│   ├── app/src/main/
│   └── core/
│       ├── files/
│       ├── networking/
│       ├── pairing/
│       └── transfers/
└── docs/
    └── ARCHITECTURE.md
```

## Build

macOS (macOS 14+ and full Xcode installation):

```sh
cd apps/file-manager/macos
swift build
swift run
```

Android (Android Studio, Android SDK 35, Gradle wrapper, JDK 17+):

```sh
cd apps/file-manager/android
./gradlew :app:assembleDebug
```

## Important limits

- Android's Storage Access Framework (SAF) gives access only to files/directories the phone user selects. On Android 11+, the system picker does not grant a tree for the internal-storage root or `Download`, and blocks `Android/data` and `Android/obb`. A universal full-storage view cannot be promised through SAF.
- Wireless ADB is a developer workflow with broad debugging authority; it is not the selected file-access mechanism and will not be exposed publicly.
- A real Finder location requires a macOS File Provider extension/domain. The in-app browser alone is not Finder integration. File Provider work is intentionally deferred until the local protocol and Android authorization flow are reviewed.
- File transfers will remain local to the paired devices by default. No cloud file storage is included.

See [the architecture and Finder evaluation](docs/ARCHITECTURE.md).
