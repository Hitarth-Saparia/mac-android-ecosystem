# Messages application architecture

## Scope and relationship to MacDroid Bridge

Messages is a modular application under `apps/messages/`. It does not replace or modify the main MacDroid Bridge applications, API, or signalling service. It follows the repository's local-first architecture: direct communication between paired devices is preferred, and any cloud control-plane use must reuse the ecosystem's existing services.

The repository currently contains architecture proposals but no implemented shared protocol, API, or signalling service. This app therefore does not invent a backend or claim connectivity. Before implementing the wire protocol, reconcile `shared/protocol` and `shared/models` with the ecosystem-level `packages/protocol` direction in the root architecture.

## Components

### macOS — Swift and SwiftUI

- `App/` owns the app entry point and top-level window commands.
- `Features/Conversations/` provides the conversation list and selection.
- `Features/Chat/` presents a selected thread and a non-sending composer.
- `Features/Contacts/` presents contact and conversation details.
- `Features/Search/` owns conversation search UI.
- `Components/` contains reusable interface elements such as avatars.
- `Models/` contains presentation-level conversation and message types.
- `Services/` will own authorized message synchronization and user-facing state.
- `Networking/` will adapt the versioned shared protocol to a paired-device transport.
- `Resources/` and `Tests/` are reserved for app assets and focused tests.

The current app is deliberately disconnected: it creates an empty conversation list, has no message store or network client, and disables sending and attachments. Preview fixtures live only in `Models/PreviewFixtures.swift` and are referenced only by SwiftUI previews.

### Android — Kotlin and Jetpack Compose

`android/app/` will hold the Android app shell; `android/core/` separates messaging, permission, contacts, and networking code. No Android implementation or permissions are added in this UI milestone.

SMS access must be requested only when a user invokes the relevant feature. Reading messages generally uses `READ_SMS`; receiving new messages uses `RECEIVE_SMS`; sending uses `SEND_SMS` and platform-approved APIs. These are sensitive permissions and distribution policies may restrict their use. Access to the SMS provider and the full default-handler behavior may require the user to grant the app the default SMS role through Android's system role UI (for example, `RoleManager.ROLE_SMS`). The app must explain the consequences and must not silently replace the user's current SMS app. Validate requirements against supported Android versions and distribution channels before implementation.

## Data flow and security

1. A user explicitly pairs a Mac and Android device using the established MacDroid Bridge identity and pairing flow.
2. The Android app requests only the SMS/contact capabilities needed for the action the user chose.
3. Authorized SMS data travels over an authenticated, encrypted direct local connection when available.
4. Existing MacDroid Bridge signalling/control-plane services may assist with discovery or session negotiation; message content must not be stored in cloud databases by default.
5. Delivery and synchronization state must distinguish pending, delivered, failed, and unknown. Never report success without a platform or peer acknowledgement.

Keep private keys in Keychain/Android Keystore, redact message bodies and phone numbers from logs, support permission revocation, deduplicate using stable source identifiers plus device/conversation context, and queue only explicitly authorized work. SMS itself is not end-to-end encrypted; transport encryption does not change that property.

## Platform limitations

- macOS has no direct access to Android's SMS database.
- Android background execution and SMS permission policy depend on OS version, app role, and distribution channel.
- RCS is not exposed as ordinary SMS by Android's basic SMS APIs and is not supported by this application.
- SMS delivery reports are carrier- and device-dependent; show an unknown state when no trustworthy report exists.
- Attachment/MMS behavior varies by carrier and Android implementation. It needs a separately validated design.
- Sending requires an explicit user gesture. Pairing alone never authorizes sending.

## Delivery sequence

1. This milestone: module documentation, native macOS shell, preview-only fixtures.
2. Implement the Android app shell and a permission rationale flow; do not request SMS permissions on startup.
3. Validate Android role and permission requirements for the supported OS/distribution targets.
4. Define and review the shared versioned protocol and authenticated pairing, reusing MacDroid Bridge security and signalling components.
5. Implement explicit, authorized synchronization and offline/reconnect handling with duplicate prevention.
6. Add user-initiated SMS sending/receiving, delivery-state reporting, contacts, search, then validated attachment support.
7. Add cross-platform contract tests, permission-denial/revocation tests, and an integration/security review before claiming production readiness.

## Build and verification

Build the macOS UI with `cd apps/messages/macos && swift build` on macOS 14 or later. The first milestone has no backend or Android build tasks; those should be added with their respective implementations rather than represented by fake success states.
