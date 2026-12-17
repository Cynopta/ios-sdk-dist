// swift-tools-version: 5.9

import PackageDescription

// Cynopta iOS SDK 1.0.33 (build 34): the four binary xcframeworks attached to this version's GitHub
// release. Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Package.swift.template;
// don't edit it here.

let releaseURL = "https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.33"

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
            checksum: "b57db2f75bdfa43806635e2a2e1b99bce4fa24aa5c5eb04c567c82fe56f14f1e"
        ),
        .binaryTarget(
            name: "CynoptaMetricsKit",
            url: "\(releaseURL)/CynoptaMetricsKit.xcframework.zip",
            checksum: "c20f1e990baf994d662b6107e5679101ee4791cbc72f981688d0fba4301d0404"
        ),
        .binaryTarget(
            name: "CynoptaReportKit",
            url: "\(releaseURL)/CynoptaReportKit.xcframework.zip",
            checksum: "d2baeeeaba6da7eaffce5e17322f481437eda5e892789487fa71d08060dd31a7"
        ),
        .binaryTarget(
            name: "CynoptaAppKit",
            url: "\(releaseURL)/CynoptaAppKit.xcframework.zip",
            checksum: "3d0df14ba4be730a57010a21e699d59d9e1ab50f70e095027b70876a4e22b24e"
        )
    ]
)
