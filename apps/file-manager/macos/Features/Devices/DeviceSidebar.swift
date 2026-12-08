import SwiftUI

struct DeviceSidebar: View {
    @Binding var location: FileLocation?
    let onPairDevice: () -> Void

    var body: some View {
        List(selection: $location) {
            Section("Devices") {
                VStack(alignment: .leading, spacing: 8) {
                    Label("No device connected", systemImage: "externaldrive.badge.questionmark")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(.secondary)
                    Button("Pair Android device", action: onPairDevice)
                        .buttonStyle(.link)
                        .font(.system(size: 11))
                }
                .padding(.vertical, 5)
                .tag(Optional<FileLocation>.none)
            }

            Section("Browse") {
                ForEach(FileLocation.allCases) { item in
                    Label(item.title, systemImage: item.symbol)
                        .tag(Optional(item))
                }
            }
        }
        .listStyle(.sidebar)
        .navigationTitle("MacDroid Files")
        .navigationSplitViewColumnWidth(min: 200, ideal: 235, max: 285)
    }
}
