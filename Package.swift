// swift-tools-version: 5.9

import PackageDescription

// Cynopta iOS SDK 1.0.28 (build 29): the four binary xcframeworks attached to this version's GitHub
// release. Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Package.swift.template;
// don't edit it here.

let releaseURL = "https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.28"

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
            checksum: "8a936b6332ae063891a520d986c397f6a0320c682d77804d13d64eb76edc4781"
        ),
        .binaryTarget(
            name: "CynoptaMetricsKit",
            url: "\(releaseURL)/CynoptaMetricsKit.xcframework.zip",
            checksum: "5281e5805c3ac15d54997f717d7e626e90d30755053d07b3bc6927b3c2e39a47"
        ),
        .binaryTarget(
            name: "CynoptaReportKit",
            url: "\(releaseURL)/CynoptaReportKit.xcframework.zip",
            checksum: "f323b2e906e31b3f616205ca19d3b35535c3605ccf1d57eae7296abfcee0b7e9"
        ),
        .binaryTarget(
            name: "CynoptaAppKit",
            url: "\(releaseURL)/CynoptaAppKit.xcframework.zip",
            checksum: "8d2660204d2616e796995fdb63abc57ab88b8c52abceb27792d21a72d1e8aa6e"
        )
    ]
)
