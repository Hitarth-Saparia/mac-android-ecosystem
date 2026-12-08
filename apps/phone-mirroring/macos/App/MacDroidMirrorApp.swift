import SwiftUI

@main
struct MacDroidMirrorApp: App {
    var body: some Scene {
        WindowGroup {
            MirrorRootView()
                .frame(minWidth: 960, minHeight: 640)
        }
        .defaultSize(width: 1240, height: 820)
    }
}
