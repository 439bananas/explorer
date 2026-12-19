// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "Explorer",
    platforms: [.iOS(.v26)],
    targets: [
        .executableTarget(
            name: "Explorer",
            path: "."
        )
    ]
)
