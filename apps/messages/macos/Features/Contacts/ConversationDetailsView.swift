import SwiftUI

struct ConversationDetailsView: View {
    let conversation: Conversation

    var body: some View {
        VStack(spacing: 18) {
            AvatarView(initials: conversation.initials, size: 68)
                .padding(.top, 24)

            VStack(spacing: 4) {
                Text(conversation.displayName)
                    .font(.system(size: 16, weight: .semibold))
                Text(conversation.phoneNumber)
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
            }

            Divider()
                .padding(.horizontal, 16)

            VStack(alignment: .leading, spacing: 14) {
                Label("Contact", systemImage: "person.crop.circle")
                    .font(.system(size: 12, weight: .semibold))
                Text("Contact details will be available after authorized synchronization.")
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
                Label("Shared media", systemImage: "photo.on.rectangle")
                    .font(.system(size: 12, weight: .semibold))
                    .padding(.top, 6)
                Text("No media has been synchronized.")
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 16)

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.regularMaterial)
    }
}
