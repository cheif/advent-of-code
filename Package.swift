// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "advent-of-code",
    platforms: [
        .macOS(.v15)
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-algorithms", from: "1.2.0"),
        .package(url: "https://github.com/apple/swift-crypto", from: "1.0.0"),
    ],
    targets: [
        .executableTarget(
            name: "AdventOfCode",
            dependencies: [
                "Shared",
                "AOC2016",
                "AOC2022",
                "AOC2023",
                "AOC2024",
                "AOC2025",
                "AOC2026",
            ]
        ),
        .target(
            name: "AOC2016",
            dependencies: [
                "Shared",
                .product(name: "Algorithms", package: "swift-algorithms"),
            ],
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "AOC2016Tests",
            dependencies: [
                "AOC2016"
            ]
        ),
        .target(
            name: "AOC2022",
            dependencies: ["Shared"],
            path: "Sources/2022"
        ),
        .target(
            name: "AOC2023",
            dependencies: [
                "Shared",
                .product(name: "Algorithms", package: "swift-algorithms"),
            ]
        ),
        .testTarget(
            name: "AOC2023Tests",
            dependencies: [
                "AOC2023"
            ]
        ),
        .target(
            name: "AOC2024",
            dependencies: [
                "Shared",
                .product(name: "Algorithms", package: "swift-algorithms"),
            ],
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "AOC2024Tests",
            dependencies: [
                "AOC2024"
            ]
        ),
        .target(
            name: "AOC2025",
            dependencies: [
                "Shared",
                .product(name: "Algorithms", package: "swift-algorithms"),
            ],
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "AOC2025Tests",
            dependencies: [
                "AOC2025"
            ]
        ),
        .target(
            name: "AOC2026",
            dependencies: [
                "Shared",
                .product(name: "Algorithms", package: "swift-algorithms"),
            ],
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "AOC2026Tests",
            dependencies: [
                "AOC2026"
            ]
        ),
        .target(
            name: "Shared",
            dependencies: [
                .product(name: "Crypto", package: "swift-crypto"),
            ]
        ),
        .testTarget(
            name: "AdventOfCodeTests",
            dependencies: [
                "AdventOfCode"
            ]
        ),
    ]
)
