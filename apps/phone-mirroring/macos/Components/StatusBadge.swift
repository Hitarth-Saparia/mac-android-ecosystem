import SwiftUI

struct StatusBadge: View {
    let title: String
    let color: Color
    var symbol: String = "circle.fill"

    var body: some View {
        HStack(spacing: 7) {
            Image(systemName: symbol)
                .font(.system(size: 7, weight: .bold))
            Text(title)
                .font(.system(size: 11, weight: .medium))
        }
        .foregroundStyle(color)
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(color.opacity(0.1), in: Capsule())
    }
}

extension Color {
    static let mirrorPurple = Color(red: 0.68, green: 0.52, blue: 0.96)
    static let mirrorMint = Color(red: 0.38, green: 0.88, blue: 0.72)
}
