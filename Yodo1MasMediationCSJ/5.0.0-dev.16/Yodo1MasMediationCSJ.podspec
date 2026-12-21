Pod::Spec.new do |s|
  s.name             = 'Yodo1MasMediationCSJ'
  s.version = '5.0.0-dev.16'
  s.license = { :type => 'MIT', :file => 'LICENSE' }
  s.homepage         = 'https://www.yodo1.com/'
  s.author           = { 'Yodo1Games' => 'devadmin@yodo1.com' }
  s.summary          = 'CSJ adapter used for mediation with the Yodo1 MAS SDK'
  s.description      = <<-DESC
  This is an adapter to be used in conjunction with the Yodo1 MAS SDK.
  DESC
  
  s.source = { :http => 'https://mas-artifacts.yodo1.com/5.0.0-dev.16/iOS/Dev/Yodo1MasMediationCSJ-5.0.0-dev.16.zip' }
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
  # The CSJ SDK that the Ads-CN pod used to deliver as a dependency; vendored
  # under Lib/ so the third-party payload stays separate from the adapter
  # source. Core depends on it, so every consumer still gets it, and the link
  # settings the Ads-CN pod brought live with the payload.
  s.subspec 'Ads-CN' do |vendor|
    vendor.vendored_frameworks = s.name + '/Lib/BUAdSDK.xcframework', s.name + '/Lib/CSJMediation.xcframework'
    vendor.resources = s.name + '/Lib/CSJAdSDK.bundle'
    vendor.frameworks = 'UIKit', 'MapKit', 'WebKit', 'MediaPlayer', 'CoreLocation', 'AdSupport', 'CoreMedia', 'AVFoundation', 'CoreTelephony', 'StoreKit', 'SystemConfiguration', 'MobileCoreServices', 'CoreMotion', 'Accelerate', 'AudioToolbox', 'JavaScriptCore', 'Security', 'CoreImage', 'ImageIO', 'QuartzCore', 'CoreGraphics', 'CoreText', 'SpriteKit'
    vendor.weak_frameworks = 'AppTrackingTransparency', 'DeviceCheck', 'CoreML', 'CoreHaptics'
    vendor.libraries = 'c++', 'resolv', 'z', 'sqlite3', 'bz2', 'xml2', 'iconv', 'c++abi'
  end
  s.subspec 'Core' do |sub|
    sub.resources = s.name + '/Assets/**/*'

    sub.vendored_frameworks = "#{s.name}/#{s.name}.xcframework"
    sub.dependency "Yodo1MasMediationCSJ/Ads-CN", '5.0.0-dev.16'
    sub.dependency "Yodo1MasCore", '5.0.0-dev.16'
  end
  #  s.subspec 'AppLovin' do |sub|
  #    sub.dependency 'Yodo1MasMediationCSJ/Core', '5.0.0'
  #    sub.dependency 'AppLovinSDK', '13.6.4'
  #    sub.vendored_frameworks = s.name + '/Lib/AppLovinMediationCSJAdapter.xcframework'
  #  end
  s.subspec 'ToBid' do |sub|
    sub.dependency "Yodo1MasMediationCSJ/Core", '5.0.0-dev.16'
    sub.dependency "Yodo1MasMediationToBid/ToBidSDK", '5.0.0-dev.16'
    sub.vendored_frameworks = s.name + '/Lib/WindMillCSJAdapter.xcframework', s.name + '/Lib/WindMillGroMoreAdapter.xcframework'
  end
end
