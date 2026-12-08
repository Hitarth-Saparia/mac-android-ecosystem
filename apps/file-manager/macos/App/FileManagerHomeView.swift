import SwiftUI

struct FileManagerHomeView: View {
    let entries: [RemoteFile]
    let previewMode: Bool

    @State private var location: FileLocation? = .internalStorage
    @State private var showingPairing = false
    @State private var showingTransfers = false

    init(entries: [RemoteFile] = [], previewMode: Bool = false) {
        self.entries = entries
        self.previewMode = previewMode
    }

    var body: some View {
        NavigationSplitView {
            DeviceSidebar(location: $location) {
                showingPairing = true
            }
        } detail: {
            VStack(spacing: 0) {
                HStack(spacing: 12) {
                    Button {} label: {
                        Image(systemName: "chevron.left")
                    }
                    .disabled(true)
                    .help("Back is unavailable while disconnected")

                    Button {} label: {
                        Image(systemName: "chevron.right")
                    }
                    .disabled(true)
                    .help("Forward is unavailable while disconnected")

                    Divider()
                        .frame(height: 18)

                    HStack(spacing: 7) {
                        Image(systemName: location.symbol)
                            .foregroundStyle(.purple)
                        Text(location.title)
                            .font(.system(size: 12, weight: .medium))
                    }

                    Spacer()

                    Button {} label: {
                        Label("New Folder", systemImage: "folder.badge.plus")
                    }
                    .disabled(true)
                    .help("Folder operations are unavailable until a device is connected")

                    Button {} label: {
                        Label("Upload", systemImage: "arrow.up.doc")
                    }
                    .disabled(true)
                    .help("Transfers are unavailable until a device is connected")

                    Button {
                        showingPairing = true
                    } label: {
                        Label("Pair Device", systemImage: "plus")
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.purple)

                    Button {
                        withAnimation(.easeInOut(duration: 0.18)) {
                            showingTransfers.toggle()
                        }
                    } label: {
                        Image(systemName: "arrow.left.arrow.right")
                    }
                    .help(showingTransfers ? "Hide transfer panel" : "Show transfer panel")
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(.bar)

                Divider()

                HStack(spacing: 0) {
                    FileBrowserView(
                        entries: entries,
                        previewMode: previewMode,
                        location: location ?? .internalStorage
                    )
                    if showingTransfers {
                        Divider()
                        TransferPanel()
                            .transition(.move(edge: .trailing).combined(with: .opacity))
                    }
                }
            }
        }
        .navigationSplitViewStyle(.balanced)
        .sheet(isPresented: $showingPairing) {
            PairingGuideView()
        }
    }
}

#if DEBUG
#Preview("Disconnected — empty files") {
    FileManagerHomeView()
}

#Preview("UI preview — sample data only") {
    FileManagerHomeView(entries: PreviewFiles.entries, previewMode: true)
}
#endif
