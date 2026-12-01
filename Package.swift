// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "facet",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Facet", targets: ["Facet"]),

        .library(name: "Facet Foundation Integration", targets: ["Facet Foundation Integration"]),
        .library(name: "Facet Test Support", targets: ["Facet Test Support"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
        .package(url: "https://github.com/rule-codes/index", branch: "main"),

        .package(
            url: "https://github.com/rule-codes/axis",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/cardinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/direction",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/finite",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ordinal",
            branch: "main"
        ),
    ],
    targets: [
        .testTarget(
            name: "Facet Finite Integration Tests",
            dependencies: [
                .target(name: "Facet"),
                .target(name: "Facet Test Support"),
                .product(name: "Axis", package: "axis"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Direction", package: "direction"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Index", package: "index"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Facet Finite Integration Tests"
        ),
        .target(
            name: "Facet",
            dependencies: [
                .product(name: "Index", package: "index"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Axis", package: "axis"),
                .product(name: "Direction", package: "direction"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Sources/Facet"
        ),

        .target(
            name: "Facet Foundation Integration",
            dependencies: [
                .target(name: "Facet")
            ],
            path: "Sources/Facet Foundation Integration"
        ),
        .target(
            name: "Facet Test Support",
            dependencies: [
                .target(name: "Facet"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Facet Tests",
            dependencies: [
                .target(name: "Facet"),
                .target(name: "Facet Test Support"),
                .product(name: "Finite", package: "finite"),
            ],
            path: "Tests/Facet Tests"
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
