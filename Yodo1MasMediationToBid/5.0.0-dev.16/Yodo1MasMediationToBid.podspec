Pod::Spec.new do |s|
  s.name             = 'Yodo1MasMediationToBid'
  s.version = '5.0.0-dev.16'
  s.license = { :type => 'MIT', :file => 'LICENSE' }
  s.homepage         = 'https://www.yodo1.com/'
  s.author           = { 'Yodo1Games' => 'devadmin@yodo1.com' }
  s.summary          = 'ToBid adapter used for mediation with the Yodo1 MAS SDK'
  s.description      = <<-DESC
  This is an adapter to be used in conjunction with the Yodo1 MAS SDK.
  DESC
  
  s.source = { :http => 'https://mas-artifacts.yodo1.com/5.0.0-dev.16/iOS/Dev/Yodo1MasMediationToBid-5.0.0-dev.16.zip' }
  s.swift_version    = '5.0'
  s.ios.deployment_target = '15.0'
  s.static_framework = true
  s.xcconfig = {
    "OTHER_LDFLAGS" => "-ObjC",
    "GENERATE_INFOPLIST_FILE" => "YES"
  }
  s.pod_target_xcconfig = {
    "DEFINES_MODULE" => "YES",
    "VALID_ARCHS" => "arm64 arm64e armv7 armv7s x86_64",
    "VALID_ARCHS[sdk=iphoneos*]" => "arm64 arm64e armv7 armv7s",
    "VALID_ARCHS[sdk=iphonesimulator*]" => "arm64 x86_64"
  }
  # The third-party payload lives in one subspec per vendor.json component;
  # Core depends on all of them. ToBidSDK is separate because the CSJ and
  # Tencent ToBid subspecs reuse it without ToBid's own Baidu/KS plugins.
  s.subspec 'ToBidSDK' do |vendor|
    vendor.vendored_frameworks = s.name + '/Lib/WindMillSDK.xcframework', s.name + '/Lib/WindFoundation.xcframework', s.name + '/Lib/WindSDK.xcframework'
    vendor.frameworks = 'ImageIO', 'StoreKit', 'CFNetwork', 'CoreMedia', 'AdSupport', 'CoreMotion', 'MediaPlayer', 'CoreGraphics', 'AVFoundation', 'CoreLocation', 'CoreTelephony', 'SafariServices', 'MobileCoreServices', 'SystemConfiguration', 'AudioToolbox'
    vendor.weak_frameworks = 'WebKit', 'UIKit', 'Foundation'
    vendor.libraries = 'c++', 'z', 'sqlite3'
  end
  s.subspec 'ToBidAdapters' do |vendor|
    vendor.vendored_frameworks = s.name + '/Lib/WindMillBidResultPlugin.xcframework', s.name + '/Lib/WindMillBaiduAdapter.xcframework', s.name + '/Lib/WindMillKSAdapter.xcframework'
    vendor.dependency "Yodo1MasMediationToBid/ToBidSDK", '5.0.0-dev.16'
    vendor.dependency "Yodo1MasMediationToBid/BaiduMobAdSDK", '5.0.0-dev.16'
    vendor.dependency "Yodo1MasMediationToBid/KSAdSDK", '5.0.0-dev.16'
  end
  # BaiduMobAdSDK ships a device-only slice, so the simulator exclusion the
  # BaiduMobAdSDK pod carried with it stays with its payload.
  s.subspec 'BaiduMobAdSDK' do |vendor|
    vendor.vendored_frameworks = s.name + '/Lib/BaiduMobAdSDK.xcframework'
    vendor.resources = s.name + '/Lib/baidumobadsdk.bundle'
    vendor.frameworks = 'CoreLocation', 'SystemConfiguration', 'CoreGraphics', 'CoreMotion', 'CoreTelephony', 'AdSupport', 'QuartzCore', 'WebKit', 'MessageUI', 'SafariServices', 'AVFoundation', 'EventKit', 'CoreMedia', 'StoreKit'
    vendor.libraries = 'c++'
    vendor.pod_target_xcconfig = { "EXCLUDED_ARCHS[sdk=iphonesimulator*]" => "arm64" }
    vendor.user_target_xcconfig = { "EXCLUDED_ARCHS[sdk=iphonesimulator*]" => "arm64" }
  end
  s.subspec 'KSAdSDK' do |vendor|
    vendor.vendored_frameworks = s.name + '/Lib/KSAdSDK.xcframework'
    vendor.frameworks = 'Foundation', 'UIKit', 'MobileCoreServices', 'CoreGraphics', 'Security', 'SystemConfiguration', 'CoreTelephony', 'AdSupport', 'CoreData', 'StoreKit', 'AVFoundation', 'MediaPlayer', 'CoreMedia', 'WebKit', 'Accelerate', 'CoreLocation', 'AVKit', 'MessageUI', 'QuickLook', 'AudioToolBox', 'JavaScriptCore', 'CoreMotion', 'Photos', 'LocalAuthentication'
    vendor.weak_frameworks = 'Network'
    vendor.libraries = 'z', 'resolv.9', 'sqlite3', 'c++', 'c++abi'
  end
  s.subspec 'Core' do |sub|
    sub.resource = s.name + '/Assets/**/*'

    sub.vendored_frameworks = "#{s.name}/#{s.name}.xcframework"
    sub.dependency "Yodo1MasCore", '5.0.0-dev.16'
    sub.dependency "Yodo1MasMediationToBid/ToBidAdapters", '5.0.0-dev.16'
  end
end
