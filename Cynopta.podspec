#
# Cynopta iOS SDK 1.0.32 (build 33) for native apps that use CocoaPods. Not on CocoaPods trunk (read-only
# from 2 December 2026): add it by URL,
#   pod 'Cynopta', :podspec => 'https://raw.githubusercontent.com/Cynopta/ios-sdk-dist/1.0.32/Cynopta.podspec'
# Flutter apps use the cynopta_flutter plugin, which takes the SDK through Swift Package Manager instead.
# Written by build/scripts/publish_dist.sh in Cynopta/ios_sdk from build/dist/Cynopta.podspec.template; don't edit it
# here.
#
Pod::Spec.new do |s|
  s.name                = 'Cynopta'
  s.version             = '1.0.32'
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
    :http => 'https://github.com/Cynopta/ios-sdk-dist/releases/download/1.0.32/Cynopta-1.0.32-cocoapods.zip',
    :sha256 => 'ab5a757b4c555d961274dc39d19f84371a8a0d84cdc8a08248ff1e567aa11435'
  }
  s.vendored_frameworks = 'CynoptaKit.xcframework', 'CynoptaMetricsKit.xcframework',
                          'CynoptaReportKit.xcframework', 'CynoptaAppKit.xcframework'
  s.swift_version       = '5.0'
end
