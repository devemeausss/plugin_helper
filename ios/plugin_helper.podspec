#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint plugin_helper.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'plugin_helper'
  s.version          = '0.0.1'
  s.summary          = 'A new flutter plugin project.'
  s.description      = <<-DESC
A new flutter plugin project.
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'email@example.com' }
  s.source           = { :path => '.' }
  s.source_files = 'plugin_helper/Sources/plugin_helper/**/*.{h,m}'
  s.public_header_files = 'plugin_helper/Sources/plugin_helper/include/**/*.h'
  s.dependency 'Flutter'
  s.platform = :ios, '15.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.resource_bundles = {'plugin_helper_privacy' => ['plugin_helper/Sources/plugin_helper/PrivacyInfo.xcprivacy']}
end
