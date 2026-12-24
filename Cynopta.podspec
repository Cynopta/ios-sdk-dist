#
# Cynopta iOS SDK 1.0.34 (build 35) for native apps that use CocoaPods. Not on CocoaPods trunk (read-only
# from 2 December 2026): add it by URL,
#   pod 'Cynopta', :podspec => 'https://raw.githubusercontent.com/Cynopta/ios-sdk-dist/1.0.34/Cynopta.podspec'
# Flutter apps use the cynopta_flutter plugin, which takes the SDK through Swift Package Manager instead.
# Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Cynopta.podspec.template; don't edit it
# here.
#
Pod::Spec.new do |s|
  s.name                = 'Cynopta'
  s.version             = '1.0.34'
  s.summary             = 'Cynopta iOS SDK: on-device trust and bot detection.'
  s.homepage            = 'https://github.com/Cynopta/ios-sdk-dist'
  s.license             = {
    :type => 'Proprietary',
    :text => 'Copyright (c) 2026 Cynopta Inc. All rights reserved. Use is subject to the Cynopta SDK License ' \
             'Agreement at https://www.cynopta.com/sdk-license.html (also cynopta-sdk-license-agreement-v1.pdf in ' \
             'https://github.com/Cynopta/ios-sdk-dist).'
  }
  s.author              = { 'Cynopta Inc.' => 'https://cynopta.com' }
  s.platform            = :ios, '12.0'
  s.source              = {
    :http => 'https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.34/Cynopta-1.0.34-cocoapods.zip',
    :sha256 => '640e2eedc4446369ed1640d605cb4ac3ae90c61cf3c63d4e3e57c59fc5e2f338'
  }
  s.vendored_frameworks = 'CynoptaKit.xcframework', 'CynoptaMetricsKit.xcframework',
                          'CynoptaReportKit.xcframework', 'CynoptaAppKit.xcframework'
  s.swift_version       = '5.0'
end
