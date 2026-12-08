import SwiftUI

struct TransferPanel: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Transfers")
                .font(.system(size: 15, weight: .semibold, design: .rounded))
                .padding(.horizontal, 15)
                .padding(.top, 16)

            ContentUnavailableView(
                "No transfers",
                systemImage: "arrow.left.arrow.right",
                description: Text("Transfers will appear here after a real device connection is available.")
            )
            .font(.system(size: 11))
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .frame(width: 205)
        .background(.regularMaterial)
    }
}
