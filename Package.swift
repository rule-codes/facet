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
        .library(name: "Facet", targets: ["Facet"])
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

        .testTarget(
            name: "Facet Tests",
            dependencies: [
                .target(name: "Facet"),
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
