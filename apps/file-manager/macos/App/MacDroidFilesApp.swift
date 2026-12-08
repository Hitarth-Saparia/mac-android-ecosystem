import SwiftUI

@main
struct MacDroidFilesApp: App {
    var body: some Scene {
        WindowGroup {
            FileManagerHomeView()
                .frame(minWidth: 900, minHeight: 600)
        }
        .defaultSize(width: 1180, height: 760)
    }
}
