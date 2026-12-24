// swift-tools-version: 5.9

import PackageDescription

// Cynopta iOS SDK 1.0.34 (build 35): the four binary xcframeworks attached to this version's GitHub
// release. Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Package.swift.template;
// don't edit it here.

let releaseURL = "https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.34"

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
            checksum: "585742c387583af78fcb962032f903a45fbfe5e1bf2fcb384a8ad950071b5cff"
        ),
        .binaryTarget(
            name: "CynoptaMetricsKit",
            url: "\(releaseURL)/CynoptaMetricsKit.xcframework.zip",
            checksum: "60b2f155843b5d5961cf0c20eec2dac8e177c154cc00b34ad69a76cfd4c635ed"
        ),
        .binaryTarget(
            name: "CynoptaReportKit",
            url: "\(releaseURL)/CynoptaReportKit.xcframework.zip",
            checksum: "9d70a13402b28a9909bde99b18a5a9d3121c0fccaeea360c070353aa810d49fd"
        ),
        .binaryTarget(
            name: "CynoptaAppKit",
            url: "\(releaseURL)/CynoptaAppKit.xcframework.zip",
            checksum: "892326ddd66a9374d2893a7eb1b9fb307d081f6a9a308b259adcf02c3233a1c9"
        )
    ]
)
