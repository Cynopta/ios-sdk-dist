// swift-tools-version: 5.9

import PackageDescription

// Cynopta iOS SDK 1.0.30 (build 31): the four binary xcframeworks attached to this version's GitHub
// release. Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Package.swift.template;
// don't edit it here.

let releaseURL = "https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.30"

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
            checksum: "e3dfa5a6a6bbe4fff772d0c9d5d2383adc88f1463b3c9d51cc140c79b79bf0d2"
        ),
        .binaryTarget(
            name: "CynoptaMetricsKit",
            url: "\(releaseURL)/CynoptaMetricsKit.xcframework.zip",
            checksum: "aa961b8bd23e464c9509cbf3876bad317f1f8deeae921ee522f00baef8140be2"
        ),
        .binaryTarget(
            name: "CynoptaReportKit",
            url: "\(releaseURL)/CynoptaReportKit.xcframework.zip",
            checksum: "74fe50620c2f96f13f5c2e124cacdf4f23cf19d7a32ed8b2f04cbf68666f3c63"
        ),
        .binaryTarget(
            name: "CynoptaAppKit",
            url: "\(releaseURL)/CynoptaAppKit.xcframework.zip",
            checksum: "1cfa2651464ebc6742d8c57055ad480d5e9e8ed79c9f43e7769bd443602f59ed"
        )
    ]
)
