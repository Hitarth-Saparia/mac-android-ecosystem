import SwiftUI

@main
struct MessagesApp: App {
    var body: some Scene {
        WindowGroup {
            MessagesHomeView()
                .frame(minWidth: 960, minHeight: 620)
        }
        .commands {
            CommandGroup(after: .textEditing) {
                Button("Search Conversations") {
                    NotificationCenter.default.post(name: .focusConversationSearch, object: nil)
                }
                .keyboardShortcut("f", modifiers: .command)
            }
        }
    }
}

extension Notification.Name {
    static let focusConversationSearch = Notification.Name("focusConversationSearch")
}
