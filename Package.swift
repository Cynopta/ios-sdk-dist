// swift-tools-version: 5.9

import PackageDescription

// Cynopta iOS SDK 1.0.31 (build 32): the four binary xcframeworks attached to this version's GitHub
// release. Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Package.swift.template;
// don't edit it here.

let releaseURL = "https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.31"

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
            checksum: "f9cd986eadb6ba002a32d0aebe788ecc84c21dc1241bb24dde71d93938d51172"
        ),
        .binaryTarget(
            name: "CynoptaMetricsKit",
            url: "\(releaseURL)/CynoptaMetricsKit.xcframework.zip",
            checksum: "44e479bc7a4f1e166a772e59e2b8a6842b7c7d4379ca224b60130cfb9e3791dc"
        ),
        .binaryTarget(
            name: "CynoptaReportKit",
            url: "\(releaseURL)/CynoptaReportKit.xcframework.zip",
            checksum: "fc95c35c20b486ad3e2177f1d4270a72b18b50beb5abaf5e35f9f2916cf79320"
        ),
        .binaryTarget(
            name: "CynoptaAppKit",
            url: "\(releaseURL)/CynoptaAppKit.xcframework.zip",
            checksum: "00a7cbbf95ecf644be49d1af8b6ae9a39541f82651492f5ee7aab4e4cee1d6f3"
        )
    ]
)
