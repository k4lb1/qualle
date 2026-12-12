// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Qualle",
    platforms: [.macOS(.v15)],
    targets: [
        .executableTarget(
            name: "Qualle",
            path: "Sources/Qualle",
            swiftSettings: [.swiftLanguageMode(.v5)]
        )
    ]
)
