# Uncomment the next line to define a global platform for your project

platform :ios, '15.0'

source 'https://cdn.cocoapods.org/'
source 'https://github.com/lvmh-clienteling/ios-pod-specs.git'

def default_pods
  pod 'MaisonKit'
#  pod 'MaisonKitUI', :git => 'https://github.com/lvmh-clienteling/maisonkitui.git', :branch => 'main'

  pod 'MaisonKitAuth', "~> 0.4.0" # Authentication framework
  pod 'Firebase/Analytics' # We send analytics to firebase
  pod 'Firebase/Messaging' # We use push notification
  pod 'Firebase/RemoteConfig' # Backend for feature flags
  pod 'Firebase/Crashlytics' # We track the app crashes on firebase crashlytics
  pod 'Moya/Combine' # Auto-generating networking uses Moya
  pod 'LVMHMoyaPlugins'
end

target 'tiffany-clienteling-ios' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for tiffany-clienteling-ios
  default_pods
  target 'tiffany-clienteling-iosTests' do
    inherit! :search_paths
    # Pods for testing
  end

  target 'tiffany-clienteling-iosUITests' do
    # Pods for testing
  end

end
