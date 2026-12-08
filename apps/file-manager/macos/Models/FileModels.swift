import Foundation

enum FileLocation: String, CaseIterable, Hashable, Identifiable {
    case internalStorage
    case downloads
    case documents
    case pictures
    case movies
    case music

    var id: String { rawValue }

    var title: String {
        switch self {
        case .internalStorage: "Internal storage"
        case .downloads: "Downloads"
        case .documents: "Documents"
        case .pictures: "Pictures"
        case .movies: "Movies"
        case .music: "Music"
        }
    }

    var symbol: String {
        switch self {
        case .internalStorage: "internaldrive"
        case .downloads: "arrow.down.circle"
        case .documents: "doc.text"
        case .pictures: "photo"
        case .movies: "film"
        case .music: "music.note"
        }
    }
}

struct RemoteFile: Identifiable, Hashable {
    enum Kind: Hashable {
        case folder
        case file
    }

    let id: String
    let name: String
    let kind: Kind
    let sizeInBytes: Int64
    let modifiedAt: Date
    let contentType: String?

    var sizeLabel: String {
        guard kind == .file else { return "—" }
        return ByteCountFormatter.string(fromByteCount: sizeInBytes, countStyle: .file)
    }
}
