// swift-tools-version: 6.0
// swiftanvil-example-cli — Example CLI tool with ArgumentParser

import PackageDescription

let package = Package(
    name: "WordCounter",
    platforms: [.macOS(.v15)],
    products: [
        .executable(name: "wordcounter", targets: ["WordCounter"]),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.5.0"),
    ],
    targets: [
        .executableTarget(
            name: "WordCounter",
            dependencies: [
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ]
        ),
        .testTarget(
            name: "WordCounterTests",
            dependencies: ["WordCounter"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
