// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MacDroidFiles",
    platforms: [.macOS(.v14)],
    products: [
        .executable(name: "MacDroidFiles", targets: ["MacDroidFiles"])
    ],
    targets: [
        .executableTarget(
            name: "MacDroidFiles",
            path: ".",
            exclude: ["Tests", "Resources", ".build"]
        )
    ]
)
