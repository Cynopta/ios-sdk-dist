// swift-tools-version: 5.9

import PackageDescription

// Cynopta iOS SDK 1.0.32 (build 33): the four binary xcframeworks attached to this version's GitHub
// release. Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Package.swift.template;
// don't edit it here.

let releaseURL = "https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.32"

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
            checksum: "4a1955550ac4741ec1770e0dd70512f1fe5796d63a96dadfd3b988f9a2ccfc38"
        ),
        .binaryTarget(
            name: "CynoptaMetricsKit",
            url: "\(releaseURL)/CynoptaMetricsKit.xcframework.zip",
            checksum: "0da6c24006fb01708e1439c15669c31d309510f2bca4750a6f0f50c30e14d2b5"
        ),
        .binaryTarget(
            name: "CynoptaReportKit",
            url: "\(releaseURL)/CynoptaReportKit.xcframework.zip",
            checksum: "5da06fc5da6a27ca46b5badff3bfbfff367a13c2e0283b914a2f29dc1c35d587"
        ),
        .binaryTarget(
            name: "CynoptaAppKit",
            url: "\(releaseURL)/CynoptaAppKit.xcframework.zip",
            checksum: "f2a71e6278d800f628d24f221614a7fce2cc6f12ce21db88d372a3623f2f10a2"
        )
    ]
)
