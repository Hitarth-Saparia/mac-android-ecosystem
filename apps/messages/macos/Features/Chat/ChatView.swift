import SwiftUI

struct ChatView: View {
    let conversation: Conversation
    let messages: [ChatMessage]
    @State private var draft = ""

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                AvatarView(initials: conversation.initials, size: 36)
                VStack(alignment: .leading, spacing: 2) {
                    Text(conversation.displayName)
                        .font(.system(size: 14, weight: .semibold))
                    Text(conversation.phoneNumber)
                        .font(.system(size: 11))
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "lock.open")
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
                Text("SMS")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 14)
            .background(.bar)

            Rectangle()
                .fill(.quaternary)
                .frame(height: 1)

            ScrollView {
                LazyVStack(spacing: 12) {
                    Text("Messages are shown here after an Android phone is connected.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .padding(.top, 18)

                    ForEach(messages) { message in
                        MessageBubble(message: message)
                    }
                }
                .padding(20)
            }
            .defaultScrollAnchor(.bottom)

            VStack(spacing: 8) {
                HStack(alignment: .bottom, spacing: 10) {
                    Button {} label: {
                        Image(systemName: "paperclip")
                            .font(.system(size: 16))
                            .frame(width: 34, height: 34)
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(.tertiary)
                    .disabled(true)
                    .help("Attachments are not available yet")

                    TextField("Write a message…", text: $draft, axis: .vertical)
                        .textFieldStyle(.plain)
                        .lineLimit(1...4)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 9)
                        .background(.quaternary, in: RoundedRectangle(cornerRadius: 14))
                        .accessibilityLabel("Message draft")

                    Button {} label: {
                        Image(systemName: "arrow.up")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 32, height: 32)
                            .background(.purple.opacity(0.55), in: Circle())
                    }
                    .buttonStyle(.plain)
                    .disabled(true)
                    .help("Sending is not available until an Android phone is connected")
                }

                Text("SMS is not end-to-end encrypted. Sending is not available yet.")
                    .font(.system(size: 10))
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(.regularMaterial)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

private struct MessageBubble: View {
    let message: ChatMessage

    private var isOutgoing: Bool {
        message.direction == .outgoing
    }

    var body: some View {
        HStack {
            if isOutgoing { Spacer(minLength: 60) }
            VStack(alignment: .leading, spacing: 5) {
                Text(message.text)
                    .font(.system(size: 13))
                    .fixedSize(horizontal: false, vertical: true)
                HStack(spacing: 5) {
                    Text(message.timestamp, format: .dateTime.hour().minute())
                    if isOutgoing {
                        Image(systemName: deliverySymbol)
                    }
                }
                .font(.system(size: 9))
                .foregroundStyle(isOutgoing ? .white.opacity(0.68) : .secondary)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 9)
            .foregroundStyle(isOutgoing ? .white : .primary)
            .background(
                isOutgoing ? Color.purple.opacity(0.9) : Color.primary.opacity(0.07),
                in: RoundedRectangle(cornerRadius: 15)
            )
            if !isOutgoing { Spacer(minLength: 60) }
        }
        .frame(maxWidth: .infinity)
    }

    private var deliverySymbol: String {
        switch message.deliveryState {
        case .unknown: "questionmark"
        case .sent: "checkmark"
        case .delivered: "checkmark"
        case .failed: "exclamationmark"
        }
    }
}
