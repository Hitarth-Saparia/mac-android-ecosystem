import Foundation

enum MirrorConnectionState: Hashable {
    case disconnected
    case pairing
    case connected
    case streaming
    case reconnecting
}

struct MirrorDevice: Identifiable, Hashable {
    let id: String
    let name: String
    let model: String?
    let state: MirrorConnectionState
}
