// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "oci-distribution",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "OCI Distribution", targets: ["OCI Distribution"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/oci-image.git", branch: "main")
    ],
    targets: [
        .target(
            name: "OCI Distribution",
            dependencies: [.product(name: "OCI Image", package: "oci-image")]
        ),
        .testTarget(
            name: "OCI Distribution Tests",
            dependencies: [.target(name: "OCI Distribution")]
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
