// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "TreeSitterEex",
    products: [
        .library(name: "TreeSitterEex", targets: ["TreeSitterEex"]),
    ],
    dependencies: [
        .package(url: "https://github.com/ChimeHQ/SwiftTreeSitter", from: "0.8.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterEex",
            dependencies: [],
            path: ".",
            sources: [
                "src/parser.c",
                // NOTE: if your language has an external scanner, add it here.
            ],
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .testTarget(
            name: "TreeSitterEexTests",
            dependencies: [
                "SwiftTreeSitter",
                "TreeSitterEex",
            ],
            path: "bindings/swift/TreeSitterEexTests"
        )
    ],
    cLanguageStandard: .c11
)
