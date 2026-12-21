Pod::Spec.new do |s|
  s.name             = 'Yodo1MasMediationTencent'
  s.version = '5.0.0-dev.17'
  s.license = { :type => 'MIT', :file => 'LICENSE' }
  s.homepage         = 'https://www.yodo1.com/'
  s.author           = { 'Yodo1Games' => 'devadmin@yodo1.com' }
  s.summary          = 'Tencent adapter used for mediation with the Yodo1 MAS SDK'
  s.description      = <<-DESC
  This is an adapter to be used in conjunction with the Yodo1 MAS SDK.
  DESC
  
  s.source = { :http => 'https://mas-artifacts.yodo1.com/5.0.0-dev.17/iOS/Dev/Yodo1MasMediationTencent-5.0.0-dev.17.zip' }
  s.swift_version    = '5.0'
  s.ios.deployment_target = '15.0'
  s.static_framework = true
  s.xcconfig = {
    # -weak-lAppleArchive is what the GDTMobSDK pod used to bring for Tquic;
    # -ObjC stays here because SwiftPM cannot express either.
    "OTHER_LDFLAGS" => "-ObjC -weak-lAppleArchive",
    "GENERATE_INFOPLIST_FILE" => "YES"
  }
  s.pod_target_xcconfig = { 
    "DEFINES_MODULE" => "YES",
    "VALID_ARCHS" => "arm64 arm64e armv7 armv7s x86_64",
    "VALID_ARCHS[sdk=iphoneos*]" => "arm64 arm64e armv7 armv7s",
    "VALID_ARCHS[sdk=iphonesimulator*]" => "arm64 x86_64"
  }
  # The GDT SDK that the GDTMobSDK pod used to deliver as a dependency; the
  # xcframeworks ship no arm64 simulator slice, so the simulator exclusion and
  # the Tquic link flag the pod carried stay with the payload.
  s.subspec 'GDTMobSDK' do |vendor|
    vendor.vendored_frameworks = s.name + '/Lib/GDTMobSDK.xcframework', s.name + '/Lib/Tquic.xcframework'
    vendor.frameworks = 'StoreKit', 'Security', 'CoreTelephony', 'AdSupport', 'CoreLocation', 'QuartzCore', 'SystemConfiguration', 'AVFoundation', 'JavaScriptCore'
    vendor.weak_frameworks = 'WebKit'
    vendor.libraries = 'z', 'xml2', 'sqlite3', 'c++', 'c++abi'
    vendor.pod_target_xcconfig = { "EXCLUDED_ARCHS[sdk=iphonesimulator*]" => "arm64" }
    vendor.user_target_xcconfig = { "EXCLUDED_ARCHS[sdk=iphonesimulator*]" => "arm64" }
  end
  s.subspec 'Core' do |sub|
    sub.resource = s.name + '/Assets/**/*'

    sub.vendored_frameworks = "#{s.name}/#{s.name}.xcframework"
    sub.dependency "Yodo1MasCore", '5.0.0-dev.17'
    sub.dependency "Yodo1MasMediationTencent/GDTMobSDK", '5.0.0-dev.17'
  end
  s.subspec 'ToBid' do |sub|
    sub.dependency "Yodo1MasMediationTencent/Core", '5.0.0-dev.17'
    sub.dependency "Yodo1MasMediationToBid/ToBidSDK", '5.0.0-dev.17'
    sub.vendored_frameworks = s.name + '/Lib/WindMillGDTAdapter.xcframework'
  end
end
