#
# Cynopta iOS SDK 1.0.31 (build 32) for native apps that use CocoaPods. Not on CocoaPods trunk (read-only
# from 2 December 2026): add it by URL,
#   pod 'Cynopta', :podspec => 'https://raw.githubusercontent.com/Cynopta/ios-sdk-dist/1.0.31/Cynopta.podspec'
# Flutter apps use the cynopta_flutter plugin, which takes the SDK through Swift Package Manager instead.
# Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Cynopta.podspec.template; don't edit it
# here.
#
Pod::Spec.new do |s|
  s.name                = 'Cynopta'
  s.version             = '1.0.31'
  s.summary             = 'Cynopta iOS SDK: on-device trust and bot detection.'
  s.homepage            = 'https://github.com/Cynopta/ios-sdk-dist'
  s.license             = {
    :type => 'Proprietary',
    :text => 'Copyright (c) 2026 Cynopta Ltd. All rights reserved. Use is subject to the Cynopta SDK License ' \
             'Agreement (cynopta-sdk-license-agreement-v1.pdf in https://github.com/Cynopta/ios-sdk-dist).'
  }
  s.author              = { 'Cynopta Ltd' => 'https://cynopta.com' }
  s.platform            = :ios, '12.0'
  s.source              = {
    :http => 'https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.31/Cynopta-1.0.31-cocoapods.zip',
    :sha256 => '1ca9b09ae0df7606b2196cc59f7105cd8a4a909c33162568b6da842c8b5f3c73'
  }
  s.vendored_frameworks = 'CynoptaKit.xcframework', 'CynoptaMetricsKit.xcframework',
                          'CynoptaReportKit.xcframework', 'CynoptaAppKit.xcframework'
  s.swift_version       = '5.0'
end
