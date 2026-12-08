import Foundation

struct Conversation: Identifiable, Hashable {
    let id: String
    let displayName: String
    let phoneNumber: String
    let initials: String
    let latestMessage: String
    let updatedAt: Date
    let unreadCount: Int
}

struct ChatMessage: Identifiable, Hashable {
    enum Direction: Hashable {
        case incoming
        case outgoing
    }

    enum DeliveryState: Hashable {
        case unknown
        case sent
        case delivered
        case failed
    }

    let id: String
    let text: String
    let timestamp: Date
    let direction: Direction
    let deliveryState: DeliveryState
}
