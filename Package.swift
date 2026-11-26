// swift-tools-version: 5.9

import PackageDescription

// Cynopta iOS SDK 1.0.24 (build 25): the five binary xcframeworks attached to this version's GitHub
// release. Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Package.swift.template;
// don't edit it here.

let releaseURL = "https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.24"

let package = Package(
    name: "Cynopta",
    platforms: [
        .iOS("12.0")
    ],
    products: [
        .library(
            name: "Cynopta",
            targets: ["CynoptaKit", "CynoptaConfigKit", "CynoptaMetricsKit", "CynoptaReportKit", "CynoptaAppKit"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "CynoptaKit",
            url: "\(releaseURL)/CynoptaKit.xcframework.zip",
            checksum: "16f019d4567ce2720592f10a2eaa3f9b2f2f2b92aeec1e2f57f21740bca5776f"
        ),
        .binaryTarget(
            name: "CynoptaConfigKit",
            url: "\(releaseURL)/CynoptaConfigKit.xcframework.zip",
            checksum: "cb20e1bf79df3d9aeed675ce5ba3a5cbb5bdce1d86cc96fed0284eebe9765d09"
        ),
        .binaryTarget(
            name: "CynoptaMetricsKit",
            url: "\(releaseURL)/CynoptaMetricsKit.xcframework.zip",
            checksum: "6f8dd4f8c5ee4c30087f5a829c0a98b03735abd6e60ab15158bd2026e4aaeb40"
        ),
        .binaryTarget(
            name: "CynoptaReportKit",
            url: "\(releaseURL)/CynoptaReportKit.xcframework.zip",
            checksum: "3385cdb377e99cf91ad56bd00db2d06080950152b6530c4a1be1af870382f511"
        ),
        .binaryTarget(
            name: "CynoptaAppKit",
            url: "\(releaseURL)/CynoptaAppKit.xcframework.zip",
            checksum: "6a07d011bf1bc18e4cb2b6d1e29c4102466051c9d3f4bc66ce182e70ed12ca06"
        )
    ]
)
