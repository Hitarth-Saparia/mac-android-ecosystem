// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MacDroidMirror",
    platforms: [.macOS(.v14)],
    products: [
        .executable(name: "MacDroidMirror", targets: ["MacDroidMirror"])
    ],
    targets: [
        .executableTarget(
            name: "MacDroidMirror",
            path: ".",
            exclude: ["Tests", "Resources", ".build"]
        )
    ]
)
