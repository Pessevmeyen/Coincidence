// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Components",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "Components",
            targets: ["Components"]),
    ],
    dependencies: [
        .package(name: "Extensions", path: "../Extensions"),
        .package(name: "API", path: "../API")
    ],
    targets: [
        .target(
            name: "Components",
            dependencies: [
                "Extensions", "API"
            ]
        ),
        .testTarget(
            name: "ComponentsTests",
            dependencies: ["Components"]),
    ]
)
