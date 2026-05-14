// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "LibmobiSPM",
    products: [
        .library(name: "CLibmobi", targets: ["CLibmobi"]),
    ],
    targets: [
        .target(
            name: "CLibmobi",
            path: "Sources/CLibmobi",
            publicHeadersPath: "include",
            cSettings: [
                .define("USE_ENCRYPTION"),
                .headerSearchPath("include"),
                .unsafeFlags(["-w"]),
            ]
        ),
    ]
)
