# MacDroid Bridge

MacDroid Bridge is a proprietary, local-first ecosystem for connecting macOS computers with Android phones and tablets. Its goal is to provide a polished, native-feeling integration experience while respecting the privacy, permission, and platform constraints of both operating systems.

> **Status:** Early architecture and documentation phase. No application features have been implemented yet.

## Vision

The product is planned to support paired Mac and Android devices through secure USB and local-network connections first, with cloud services used only when needed for authentication, pairing coordination, device discovery, and remote-session signalling.

Planned areas include:

- File transfer and Android storage browsing
- Genuine Finder integration, subject to macOS platform feasibility
- Android screen mirroring and permitted input control
- Secure two-way clipboard synchronization
- Android notification synchronization
- Local device discovery, pairing, and wireless sharing
- Device status and connection management
- Future investigation of camera-as-webcam, remote connectivity, and tablet display use

Features will be implemented only where supported by macOS and Android APIs and permissions. The project will not present unsupported platform behavior as available functionality.

## Architecture

The project will use a modular monorepo:

```text
apps/
  macos/          Native Swift/SwiftUI application and extensions
  android/        Kotlin/Jetpack Compose companion application
services/
  api/            FastAPI control-plane service
  signaling/      Authenticated real-time session signalling
packages/
  protocol/       Versioned cross-platform communication contracts
  security/       Security specifications and test vectors
infra/            Docker and deployment configuration
docs/             Project and architecture documentation
```

Read the detailed [architecture proposal](docs/ARCHITECTURE.md) and the long-term [project context](PROJECT_CONTEXT.md).

## Development principles

- Prefer direct USB and encrypted local Wi-Fi communication.
- Keep personal files and content off cloud services unless a user explicitly opts in.
- Use authenticated pairing, encrypted communication, and platform secure storage.
- Never expose ADB to the public internet.
- Keep macOS and Android code separate; share only platform-neutral protocols and security specifications.
- Build incrementally, test real behavior, and do not simulate successful production connections or transfers.

## Planned tooling

The upcoming development environment will require:

- Xcode for the macOS app
- Android Studio and Android SDK for the companion app
- Python 3.12+ for backend services
- Docker Desktop and PostgreSQL for local services
- Git and optionally GitHub CLI

## Roadmap

1. Repository initialization and documentation
2. Architecture and development environment
3. Cloud backend foundation
4. macOS application foundation
5. Android companion application
6. Device discovery and secure pairing
7. USB and wireless file transfers
8. Finder integration
9. Clipboard and notification synchronization
10. Screen mirroring and remote connectivity
11. Lenovo extended-display investigation
12. Testing, deployment, and release

## Proprietary software notice

Copyright © Hitarth Saparia. All rights reserved.

This repository is publicly visible, but the software is proprietary. No license to use, copy, modify, distribute, or sublicense the software is granted without explicit written permission from the copyright owner.
