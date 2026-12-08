#if DEBUG
import Foundation

enum PreviewFixtures {
    static let conversations = [
        Conversation(
            id: "preview-1",
            displayName: "Maya Chen",
            phoneNumber: "+1 (415) 555-0134",
            initials: "MC",
            latestMessage: "Made it home. Thanks for tonight!",
            updatedAt: .now.addingTimeInterval(-240),
            unreadCount: 2
        ),
        Conversation(
            id: "preview-2",
            displayName: "Jordan Lee",
            phoneNumber: "+1 (415) 555-0182",
            initials: "JL",
            latestMessage: "Are we still on for Saturday?",
            updatedAt: .now.addingTimeInterval(-3_600),
            unreadCount: 0
        ),
        Conversation(
            id: "preview-3",
            displayName: "Studio Group",
            phoneNumber: "3 participants",
            initials: "SG",
            latestMessage: "Maya: The new mockups look great",
            updatedAt: .now.addingTimeInterval(-86_400),
            unreadCount: 0
        )
    ]

    static let messagesByConversation: [String: [ChatMessage]] = [
        "preview-1": [
            ChatMessage(
                id: "preview-message-1",
                text: "That little ramen place was such a good find.",
                timestamp: .now.addingTimeInterval(-1_200),
                direction: .incoming,
                deliveryState: .unknown
            ),
            ChatMessage(
                id: "preview-message-2",
                text: "We should go back next week.",
                timestamp: .now.addingTimeInterval(-900),
                direction: .outgoing,
                deliveryState: .unknown
            ),
            ChatMessage(
                id: "preview-message-3",
                text: "Made it home. Thanks for tonight!",
                timestamp: .now.addingTimeInterval(-240),
                direction: .incoming,
                deliveryState: .unknown
            )
        ]
    ]
}
#endif
