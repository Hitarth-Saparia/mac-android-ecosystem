# Why MacDroid Bridge Exists

Macs and Android devices work well on their own, but moving files or sharing basic functions between them can still require cables, browser tools, third-party apps, or cloud uploads.

MacDroid Bridge exists to give Mac and Android users a more direct, reliable, and private way to work together.

## The problem

Common cross-device tasks should be simple:

- Send a file between a Mac and a phone.
- Open the phone's files from the Mac.
- Share text from one device to the other.
- View an Android screen on the Mac.
- Keep notifications and SMS within the user's control.

Today, these tasks often depend on different tools or upload personal data to a server before it reaches the user's other device.

## Our goals

### Keep data local

Files, clipboard text, notification content, and media should stay between the user's own devices by default.

### Respect platform rules

macOS and Android control access through permissions, secure storage, and sensitive APIs. MacDroid Bridge should use those official paths and explain why access is needed.

### Make real integrations

A file browser, message client, or screen stream should do real work. It should not hide missing features behind sample screens or claim compatibility that the operating system does not support.

### Build in small, testable steps

The project starts with clear interfaces and small prototypes. Device pairing, transfers, security, and platform permissions must work before advanced features are added.

### Use native applications

The Mac app is built with Swift and SwiftUI. The Android app is built with Kotlin and Jetpack Compose. Native code provides the best path to platform APIs and a familiar user experience.

## How it will work

The preferred connection is a direct USB or local-network connection. A simple cloud service is only useful for tasks such as account authentication, pairing coordination, or remote session signalling.

The design will use:

- Authenticated pairing
- Encrypted communication
- Platform secure storage
- Explicit user permissions
- Real tests and protocol checks

## What this project is not

- It is not a way to access a device without permission.
- It is not a public ADB or remote-control service.
- It is not a cloud backup service by default.
- It is not a promise that every Android or macOS feature will work on every device.
- It is not currently an implementation of every planned feature.

## Project direction

The immediate priority is to build a secure foundation:

1. Confirm the architecture and development setup.
2. Add a shared, versioned communication protocol.
3. Implement authenticated device pairing.
4. Add one real file transfer.
5. Expand to Finder integration, messages, mirroring, and other features.

The purpose is simple: help a Mac and Android device work together with less friction and more privacy.
