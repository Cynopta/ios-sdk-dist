// swift-tools-version: 5.9

import PackageDescription

// Cynopta iOS SDK 1.0.29 (build 30): the four binary xcframeworks attached to this version's GitHub
// release. Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Package.swift.template;
// don't edit it here.

let releaseURL = "https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.29"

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
            checksum: "28bb7000cacf2d5a240cbe1d1a4f32a4c93e226ecee9cb08b672e11a7bac1ae1"
        ),
        .binaryTarget(
            name: "CynoptaMetricsKit",
            url: "\(releaseURL)/CynoptaMetricsKit.xcframework.zip",
            checksum: "59d41ea24928c1b70ee8e80fcdb4bf114cc26bb9658a774abc0a037ac56b5c40"
        ),
        .binaryTarget(
            name: "CynoptaReportKit",
            url: "\(releaseURL)/CynoptaReportKit.xcframework.zip",
            checksum: "b3d613e2cdca55e0390377ab6d16255ad82c3a00faca431bbe2906c1bc8374c2"
        ),
        .binaryTarget(
            name: "CynoptaAppKit",
            url: "\(releaseURL)/CynoptaAppKit.xcframework.zip",
            checksum: "c85e93c2571364aab70a3739df512675f707447605f00feb0fd4cda3bf490420"
        )
    ]
)
