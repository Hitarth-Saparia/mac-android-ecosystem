import SwiftUI

struct DeviceSidebar: View {
    let onPair: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 11) {
                Image(systemName: "rectangle.on.rectangle")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(Color.mirrorPurple)
                    .frame(width: 38, height: 38)
                    .background(Color.mirrorPurple.opacity(0.14), in: RoundedRectangle(cornerRadius: 12))

                VStack(alignment: .leading, spacing: 2) {
                    Text("MacDroid")
                        .font(.system(size: 14, weight: .semibold))
                    Text("MIRROR")
                        .font(.system(size: 9, weight: .bold, design: .rounded))
                        .tracking(1.4)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal, 18)
            .padding(.top, 22)
            .padding(.bottom, 28)

            HStack {
                Text("DEVICES")
                    .font(.system(size: 10, weight: .bold))
                    .tracking(1.2)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("0")
                    .font(.system(size: 10, weight: .medium, design: .rounded))
                    .foregroundStyle(.tertiary)
            }
            .padding(.horizontal, 18)
            .padding(.bottom, 12)

            ContentUnavailableView(
                "No paired devices",
                systemImage: "iphone.slash",
                description: Text("Pair an Android phone on the same Wi-Fi network to get started.")
            )
            .padding(.horizontal, 4)

            Spacer(minLength: 10)

            Button(action: onPair) {
                Label("Set Up Wireless Pairing", systemImage: "plus")
                    .font(.system(size: 12, weight: .semibold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .foregroundStyle(.white)
                    .background(Color.mirrorPurple.gradient, in: RoundedRectangle(cornerRadius: 10))
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 14)
            .padding(.bottom, 16)

            HStack(spacing: 8) {
                Circle()
                    .fill(.secondary.opacity(0.6))
                    .frame(width: 7, height: 7)
                Text("Local network · disconnected")
                    .font(.system(size: 10))
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 18)
            .padding(.bottom, 18)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.regularMaterial)
    }
}
