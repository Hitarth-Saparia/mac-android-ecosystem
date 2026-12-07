# Proposed Architecture

## Purpose and scope

MacDroid Bridge connects a native macOS application to a native Android companion application. The architecture favors an on-device, local-first data plane with a small cloud control plane for identities, pairing coordination, and remote session signalling.

This is a proposed design, not a promise that every capability is available on every OS release or device. Before committing to Finder integration, tablet display extension, input control, camera use, or telephony, validate the supported macOS/Android APIs, permissions, hardware behavior, and any necessary Apple entitlements.

## System overview

```text
                         Cloud control plane (optional for local sessions)
              +-----------------------------------------------------+
              | FastAPI API · PostgreSQL · identity · device registry|
              | pairing coordination · remote signalling · relay policy|
              +---------------------------+-------------------------+
                                          |
                         authenticated signalling / discovery metadata
                                          |
      +-----------------------------------+----------------------------------+
      |                                                                      |
+-----v----------------------+                                  +------------v-----+
| macOS app + extensions     | <--- preferred local transport --> | Android companion |
| Swift / SwiftUI            |       USB or encrypted Wi-Fi       | Kotlin / Compose  |
| secure key storage         |       direct transfer / streams     | secure key storage|
+----------------------------+                                  +------------------+
```

Local device communication must not depend on the cloud once the necessary peer/session data has been safely established. Remote capabilities may use the cloud for session signalling and an encrypted relay only when a direct connection is unavailable.

## Components

### macOS application — `apps/macos`

The macOS app owns the user interface, paired-device state, transfer queue, macOS permissions, and local secure credential storage. It is written in Swift and SwiftUI and should keep platform integrations behind explicit interfaces.

Possible modules include:

- `AppShell`: SwiftUI navigation, pairing and device-management experience.
- `Connection`: peer discovery, transport selection, lifecycle, and reconnect policy.
- `Transfers`: resumable transfer orchestration and verification.
- `Clipboard` and `Notifications`: permission-aware synchronization coordinators.
- `Screen`: media session lifecycle and input forwarding only where authorized.
- `FinderExtension`: a separately scoped File Provider investigation/implementation, created only after feasibility validation.

ADB, if used for limited developer-supported capabilities, is an optional local adapter—not a network service and never a public-facing endpoint.

### Android application — `apps/android`

The Android companion uses Kotlin and Jetpack Compose. It owns Android-side permissions, foreground/background lifecycle restrictions, Storage Access Framework access, notification listener behavior, media projection sessions, and secure key storage.

Android service boundaries should be explicit: UI and persistence must not contain direct networking logic; access to files, notifications, media projection, and input must be mediated by Android-approved APIs and visible permission state.

### Shared protocol — `packages/protocol`

This package is the versioned contract for messages exchanged by the two apps and backend. It should define:

- device identity and capability advertisement;
- pairing requests and acknowledgements;
- transfer metadata, progress, chunk integrity, and cancellation;
- clipboard and notification events;
- session signalling envelopes;
- compatibility/version negotiation and error codes.

Choose a language-neutral schema format before implementation (for example Protocol Buffers or JSON Schema with generated bindings). Messages need a protocol version, correlation ID, timestamp, and explicit error semantics. Native clients must tolerate unknown optional fields for forward compatibility.

### Security contract — `packages/security`

The security package should hold platform-neutral specifications, test vectors, and threat-model documentation—not copies of secret material. It defines identity-key lifecycle, pairing confirmation, key derivation, authenticated encryption requirements, replay protection, token scopes, and revocation behavior. Platform implementations keep private keys in Keychain (macOS) and Android Keystore where supported.

### API service — `services/api`

The FastAPI service is the control plane. It manages account authentication, device registration, discovery metadata, pairing coordination, authorization decisions, and audit-safe connection history. PostgreSQL stores only the necessary account/device metadata. It must not be a default path for personal file contents.

Use JWTs only as short-lived, audience-scoped access tokens with rotation/revocation design. Keep configuration in environment variables or an approved secret manager, never in committed files.

### Signalling service — `services/signaling`

The signalling service provides authenticated WebSocket session negotiation for direct peers and WebRTC where suitable. It relays signalling metadata, not unencrypted media or files. If a relay is later introduced for NAT traversal or remote access, define end-to-end encryption and operational limits before enabling it.

## Transport selection

Connection selection is capability-driven:

1. USB, when an approved local transport exists and the user has connected the device.
2. Direct encrypted LAN connection after authenticated discovery/pairing.
3. Direct peer connection negotiated through signalling, including WebRTC for media when justified.
4. Explicitly enabled encrypted relay for remote scenarios when direct paths fail.

Every transfer or stream reports which mode is active. A device must not be silently reachable remotely merely because it was paired locally.

## Data handling

- **Control data:** account identifier, device public key/fingerprint, capabilities, connection/pairing state, minimal timestamps.
- **Local user data:** files, clipboard content, notification content, and media stay between paired devices by default.
- **Optional cloud data:** encrypted file payloads only after explicit user action and a separately designed retention/deletion policy.

Minimize logs, redact user content, and never record access tokens, private keys, raw clipboard contents, notification text, or file contents in application logs.

## Security boundaries

Pairing must use authenticated device identities plus human-verifiable confirmation (such as a matching short code or QR-mediated confirmation). Pairing establishes trust; it is not equivalent to broad perpetual access. Each sensitive capability should be permissioned and revocable independently.

All external endpoints require TLS, rate limiting, authorization checks, input validation, and audit-safe event logging. No ADB daemon/port is exposed through cloud infrastructure or public network rules.

## Testing and observability

- Unit-test protocol parsing, cryptographic wrappers, authorization policy, and transfer integrity rules.
- Add contract tests that run generated/validated protocol fixtures against Swift, Kotlin, and Python implementations.
- Add integration tests for pairing, transfer cancellation/retry, permission denial, reconnect, and protocol-version mismatch.
- Use structured logs with correlation IDs and redaction. Add metrics for connection success, latency, transfer integrity failures, and service health without user content.

## Delivery sequence

The first implementation milestone should establish repository tooling, configuration conventions, CI, a versioned protocol skeleton, and a minimal secure device-registration/pairing vertical slice. File transfer, Finder integration, clipboard, notifications, and media features come only after that foundation is tested.
