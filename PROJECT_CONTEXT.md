# MacDroid Bridge — Project Context

## Product identity

- **Product:** MacDroid Bridge
- **Repository:** `mac-android-ecosystem`
- **Owner and copyright holder:** Hitarth Saparia
- **Source status:** Publicly visible repository; proprietary software. Public visibility does not grant reuse or redistribution rights.

MacDroid Bridge is a native macOS and Android ecosystem intended to make an Android phone or tablet feel naturally connected to a Mac, while respecting both operating systems' security and permission boundaries.

## Initial target devices

- Development computer: MacBook Air M4 running macOS 27 Golden Gate (Apple Silicon).
- Phone: Redmi Note 17 Pro running Xiaomi HyperOS.
- Tablet: Lenovo IdeaTab running Android.

The first releases should validate these devices, without baking in device-specific assumptions that would prevent later macOS or Android compatibility.

## Product capabilities

The planned product areas are:

1. File transfer and Android storage browsing through USB and local wireless connections.
2. Genuine Finder integration, evaluated through macOS File Provider extensions or other appropriate filesystem mechanisms—not a file-transfer window labelled as Finder integration.
3. Android screen mirroring and, where Android permits, keyboard and mouse control from macOS.
4. Two-way secure text clipboard synchronization.
5. Android notification display and dismissal when the platform APIs permit it.
6. AirDrop-like local sharing: discovery, pairing, and high-speed local Wi-Fi transfer.
7. Device status, battery information, pairing, and connection history.
8. Longer-term capabilities such as Android camera-as-webcam, remote connectivity, permitted SMS/call integration, optional encrypted cloud file storage, and assessing whether the Lenovo tablet can be used as an extended Mac display.

Features must be described and implemented according to actual macOS and Android capabilities. No feature may claim native Finder integration, remote control, display extension, or other OS-level behavior until the relevant platform API and entitlement path have been validated.

## Architecture direction

The project is a modular monorepo. Its proposed top-level layout is:

```text
apps/
  macos/          Native Swift/SwiftUI app and macOS extensions
  android/        Kotlin/Jetpack Compose companion app
services/
  api/            FastAPI control-plane service
  signaling/      Real-time session signalling service
packages/
  protocol/       Versioned, platform-neutral message schemas/specification
  security/       Shared cryptographic and pairing specifications
infra/
  docker/         Local container development assets
  deployment/     Deployment configuration
docs/             Architecture, decisions, and operating documentation
scripts/          Reproducible developer tasks
tests/            Cross-component integration and protocol tests
```

Native platform code stays separate. Only platform-neutral protocol and security definitions are shared. The initial technology choices are Swift/SwiftUI on macOS, Kotlin/Jetpack Compose on Android, Python/FastAPI with PostgreSQL for the cloud control plane, and WebSockets/WebRTC where appropriate.

## Connectivity and security principles

- Prefer direct USB or local-network communication; use cloud services only when needed for authentication, discovery, secure pairing, remote signalling, or explicitly enabled encrypted storage.
- Use authenticated, encrypted channels and explicit device pairing.
- Never expose ADB ports to the public internet.
- Keep API keys, passwords, certificates, private keys, and device credentials out of source control.
- Store credentials using platform secure storage and environment-based configuration.
- Upload no personal files to cloud storage unless the user explicitly requests it.
- Request and explain macOS/Android permissions at the moment they are needed; honor revocation.

## Development constraints

- Build incrementally, beginning with the roadmap below; do not attempt the whole ecosystem at once.
- Prioritize real, tested functionality. Production code must not fake a successful connection or transfer.
- Keep code modular, maintainable, and documented for a developer learning Swift, Kotlin, networking, and backend engineering.
- Preserve existing files and working implementations; never silently delete or overwrite them.
- Keep the UI native-looking, modern, and consistent, using refined glass-inspired purple, black, and mint accents.
- Do not add an open-source license without explicit owner approval.

## Development roadmap

1. Repository initialization and documentation.
2. Architecture and development environment.
3. Cloud backend foundation.
4. macOS application foundation.
5. Android companion foundation.
6. Device discovery and secure pairing.
7. USB and wireless file transfers.
8. Finder integration.
9. Clipboard and notification synchronization.
10. Screen mirroring and remote connectivity.
11. Lenovo extended-display investigation/integration.
12. Testing, deployment, and release.

## Current state — 2026-12-07

The `origin` repository was cloned directly into the designated project folder. It is an empty Git repository with no commits, README, application code, or project documentation. This file and `docs/ARCHITECTURE.md` are the initial project artifacts. No application feature has been implemented.
