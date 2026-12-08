import SwiftUI

struct MessagesHomeView: View {
    let conversations: [Conversation]
    let messagesByConversation: [String: [ChatMessage]]

    @State private var selectedID: String?
    @State private var searchText = ""
    @FocusState private var searchFocused: Bool

    init(
        conversations: [Conversation] = [],
        messagesByConversation: [String: [ChatMessage]] = [:]
    ) {
        self.conversations = conversations
        self.messagesByConversation = messagesByConversation
    }

    private var filteredConversations: [Conversation] {
        guard !searchText.isEmpty else { return conversations }
        return conversations.filter {
            $0.displayName.localizedCaseInsensitiveContains(searchText)
                || $0.phoneNumber.localizedCaseInsensitiveContains(searchText)
                || $0.latestMessage.localizedCaseInsensitiveContains(searchText)
        }
    }

    private var selectedConversation: Conversation? {
        conversations.first { $0.id == selectedID }
    }

    var body: some View {
        NavigationSplitView {
            ConversationSidebar(
                conversations: filteredConversations,
                selectedID: $selectedID,
                searchText: $searchText,
                searchFocused: $searchFocused
            )
            .navigationSplitViewColumnWidth(min: 220, ideal: 270, max: 330)
        } content: {
            if let conversation = selectedConversation {
                ChatView(
                    conversation: conversation,
                    messages: messagesByConversation[conversation.id, default: []]
                )
                .navigationSplitViewColumnWidth(min: 400, ideal: 620)
            } else {
                ContentUnavailableView(
                    "Select a Conversation",
                    systemImage: "bubble.left.and.bubble.right",
                    description: Text("Your selected conversation will appear here.")
                )
                .navigationSplitViewColumnWidth(min: 400, ideal: 620)
            }
        } detail: {
            if let conversation = selectedConversation {
                ConversationDetailsView(conversation: conversation)
                    .navigationSplitViewColumnWidth(min: 190, ideal: 230, max: 300)
            } else {
                ContentUnavailableView(
                    "Conversation Details",
                    systemImage: "person.crop.circle",
                    description: Text("Contact details will appear when a conversation is selected.")
                )
                .navigationSplitViewColumnWidth(min: 190, ideal: 230, max: 300)
            }
        }
        .navigationSplitViewStyle(.balanced)
        .onReceive(NotificationCenter.default.publisher(for: .focusConversationSearch)) { _ in
            searchFocused = true
        }
    }
}

#if DEBUG
#Preview("Empty app — no connected phone") {
    MessagesHomeView()
}

#Preview("Preview fixtures — not real messages") {
    MessagesHomeView(
        conversations: PreviewFixtures.conversations,
        messagesByConversation: PreviewFixtures.messagesByConversation
    )
}
#endif
