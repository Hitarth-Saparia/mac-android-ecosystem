import SwiftUI

struct MirrorToolbar: View {
    let onPair: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            HStack(spacing: 8) {
                Circle()
                    .fill(Color.mirrorMint.opacity(0.8))
                    .frame(width: 7, height: 7)
                Text("Waiting for device")
                    .font(.system(size: 12, weight: .medium))
            }
            .foregroundStyle(.secondary)

            Spacer()

            HStack(spacing: 4) {
                toolbarButton("Back", symbol: "chevron.left")
                toolbarButton("Home", symbol: "house")
                toolbarButton("Recent apps", symbol: "square.on.square")
                Divider()
                    .frame(height: 18)
                    .padding(.horizontal, 5)
                toolbarButton("Rotate", symbol: "rotate.right")
                toolbarButton("Volume", symbol: "speaker.wave.2")
                toolbarButton("Screenshot", symbol: "camera")
            }

            Button(action: onPair) {
                Label("Pair Device", systemImage: "link")
                    .font(.system(size: 11, weight: .semibold))
            }
            .buttonStyle(.borderedProminent)
            .tint(Color.mirrorPurple)
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 12)
        .background(.bar)
    }

    private func toolbarButton(_ title: String, symbol: String) -> some View {
        Button {} label: {
            Image(systemName: symbol)
                .font(.system(size: 12, weight: .medium))
                .frame(width: 30, height: 28)
        }
        .buttonStyle(.plain)
        .foregroundStyle(.tertiary)
        .disabled(true)
        .help("\(title) is unavailable until a device is connected")
    }
}
