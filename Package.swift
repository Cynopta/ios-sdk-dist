// swift-tools-version: 5.9

import PackageDescription

// Cynopta iOS SDK 1.0.35 (build 36): the four binary xcframeworks attached to this version's GitHub
// release. Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Package.swift.template;
// don't edit it here.

let releaseURL = "https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.35"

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
            checksum: "dd031b5a85b79530ab76af4ce3a174e2f70d58e5f48bc5a3dda78b94fb8a90b7"
        ),
        .binaryTarget(
            name: "CynoptaMetricsKit",
            url: "\(releaseURL)/CynoptaMetricsKit.xcframework.zip",
            checksum: "4b07901aba3accd1847d8f08c5ab6f727360419f2fd852bb1e3cd57186f482cf"
        ),
        .binaryTarget(
            name: "CynoptaReportKit",
            url: "\(releaseURL)/CynoptaReportKit.xcframework.zip",
            checksum: "eff12974308ada18d361e1cd07cf67e980be08fb49680a36f092fde50f678cd7"
        ),
        .binaryTarget(
            name: "CynoptaAppKit",
            url: "\(releaseURL)/CynoptaAppKit.xcframework.zip",
            checksum: "ef8ea359a2fbc2e1a74abca4e8d68b6fa721e2f51bbcefe70550e3193ec0e017"
        )
    ]
)
