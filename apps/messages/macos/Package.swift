// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Messages",
    platforms: [.macOS(.v14)],
    products: [
        .executable(name: "Messages", targets: ["Messages"])
    ],
    targets: [
        .executableTarget(
            name: "Messages",
            path: ".",
            exclude: ["Tests", "Resources", ".build"]
        )
    ]
)
