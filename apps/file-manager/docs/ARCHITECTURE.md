# MacDroid Files architecture

## Scope and milestone

MacDroid Files is a separate native macOS and Android application under `apps/file-manager/`. It does not modify Messages, Mirror, or any MacDroid Bridge backend. The repository currently describes `packages/protocol` and `packages/security` as future shared components; they are not implemented. This milestone therefore defines no competing wire protocol and performs no real file operations.

The macOS browser starts with no device or file entries. Sample file records are only supplied by a SwiftUI preview, visibly marked as preview content. Android onboarding does not start a listener, request storage permissions, or show a false pairing state.

## Finder integration evaluation

### Recommended: macOS File Provider extension and domain

Apple describes File Provider as an extension for apps that manage and sync files from remote storage. `NSFileProviderReplicatedExtension` is available on macOS 11 and later; in this model, macOS manages replicated local files while the provider fetches remote content and sends local changes to the remote store. A registered `NSFileProviderDomain` can represent a paired Android device. The resulting domain is genuine system File Provider integration surfaced through macOS file browsing, including Finder—not merely a custom file list window.

Recommended eventual data path:

1. The user pairs a Mac and phone over the trusted LAN.
2. The Android app asks the user to select an accessible directory using SAF and retains only the persisted URI grant(s) the user approved.
3. A direct, authenticated local device connection exposes metadata and explicit read/write operations to the macOS File Provider extension.
4. Finder requests metadata or file contents through the provider. Downloads materialize locally on demand; local edits are uploaded back to the phone.
5. Disconnects produce pending/offline states and retryable operations, never success-shaped placeholders.

This aligns Finder semantics with the product while avoiding a cloud dependency. It also brings nontrivial work: provider enumeration and change tokens, item versioning, conflict handling, coordinated writes, cancellation/progress, offline/error mapping, extension sandboxing, local-network access, domain lifecycle, and tests across supported macOS versions. An extension should be implemented as a distinct target once the underlying device API is specified and tested.

### Other options

- **Finder Sync extension:** intended to add Finder badges, contextual menus, and toolbar integration for a user's existing synced folders. It does not provide a remote filesystem or make a device's files appear as a browsable location by itself. Not sufficient for this requirement.
- **Document picker / security-scoped bookmarks:** appropriate when a Mac app accesses user-selected files on the Mac. It does not expose Android storage to Finder.
- **Mounted FUSE filesystem:** could present a remote filesystem but adds a third-party kernel/system extension or filesystem dependency and installation/security compatibility concerns. It is not the preferred native or lowest-maintenance route.
- **In-app browser only:** useful as the first UI and diagnostic tool, but it is not Finder integration and must not be marketed as such.

### Finder conclusion

Implement a File Provider domain backed by the paired phone as the target Finder integration, after validating API availability, entitlements, sandbox/local-network access, macOS behavior, and extension distribution requirements in full Xcode. Do not claim Finder support until Finder can enumerate and open real authorized phone files and write changes back correctly.

## Android storage authorization

Use the Storage Access Framework rather than broad storage permissions:

- `ACTION_OPEN_DOCUMENT_TREE` lets the user choose a directory. Persist the returned URI read/write grants and limit operations to that tree.
- `ACTION_OPEN_DOCUMENT` and `ACTION_CREATE_DOCUMENT` are appropriate for individual user-selected files.
- SAF does not give the app general full-device storage access. Android 11+ prevents selecting the internal storage root and Download directory as a tree; `Android/data` and `Android/obb` are restricted. Directory visibility and write/delete/rename capabilities depend on the document provider's flags and OEM implementation.
- Ask for access only when the user chooses “Grant folder access”; explain that Android displays its own system picker. Do not request `MANAGE_EXTERNAL_STORAGE` as a shortcut.
- Use the photo picker only for a later photo-only selection flow; it does not replace the folder browser.

This means the app can browse user-granted folders and standard media/document areas only insofar as the device's document provider exposes them. It cannot truthfully promise an unrestricted “entire phone” file manager on all devices.

## Wireless data flow and security

Version 1 should use direct LAN transport, with discovery through a local mechanism such as mDNS/Bonjour where the network permits it. Pairing should reuse MacDroid Bridge device identity, confirmation, and revocation when those shared modules exist. If discovery is blocked by guest Wi-Fi or multicast filtering, a user-initiated connection flow can be evaluated; do not silently fall back to the internet.

After pairing, authenticate both peers and use an encrypted transport (for example TLS with a reviewed certificate/key binding). Do not implement custom cryptography. Each operation must include a scoped request, stable operation ID, cancellation semantics, and explicit result. Large transfers should be chunked, integrity-checked, resumable only when source identity/version supports it, and verified before reporting completion. Deduplication must not silently overwrite files: resolve collisions with an explicit policy and user confirmation.

Message metadata may flow between devices for current operations, but file payloads remain on the local network by default. Do not log filenames or contents unless needed for explicit user-visible diagnostics; never store personal file contents in cloud databases. ADB stays optional developer tooling, does not authorize file access in the consumer app, and must never be exposed to a public network.

## macOS client

- `App/` owns the native window and app lifecycle.
- `Features/Devices/` shows paired device state.
- `Features/Browser/` provides list/grid browsing, search, sorting, and selection.
- `Features/Transfers/` will show explicit transfer state and recovery actions.
- `Features/Pairing/` will explain the pairing and folder authorization process.
- `Models/`, `Networking/`, and `Services/` separate display data, protocol transport, and user operations.
- `Resources/` and `Tests/` contain assets and focused test coverage.

The initial UI uses an empty disconnected state. Only the SwiftUI preview uses clearly labelled sample items.

## Android client

Kotlin and Jetpack Compose own onboarding, the user-driven SAF picker flow, persisted URI-grant management, and later the local device connection and transfer lifecycle. `core/files/` wraps SAF operations; `core/pairing/` handles the reviewed identity flow; `core/networking/` handles the direct encrypted transport; `core/transfers/` handles chunking, checksums, retries, and cancellation. Do not put permissions or direct file I/O in Compose UI.

No storage or network permissions are declared in this UI milestone. A later LAN client will require normal `INTERNET` permission and may require Android-version-specific local-network discovery permissions; verify these against the selected target SDK before declaration. SAF itself requires no broad storage permission.

The initial Android project uses AndroidX/Jetpack Compose dependencies and no file-server, transfer, or FUSE library. AndroidX artifacts are Apache-2.0 licensed; re-check the resolved dependency graph and include required notices before distributing a build.

## Transfer semantics and tests

Do not represent incomplete operations as complete. Model queued, active, paused, verifying, completed, failed, and cancelled distinctly. Report bytes/second and remaining-time estimates only when measurable. Test user grant/denial/revocation, unsupported provider operations, duplicate names, interrupted streams, checksum mismatch, reconnect, cancellation, and disk-full conditions before production use.

## Delivery sequence

1. This milestone: native disconnected macOS browser, preview-only sample rows, Compose Android pairing/storage rationale, and architecture documentation.
2. Validate SAF behavior and persisted tree access on Redmi HyperOS and Lenovo Android build.
3. Define/review shared pairing identity and a local protocol; run real-device authentication/revocation tests.
4. Implement one-way download of user-authorized files with integrity verification.
5. Add upload and scoped rename/create/move/delete only when provider capabilities allow; destructive changes require confirmation.
6. Add robust bulk/retry/pause/resume behavior and a transfer manager.
7. Build a File Provider extension/domain prototype and prove Finder enumerate/open/write behavior with real files.
8. Run macOS extension, Android platform, security, and device compatibility tests before claiming broad storage or Finder support.

## References

- [Apple File Provider](https://developer.apple.com/documentation/fileprovider)
- [Apple replicated File Provider extension](https://developer.apple.com/documentation/fileprovider/nsfileproviderreplicatedextension)
- [Apple File Provider domains](https://developer.apple.com/documentation/fileprovider/nsfileproviderdomain)
- [Android Storage Access Framework](https://developer.android.com/training/data-storage/shared/documents-files)
