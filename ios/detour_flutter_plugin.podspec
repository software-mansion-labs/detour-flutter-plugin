#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint detour_flutter_plugin.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'detour_flutter_plugin'
  s.version          = '1.3.0'
  s.summary          = 'Flutter bridge for Detour native SDKs.'
  s.description      = <<-DESC
Flutter bridge plugin for Detour deferred deep links and analytics.
                       DESC
  s.homepage         = 'https://godetour.dev'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Software Mansion' => 'contact@godetour.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'detour_flutter_plugin/Sources/detour_flutter_plugin/**/*.swift'
  s.dependency 'Flutter'
  # CocoaPods trunk is read-only and ends at Detour 1.2.x; newer SDK versions ship only through Swift Package Manager.
  s.dependency 'Detour', '~> 1.2.0'
  s.platform = :ios, '15.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.5'

  s.resource_bundles = {'detour_flutter_plugin_privacy' => ['detour_flutter_plugin/Sources/detour_flutter_plugin/PrivacyInfo.xcprivacy']}
end
