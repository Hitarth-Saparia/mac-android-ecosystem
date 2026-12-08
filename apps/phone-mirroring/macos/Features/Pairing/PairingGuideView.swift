import SwiftUI

private struct PairingStep: Identifiable {
    let number: String
    let title: String
    let detail: String

    var id: String { number }
}

struct PairingGuideView: View {
    @Environment(\.dismiss) private var dismiss

    private let steps = [
        PairingStep(number: "1", title: "Use the same Wi-Fi", detail: "Connect your Mac and Android phone to the same trusted local network. Guest Wi-Fi may block device discovery."),
        PairingStep(number: "2", title: "Enable Wireless debugging", detail: "On Android 11 or later, enable Developer options, then turn on Wireless debugging in system settings."),
        PairingStep(number: "3", title: "Approve pairing on your phone", detail: "Android will show a pairing code. Pairing gives this Mac debugging access until you forget or revoke it on the phone.")
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("Prepare wireless pairing")
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                    Text("A cable is not required. Android must approve this Mac.")
                        .font(.system(size: 12))
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(.secondary)
                        .frame(width: 28, height: 28)
                        .background(.quaternary, in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Close pairing guide")
            }

            VStack(alignment: .leading, spacing: 15) {
                ForEach(steps) { step in
                    HStack(alignment: .top, spacing: 12) {
                        Text(step.number)
                            .font(.system(size: 11, weight: .bold))
                            .foregroundStyle(Color.mirrorPurple)
                            .frame(width: 25, height: 25)
                            .background(Color.mirrorPurple.opacity(0.14), in: Circle())
                        VStack(alignment: .leading, spacing: 4) {
                            Text(step.title)
                                .font(.system(size: 12, weight: .semibold))
                            Text(step.detail)
                                .font(.system(size: 11))
                                .foregroundStyle(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
            }

            Spacer(minLength: 0)

            Label("Pairing is not implemented in this milestone. This guide will not access your phone.", systemImage: "info.circle")
                .font(.system(size: 11))
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.quaternary.opacity(0.65), in: RoundedRectangle(cornerRadius: 10))

            HStack {
                Spacer()
                Button("Done") {
                    dismiss()
                }
                .keyboardShortcut(.defaultAction)
            }
        }
        .padding(24)
        .background(.regularMaterial)
    }
}
