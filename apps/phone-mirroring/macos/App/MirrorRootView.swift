import SwiftUI

struct MirrorRootView: View {
    @State private var showingPairingGuide = false

    var body: some View {
        NavigationSplitView {
            DeviceSidebar {
                showingPairingGuide = true
            }
            .navigationSplitViewColumnWidth(min: 220, ideal: 260, max: 320)
        } detail: {
            VStack(spacing: 0) {
                MirrorToolbar(onPair: { showingPairingGuide = true })
                Divider()
                MirrorCanvasView()
                ConnectionStatusBar()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(nsColor: .windowBackgroundColor))
        }
        .navigationSplitViewStyle(.balanced)
        .sheet(isPresented: $showingPairingGuide) {
            PairingGuideView()
                .frame(width: 540, height: 480)
        }
    }
}

#Preview {
    MirrorRootView()
}
