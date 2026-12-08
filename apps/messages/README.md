# Messages — MacDroid Bridge

Messages is a separate MacDroid Bridge application for managing Android SMS conversations from macOS. This first milestone establishes the native SwiftUI interface and the application's boundaries; it does not connect to a phone or send, receive, or synchronize messages.

## Status

**UI foundation only.** The app starts with no conversations. Clearly labelled sample conversations are used only by the SwiftUI preview. No Android permissions, network access, backend, or SMS APIs are implemented.

## Structure

```text
apps/messages/
├── macos/
│   ├── App/
│   ├── Features/
│   │   ├── Chat/
│   │   ├── Contacts/
│   │   ├── Conversations/
│   │   ├── Search/
│   │   └── Settings/
│   ├── Components/
│   ├── Networking/
│   ├── Models/
│   ├── Resources/
│   ├── Services/
│   ├── Tests/
│   └── Package.swift
├── android/
│   ├── app/
│   └── core/
│       ├── contacts/
│       ├── messaging/
│       ├── networking/
│       └── permissions/
├── shared/
│   ├── models/
│   └── protocol/
└── docs/
    └── ARCHITECTURE.md
```

The macOS and Android clients remain independent native applications. Shared contracts are platform-neutral. The root repository architecture currently proposes `packages/protocol`; before implementing wire messages, align this app's protocol with that ecosystem package rather than introducing a second backend or competing protocol.

## Build

Build the SwiftUI executable on a Mac with a compatible macOS SDK:

```sh
cd apps/messages/macos
swift build
swift run
```

The app requires macOS 14 or later. Opening and building an Xcode project requires the full Xcode installation; the Swift package is provided for command-line builds as well.

## Platform and privacy boundaries

- macOS cannot read an Android phone's SMS database directly.
- Android SMS access and sending require Android permissions and are subject to OS and app-distribution policies. Some operations require the user to approve Messages as the default SMS app.
- The default-SMS role changes which app handles core SMS intents and may affect the user's existing messaging app. Request it only for a feature that requires it, explain the impact, and let the user approve through Android's system UI.
- SMS is not end-to-end encrypted by this app. Do not describe ordinary SMS as encrypted.
- No message content is sent to cloud storage by default. Local, authenticated communication is preferred; any future sync must be explicitly authorized and use the established MacDroid Bridge protocol.
- Sending must always follow an explicit user action. No background or silent sending.
- Ordinary Android SMS APIs do not provide RCS functionality.

See [the application architecture](docs/ARCHITECTURE.md) for boundaries and the implementation sequence.
