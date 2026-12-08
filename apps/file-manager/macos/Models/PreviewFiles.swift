#if DEBUG
import Foundation

enum PreviewFiles {
    static let entries = [
        RemoteFile(
            id: "preview-folder-downloads",
            name: "Downloads",
            kind: .folder,
            sizeInBytes: 0,
            modifiedAt: .now.addingTimeInterval(-3_600),
            contentType: nil
        ),
        RemoteFile(
            id: "preview-folder-documents",
            name: "Documents",
            kind: .folder,
            sizeInBytes: 0,
            modifiedAt: .now.addingTimeInterval(-86_400),
            contentType: nil
        ),
        RemoteFile(
            id: "preview-image",
            name: "mountain-trail.jpg",
            kind: .file,
            sizeInBytes: 3_842_110,
            modifiedAt: .now.addingTimeInterval(-7_200),
            contentType: "image/jpeg"
        ),
        RemoteFile(
            id: "preview-pdf",
            name: "trip-notes.pdf",
            kind: .file,
            sizeInBytes: 1_204_876,
            modifiedAt: .now.addingTimeInterval(-172_800),
            contentType: "application/pdf"
        ),
        RemoteFile(
            id: "preview-audio",
            name: "voice-memo.m4a",
            kind: .file,
            sizeInBytes: 6_291_456,
            modifiedAt: .now.addingTimeInterval(-604_800),
            contentType: "audio/mp4"
        )
    ]
}
#endif
