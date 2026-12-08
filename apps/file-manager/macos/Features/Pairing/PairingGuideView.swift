import SwiftUI

struct PairingGuideView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("Connect an Android device")
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                    Text("Wireless pairing will use a trusted local network.")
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
                guideStep("1", title: "Use the same Wi-Fi", detail: "Connect your Mac and Android device to the same trusted local network.")
                guideStep("2", title: "Pair both apps", detail: "The phone and Mac will confirm each other's identity before any files are visible.")
                guideStep("3", title: "Choose folders on Android", detail: "Android's system picker will ask which folder this app may access.")
            }

            Spacer(minLength: 0)

            Label("Pairing and file access are not implemented yet. This guide will not connect to your devices or read files.", systemImage: "info.circle")
                .font(.system(size: 11))
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.quaternary.opacity(0.65), in: RoundedRectangle(cornerRadius: 10))

            HStack {
                Spacer()
                Button("Done") { dismiss() }
                    .keyboardShortcut(.defaultAction)
            }
        }
        .padding(24)
        .frame(width: 520, height: 390)
        .background(.regularMaterial)
    }

    private func guideStep(_ number: String, title: String, detail: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(number)
                .font(.system(size: 11, weight: .bold))
                .foregroundStyle(Color.purple)
                .frame(width: 25, height: 25)
                .background(Color.purple.opacity(0.14), in: Circle())
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 12, weight: .semibold))
                Text(detail)
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
            }
        }
    }
}
