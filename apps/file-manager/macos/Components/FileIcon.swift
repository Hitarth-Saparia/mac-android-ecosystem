import SwiftUI

struct FileIcon: View {
    let file: RemoteFile

    private var symbol: String {
        if file.kind == .folder { return "folder.fill" }
        switch file.contentType {
        case "image/jpeg", "image/png", "image/heic": "photo.fill"
        case "application/pdf": "doc.richtext"
        case let type? where type.hasPrefix("audio/"): "waveform"
        case let type? where type.hasPrefix("video/"): "film"
        default: "doc"
        }
    }

    private var tint: Color {
        if file.kind == .folder { return .mirrorPurple }
        switch file.contentType {
        case "application/pdf": .red.opacity(0.8)
        case let type? where type.hasPrefix("image/"): .mirrorMint
        case let type? where type.hasPrefix("audio/"): .orange
        case let type? where type.hasPrefix("video/"): .pink
        default: .secondary
        }
    }

    var body: some View {
        Image(systemName: symbol)
            .font(.system(size: 16, weight: .medium))
            .foregroundStyle(tint)
            .frame(width: 25)
            .accessibilityHidden(true)
    }
}

private extension Color {
    static let mirrorPurple = Color(red: 0.68, green: 0.52, blue: 0.96)
    static let mirrorMint = Color(red: 0.38, green: 0.82, blue: 0.69)
}
