// swift-tools-version: 5.9

import PackageDescription

// Cynopta iOS SDK 1.0.26 (build 27): the four binary xcframeworks attached to this version's GitHub
// release. Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Package.swift.template;
// don't edit it here.

let releaseURL = "https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.26"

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
            checksum: "469caed0865d63fcfccceb96df791e946eb5ed8a661e9919e5bae7271116bad1"
        ),
        .binaryTarget(
            name: "CynoptaMetricsKit",
            url: "\(releaseURL)/CynoptaMetricsKit.xcframework.zip",
            checksum: "d34baf3c0b4766f0df9144e17d3ae536c0026dd312b8ec638a17d8aa5602e2ce"
        ),
        .binaryTarget(
            name: "CynoptaReportKit",
            url: "\(releaseURL)/CynoptaReportKit.xcframework.zip",
            checksum: "05d68a8a899a0ce330159f5347870b33d1ef76a4625c3c4443c3bf36b99c3db8"
        ),
        .binaryTarget(
            name: "CynoptaAppKit",
            url: "\(releaseURL)/CynoptaAppKit.xcframework.zip",
            checksum: "f8cc78c719c870bb766710574eae1a2b875eada637ab6ff14815cebc7ca73f65"
        )
    ]
)
