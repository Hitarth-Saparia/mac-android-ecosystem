import SwiftUI

struct ConversationSidebar: View {
    let conversations: [Conversation]
    @Binding var selectedID: String?
    @Binding var searchText: String
    var searchFocused: FocusState<Bool>.Binding

    var body: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 18) {
                HStack(alignment: .firstTextBaseline) {
                    Text("Messages")
                        .font(.system(size: 25, weight: .bold, design: .rounded))
                    Spacer()
                    Image(systemName: "bubble.left.and.bubble.right.fill")
                        .font(.system(size: 16))
                        .foregroundStyle(.purple)
                        .accessibilityHidden(true)
                }

                ConversationSearchField(text: $searchText, focused: searchFocused)

                HStack(spacing: 7) {
                    Circle()
                        .fill(.secondary.opacity(0.65))
                        .frame(width: 7, height: 7)
                    Text("No phone connected")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 22)
            .padding(.bottom, 14)

            if conversations.isEmpty {
                ContentUnavailableView(
                    "No Conversations",
                    systemImage: "bubble.left.and.bubble.right",
                    description: Text("Connect an Android phone to see its SMS conversations here.")
                )
                .padding(.horizontal, 8)
                Spacer(minLength: 0)
            } else {
                ScrollView {
                    LazyVStack(spacing: 4) {
                        ForEach(conversations) { conversation in
                            Button {
                                withAnimation(.easeInOut(duration: 0.18)) {
                                    selectedID = conversation.id
                                }
                            } label: {
                                ConversationRow(
                                    conversation: conversation,
                                    isSelected: selectedID == conversation.id
                                )
                                .contentShape(RoundedRectangle(cornerRadius: 12))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 10)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(.regularMaterial)
    }
}

private struct ConversationRow: View {
    let conversation: Conversation
    let isSelected: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 11) {
            AvatarView(initials: conversation.initials, size: 40)

            VStack(alignment: .leading, spacing: 5) {
                HStack(alignment: .firstTextBaseline, spacing: 6) {
                    Text(conversation.displayName)
                        .font(.system(size: 13, weight: .semibold))
                        .lineLimit(1)
                    Spacer(minLength: 0)
                    Text(conversation.updatedAt, format: .dateTime.hour().minute())
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(.secondary)
                        .fixedSize()
                }
                Text(conversation.latestMessage)
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
            }
            if conversation.unreadCount > 0 {
                Circle()
                    .fill(Color.mint)
                    .frame(width: 7, height: 7)
                    .padding(.top, 5)
                    .accessibilityLabel("\(conversation.unreadCount) unread")
            }
        }
        .padding(10)
        .background {
            if isSelected {
                RoundedRectangle(cornerRadius: 12)
                    .fill(.purple.opacity(0.16))
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .strokeBorder(.purple.opacity(0.2), lineWidth: 1)
                    }
            }
        }
    }
}
