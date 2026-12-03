// swift-tools-version: 5.9

import PackageDescription

// Cynopta iOS SDK 1.0.27 (build 28): the four binary xcframeworks attached to this version's GitHub
// release. Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Package.swift.template;
// don't edit it here.

let releaseURL = "https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.27"

let package = Package(
    name: "Cynopta",
    platforms: [
        .iOS("12.0")
    ],
    products: [
        .library(
            name: "Cynopta",
            targets: ["CynoptaKit", "CynoptaMetricsKit", "CynoptaReportKit", "CynoptaAppKit"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "CynoptaKit",
            url: "\(releaseURL)/CynoptaKit.xcframework.zip",
            checksum: "5f413c2dd4d7b185ba62de11da97a7187d48a3f66a7eb0cf021f0764dc51c60d"
        ),
        .binaryTarget(
            name: "CynoptaMetricsKit",
            url: "\(releaseURL)/CynoptaMetricsKit.xcframework.zip",
            checksum: "66a4f39913bbf3036094a6e505890811b83fe2120b350c624410bc7205f3ce8e"
        ),
        .binaryTarget(
            name: "CynoptaReportKit",
            url: "\(releaseURL)/CynoptaReportKit.xcframework.zip",
            checksum: "ff445cedc77da829c76f1e822b46e71ee0240c5e8dc182ae1e5886aba9723253"
        ),
        .binaryTarget(
            name: "CynoptaAppKit",
            url: "\(releaseURL)/CynoptaAppKit.xcframework.zip",
            checksum: "5da2f2f6c5be75bf0b307fa2dc6dff0a5543c7528f19bd563f2a2f64f23dfe27"
        )
    ]
)
