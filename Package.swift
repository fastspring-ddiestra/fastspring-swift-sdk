// swift-tools-version: 5.7

import PackageDescription

let package = Package(
    name: "DFS",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .tvOS(.v15),
        .watchOS(.v8)
    ],
    products: [
        .library(
            name: "DFS",
            targets: ["DFS"]
        )
    ],
    dependencies: [],
    targets: [
        .target(
            name: "DFS",
            path: "Sources"
        ),
        .testTarget(
            name: "DFSTests",
            dependencies: ["DFS"],
            path: "Tests"
        )
    ]
)
