// swift-tools-version: 5.9

import PackageDescription

// Cynopta iOS SDK 1.0.25 (build 26): the four binary xcframeworks attached to this version's GitHub
// release. Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Package.swift.template;
// don't edit it here.

let releaseURL = "https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.25"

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
            checksum: "81ca435182a23fd784f72113d0da6ff04089d8cbd6bb5c47b80d1a21661a4f9a"
        ),
        .binaryTarget(
            name: "CynoptaMetricsKit",
            url: "\(releaseURL)/CynoptaMetricsKit.xcframework.zip",
            checksum: "a9b700d0330f99faac91855359c3be5cd7b09dcd0912197d8697377dd2f3079c"
        ),
        .binaryTarget(
            name: "CynoptaReportKit",
            url: "\(releaseURL)/CynoptaReportKit.xcframework.zip",
            checksum: "1c725ccb955ca206c32b985520ab72ef0de28fd0acf15f70d83e190ed4d44c89"
        ),
        .binaryTarget(
            name: "CynoptaAppKit",
            url: "\(releaseURL)/CynoptaAppKit.xcframework.zip",
            checksum: "ae6e51a4f673aea26511c88c4b3dc81cf74306abfa160eeb2ce5e5693b075bce"
        )
    ]
)
