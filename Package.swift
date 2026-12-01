// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "orthant",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Orthant", targets: ["Orthant"]),

        .library(name: "Orthant Foundation Integration", targets: ["Orthant Foundation Integration"]),
        .library(name: "Orthant Test Support", targets: ["Orthant Test Support"]),
    ],
    dependencies: [

        .package(
            url: "https://github.com/rule-codes/direction",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/cardinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ordinal",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "Orthant",
            dependencies: [
                .product(name: "Direction", package: "direction"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Sources/Orthant"
        ),

        .target(
            name: "Orthant Foundation Integration",
            dependencies: [
                .target(name: "Orthant")
            ],
            path: "Sources/Orthant Foundation Integration"
        ),
        .target(
            name: "Orthant Test Support",
            dependencies: [
                .target(name: "Orthant"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Orthant Tests",
            dependencies: [
                .target(name: "Orthant"),
                .target(name: "Orthant Test Support"),
            ],
            path: "Tests/Orthant Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
