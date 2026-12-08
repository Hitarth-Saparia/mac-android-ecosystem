# MacDroid Mirror architecture

## Scope and current milestone

MacDroid Mirror is a separate native macOS and Android application under `apps/phone-mirroring/`. It does not modify the main MacDroid Bridge apps or services. The repository has an architectural proposal for shared protocol/security packages but no implemented pairing, signaling, or backend service. This app therefore does not create a second backend or claim a connection.

The current milestone is UI and architecture only. Both clients start disconnected; the macOS canvas intentionally contains no device image or simulated frame. No pairing, screen capture, video transport, input control, ADB invocation, or permission request occurs.

## Proposed local-first data path

```text
Android companion
  user-approved MediaProjection session
       -> hardware video encoder (candidate: H.264)
       -> authenticated local media session
                                     |
Mac app <--- local discovery/pairing + direct WebRTC media ---+
  hardware-assisted video decode and native display
  explicit user input -> separately authorized control channel
```

The exact codec, resolution, frame pacing, decoder path, and control transport remain prototype decisions. Measure end-to-end latency, frame drops, device temperature, and battery drain on the Redmi Note 17 Pro before publishing performance claims. Use adaptive bitrate/resolution only after measuring network and decoder behavior. Do not add a video framework until its full dependency/license tree is reviewed for this proprietary product; no GPL screen-mirroring component is included here.

Direct local networking should be used after pairing. Discovery may use mDNS/Bonjour, but guest Wi-Fi, multicast filtering, client isolation, firewalls, and vendor networking behavior can prevent discovery. Provide an explicit local-network connection fallback if later validated. Pairing and session setup should reuse the ecosystem's device identity and security contract once implemented. Media must use an authenticated encrypted transport; WebRTC's DTLS-SRTP is a candidate for media, while a versioned MacDroid protocol carries authenticated control messages. There is no cloud path in version 1.

## Wireless ADB evaluation

Android's supported Wireless Debugging workflow is available on Android 11/API 30+ phones. It requires Developer Options and Wireless debugging to be enabled, the phone and Mac on the same local network, and the user to pair with the code shown by Android (or the supported QR workflow). Pairing authorizes the workstation until the user forgets it or revokes debugging authorization. Pairing and connection use distinct endpoints/ports; automatic discovery relies on mDNS and may fail on isolated or filtered Wi-Fi.

ADB is powerful developer access, not an app-specific screen-sharing permission. A paired workstation can issue shell/debug commands beyond mirroring. For a development prototype, ADB may be an explicit, optional input-control path after a clear warning and user pairing. Limit the app to fixed, validated control actions; do not expose an arbitrary shell in the product UI. Never listen on or forward ADB ports to the public internet. Prefer a user-installed, current Android SDK Platform Tools installation instead of bundling it until distribution terms are reviewed.

Android 17 with Platform Tools 37.0.0 documents ADB Wi-Fi 2.0 automatic reconnect on a trusted network. This is not a baseline guarantee for Android 11+ or Xiaomi HyperOS. Reconnect behavior, mDNS support, pairing revocation, and sleep/background behavior must be validated on the specific Redmi OS build. Wireless debugging may be unavailable or behave differently on OEM variants.

ADB is not the selected screen-capture mechanism. The recommended capture path is the Android app's explicit MediaProjection session, which gives the system a visible user-consent step and supports session stop/revocation callbacks. This also avoids treating a debug shell as a covert capture facility.

## Android APIs and permissions

### MediaProjection — required for the proposed app-owned capture path

- The user must approve each screen-capture session through Android's system UI. Request this only after the user explicitly starts mirroring.
- Android 14/API 34+ requires a media-projection foreground-service type and `FOREGROUND_SERVICE_MEDIA_PROJECTION` in the manifest, in addition to the general foreground-service permission. Start the service only from an eligible, user-visible flow and maintain its notification.
- Android 13/API 33+ uses the `POST_NOTIFICATIONS` runtime permission for ordinary and foreground-service notifications. The app can start a foreground service without this grant, but must still supply its notification; request notification permission in context and explain the visibility impact if declined.
- A projection token is session-scoped and one-use for virtual-display creation on Android 14+. Register `MediaProjection.Callback`, release encoder/surface/virtual-display resources on stop, and handle rotation or captured-region size changes.
- Android 14+ can let the user share one app or the whole display. Protected content (`FLAG_SECURE`, DRM, banking/sensitive screens) may be omitted or black. Respect the user's choice and system stop controls.
- The app must not persist, upload, or record frames by default.

### Input control choices

- **ADB input:** viable for an explicitly opt-in developer prototype after Wireless Debugging authorization. Its host authority is broad; keep it LAN-only, scoped to a paired device, and limited to explicit user actions.
- **AccessibilityService:** can perform supported gestures and global actions after the user explicitly enables it in Android Settings. It cannot guarantee interaction with every app or protected surface. The Accessibility API is intended for assistive tools; Google Play restricts automation use, requires disclosures/consent and policy declarations for applicable apps, and reserves `isAccessibilityTool=true` for apps whose primary purpose is disability assistance. Do not declare this app an accessibility tool without meeting that criterion. Review distribution policy before choosing this path.
- Do not silently enable either path, read arbitrary UI contents, automate actions in the background, or bypass a secure screen. Home/Back/Recents, text entry, lock/wake, and volume support must be tested individually and described as limited where necessary.

No runtime or sensitive Android permissions are declared in the current app. A future direct LAN client will need `INTERNET` (normal permission); discovery/multicast requirements and any newer Android local-network runtime protections must be verified for the final target SDK. Local-network permission on macOS and sandbox entitlements must likewise be designed when the transport is implemented. Storage access should use Android's Storage Access Framework rather than broad storage permissions if file transfer is later added.

## macOS client

- `App/` owns the native window and composition.
- `Features/Devices/` shows paired device state.
- `Features/Mirroring/` displays only received frames once a real stream exists.
- `Features/Pairing/` explains the user-driven setup.
- `Models/` holds device and connection state.
- `Networking/` will adapt the shared protocol to local discovery and transport.
- `Services/` will coordinate the stream and explicit control actions.
- `Components/`, `Resources/`, and `Tests/` contain reusable UI, assets, and focused tests.

The macOS app cannot grant Android permissions or read the phone's screen directly. Local-network prompts, Bonjour declarations, sandbox network entitlements, and Keychain identity storage must be added and tested when their respective features are implemented. The current UI reports unknown latency/quality rather than fabricated values.

## Android client

The Android project uses Kotlin and Jetpack Compose. `app/` owns onboarding and later system-permission flows. `core/capture/`, `core/input/`, `core/networking/`, and `core/pairing/` keep OS integrations separate from UI. The onboarding build has no ADB/MediaProjection/Accessibility service and no permission prompt.

## Known limitations and risks

- ADB and app-level MediaProjection are separate trust/consent mechanisms; enabling one does not grant the other.
- Wireless ADB is not available on all Android versions/configurations and may be disabled by an OEM or network policy.
- Screen sharing must stop when Android revokes the projection, the device locks, the process is killed, or another projection starts.
- Some secure/DRM apps deliberately suppress captured frames. No root or bypass is supported.
- Accessibility is not unrestricted control and carries substantial user-trust and app-store policy obligations.
- Background service survival and reconnect behavior can be affected by Android power management and HyperOS. The user must remain in control of OEM battery settings.
- Internet/remote access is out of scope. Never expose ADB publicly; future remote access would require a separately reviewed authenticated signaling and encrypted relay design.
- No measured latency/FPS/power claims exist yet.

## Implementation sequence

1. This milestone: native disconnected UI, Compose onboarding/pairing guide, and documented security/permission boundaries.
2. Verify Redmi Note 17 Pro Android/HyperOS build, Wireless Debugging pairing, mDNS, ADB version, and reconnect behavior.
3. Design and review shared identity, protocol, and local discovery with MacDroid Bridge; add explicit local pairing and revocation.
4. Implement a user-started MediaProjection foreground service and stream real frames to the Mac over a reviewed encrypted media path.
5. Add explicit control actions using an approved approach (limited ADB mode for prototype or a carefully reviewed AccessibilityService/alternative).
6. Measure real latency, drops, resolution/rotation changes, thermal behavior, and reconnects. Test denied/revoked permissions and protected surfaces.
7. Add navigation, file access through SAF, and clipboard only as separate authorized capabilities. Investigate remote access only after local security review.

## References

- [Android Debug Bridge and Wireless Debugging](https://developer.android.com/tools/adb#wireless)
- [Media projection](https://developer.android.com/media/grow/media-projection)
- [Foreground service type requirements](https://developer.android.com/about/versions/14/changes/fgs-types-required#media-projection)
- [Android notification permission](https://developer.android.com/develop/ui/compose/notifications/notification-permission)
- [Create an accessibility service](https://developer.android.com/guide/topics/ui/accessibility/service)
- [Google Play AccessibilityService policy](https://support.google.com/googleplay/android-developer/answer/10964491)
