# Uncomment the next line to define a global platform for your project

platform :ios, '16.0'

source 'https://cdn.cocoapods.org/'
source 'https://github.com/lvmh-clienteling/ios-pod-specs.git'

def default_pods
  pod 'MaisonKit', :git => 'https://github.com/lvmh-clienteling/maisonkit', :branch => 'master'
  pod 'MaisonKitAuth', "~> 0.4.0" # Authentication framework
  pod 'Firebase/Analytics' # We send analytics to firebase
  pod 'Firebase/Messaging' # We use push notification
  pod 'Firebase/RemoteConfig' # Backend for feature flags
  pod 'Firebase/Crashlytics' # We track the app crashes on firebase crashlytics
  pod 'Firebase/Performance'
  pod 'Moya/Combine', :git => 'https://github.com/lvmh-clienteling/moya.git', :branch => 'master' # Auto-generating networking uses Moya
  pod 'LVMHMoyaPlugins'
end

target 'tiffany-clienteling-ios' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for tiffany-clienteling-ios
  default_pods
  target 'tiffany-clienteling-iosTests' do
    inherit! :search_paths
    pod 'CombineExpectations' # Better support for testing Combine sequences
  end

  target 'tiffany-clienteling-iosUITests' do
    # Pods for testing
  end

end
post_install do |installer_representation|
  puts 'Running post-install hook'
  project = installer_representation.pods_project

  # Because we have custom configs, we have to set some settings up
  project.targets.each do |target|
    target.build_configurations.each do |config|
      if config.name == 'Dev' || config.name == 'Staging' || config.name == 'Production'
        config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] ||= ['$(inherited)', 'DEBUG=1']
        config.build_settings['OTHER_SWIFT_FLAGS'] = ['$(inherited)', '-D', 'DEBUG']
        config.build_settings['ENABLE_TESTABILITY'] = 'YES'
        config.build_settings['SWIFT_OPTIMIZATION_LEVEL'] = '-Onone'
        config.build_settings['GCC_OPTIMIZATION_LEVEL'] = '0'
      end
    end

    # We also enable debugging for auth
    if target.name == "AppAuth"
      target.build_configurations.each do |config|
        if config.name == 'Dev'
          config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] ||= ['$(inherited)', '_APPAUTHTRACE=1']
        end
      end
    end
  end

  # We want all pods to have the same deployment target as the podfile.
  project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings.delete 'IPHONEOS_DEPLOYMENT_TARGET'
    end
  end

  # Xcode14 wants all pods to be signed, but we don't want that
  project.targets.each do |target|
    if target.respond_to?(:product_type) and target.product_type == "com.apple.product-type.bundle"
      target.build_configurations.each do |config|
          config.build_settings['CODE_SIGNING_ALLOWED'] = 'NO'
      end
    end
  end
  
  project.build_configurations.each do |config|
      config.build_settings['CODE_SIGNING_REQUIRED'] = "NO"
      config.build_settings['CODE_SIGNING_ALLOWED'] = "NO"
  end
  #Xcode beta 8 has this issue: Error 'DT_TOOLCHAIN_DIR cannot be used to evaluate LIBRARY_SEARCH_PATHS, use TOOLCHAIN_DIR instead' in Xcode 15 beta 5, so that's what is being done here.
  project.targets.each do |target|
      target.build_configurations.each do |config|
      if config.name == 'Dev' || config.name == 'Staging' || config.name == 'Production'
        xcconfig_path = config.base_configuration_reference.real_path
        xcconfig = File.read(xcconfig_path)
        xcconfig_mod = xcconfig.gsub(/DT_TOOLCHAIN_DIR/, "TOOLCHAIN_DIR")
        File.open(xcconfig_path, "w") { |file| file << xcconfig_mod }
      end
    end
  end
  
end
