import Foundation
/**
 Detects current build number defined by CI system
*/
public func ciBuildNumber() {

let args: [RubyCommand.Argument] = []
let command = RubyCommand(commandID: "", methodName: "ci_build_number", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Release your beta builds with Firebase App Distribution

 - parameters:
   - ipaPath: Path to your IPA file. Optional if you use the _gym_ or _xcodebuild_ action
   - googleserviceInfoPlistPath: Path to your GoogleService-Info.plist file, relative to the archived product path
   - apkPath: Path to your APK file
   - androidArtifactPath: Path to your APK or AAB file
   - androidArtifactType: Android artifact type. Set to 'APK' or 'AAB'. Defaults to 'APK' if not set
   - app: Your app's Firebase App ID. You can find the App ID in the Firebase console, on the General Settings page
   - firebaseCliPath: **DEPRECATED!** This plugin no longer uses the Firebase CLI - The absolute path of the firebase cli command
   - debug: Print verbose debug output
   - uploadTimeout: Amount of seconds before the upload will  timeout, if not completed
   - groups: The group aliases used for distribution, separated by commas
   - groupsFile: Path to file containing group aliases used for distribution, separated by commas
   - testers: Email addresses of testers, separated by commas
   - testersFile: Path to file containing email addresses of testers, separated by commas
   - releaseNotes: Release notes for this build
   - releaseNotesFile: Path to file containing release notes for this build
   - firebaseCliToken: Auth token generated using the Firebase CLI's login:ci command
   - serviceCredentialsFile: Path to Google service account json file
   - serviceCredentialsJsonData: Google service account json file content

 Release your beta builds with Firebase App Distribution
*/
public func firebaseAppDistribution(ipaPath: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    googleserviceInfoPlistPath: String = "GoogleService-Info.plist",
                                    apkPath: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    androidArtifactPath: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    androidArtifactType: String = "APK",
                                    app: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    firebaseCliPath: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    debug: OptionalConfigValue<Bool> = .fastlaneDefault(false),
                                    uploadTimeout: Int = 300,
                                    groups: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    groupsFile: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    testers: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    testersFile: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    releaseNotes: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    releaseNotesFile: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    firebaseCliToken: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    serviceCredentialsFile: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    serviceCredentialsJsonData: OptionalConfigValue<String?> = .fastlaneDefault(nil)) {
let ipaPathArg = ipaPath.asRubyArgument(name: "ipa_path", type: nil)
let googleserviceInfoPlistPathArg = RubyCommand.Argument(name: "googleservice_info_plist_path", value: googleserviceInfoPlistPath, type: nil)
let apkPathArg = apkPath.asRubyArgument(name: "apk_path", type: nil)
let androidArtifactPathArg = androidArtifactPath.asRubyArgument(name: "android_artifact_path", type: nil)
let androidArtifactTypeArg = RubyCommand.Argument(name: "android_artifact_type", value: androidArtifactType, type: nil)
let appArg = app.asRubyArgument(name: "app", type: nil)
let firebaseCliPathArg = firebaseCliPath.asRubyArgument(name: "firebase_cli_path", type: nil)
let debugArg = debug.asRubyArgument(name: "debug", type: nil)
let uploadTimeoutArg = RubyCommand.Argument(name: "upload_timeout", value: uploadTimeout, type: nil)
let groupsArg = groups.asRubyArgument(name: "groups", type: nil)
let groupsFileArg = groupsFile.asRubyArgument(name: "groups_file", type: nil)
let testersArg = testers.asRubyArgument(name: "testers", type: nil)
let testersFileArg = testersFile.asRubyArgument(name: "testers_file", type: nil)
let releaseNotesArg = releaseNotes.asRubyArgument(name: "release_notes", type: nil)
let releaseNotesFileArg = releaseNotesFile.asRubyArgument(name: "release_notes_file", type: nil)
let firebaseCliTokenArg = firebaseCliToken.asRubyArgument(name: "firebase_cli_token", type: nil)
let serviceCredentialsFileArg = serviceCredentialsFile.asRubyArgument(name: "service_credentials_file", type: nil)
let serviceCredentialsJsonDataArg = serviceCredentialsJsonData.asRubyArgument(name: "service_credentials_json_data", type: nil)
let array: [RubyCommand.Argument?] = [ipaPathArg,
googleserviceInfoPlistPathArg,
apkPathArg,
androidArtifactPathArg,
androidArtifactTypeArg,
appArg,
firebaseCliPathArg,
debugArg,
uploadTimeoutArg,
groupsArg,
groupsFileArg,
testersArg,
testersFileArg,
releaseNotesArg,
releaseNotesFileArg,
firebaseCliTokenArg,
serviceCredentialsFileArg,
serviceCredentialsJsonDataArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "firebase_app_distribution", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Create testers in bulk from a comma-separated list or a file

 - parameters:
   - projectNumber: Your Firebase project number. You can find the project number in the Firebase console, on the General Settings page
   - emails: Comma separated list of tester emails to be created. A maximum of 1000 testers can be created at a time
   - file: Path to a file containing a comma separated list of tester emails to be created. A maximum of 1000 testers can be deleted at a time
   - groupAlias: Alias of the group to add the specified testers to. The group must already exist. If not specified, testers will not be added to a group
   - serviceCredentialsFile: Path to Google service credentials file
   - serviceCredentialsJsonData: Google service account json file content
   - firebaseCliToken: Auth token generated using the Firebase CLI's login:ci command
   - debug: Print verbose debug output

 Create testers in bulk from a comma-separated list or a file
*/
public func firebaseAppDistributionAddTesters(projectNumber: Int,
                                              emails: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                              file: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                              groupAlias: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                              serviceCredentialsFile: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                              serviceCredentialsJsonData: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                              firebaseCliToken: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                              debug: OptionalConfigValue<Bool> = .fastlaneDefault(false)) {
let projectNumberArg = RubyCommand.Argument(name: "project_number", value: projectNumber, type: nil)
let emailsArg = emails.asRubyArgument(name: "emails", type: nil)
let fileArg = file.asRubyArgument(name: "file", type: nil)
let groupAliasArg = groupAlias.asRubyArgument(name: "group_alias", type: nil)
let serviceCredentialsFileArg = serviceCredentialsFile.asRubyArgument(name: "service_credentials_file", type: nil)
let serviceCredentialsJsonDataArg = serviceCredentialsJsonData.asRubyArgument(name: "service_credentials_json_data", type: nil)
let firebaseCliTokenArg = firebaseCliToken.asRubyArgument(name: "firebase_cli_token", type: nil)
let debugArg = debug.asRubyArgument(name: "debug", type: nil)
let array: [RubyCommand.Argument?] = [projectNumberArg,
emailsArg,
fileArg,
groupAliasArg,
serviceCredentialsFileArg,
serviceCredentialsJsonDataArg,
firebaseCliTokenArg,
debugArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "firebase_app_distribution_add_testers", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Create a tester group

 - parameters:
   - projectNumber: Your Firebase project number. You can find the project number in the Firebase console, on the General Settings page
   - alias: Alias of the group to be created
   - displayName: Display name for the group to be created
   - serviceCredentialsFile: Path to Google service credentials file
   - serviceCredentialsJsonData: Google service account json file content
   - firebaseCliToken: Auth token generated using the Firebase CLI's login:ci command
   - debug: Print verbose debug output

 Create a tester group
*/
public func firebaseAppDistributionCreateGroup(projectNumber: Int,
                                               alias: String,
                                               displayName: String,
                                               serviceCredentialsFile: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                               serviceCredentialsJsonData: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                               firebaseCliToken: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                               debug: OptionalConfigValue<Bool> = .fastlaneDefault(false)) {
let projectNumberArg = RubyCommand.Argument(name: "project_number", value: projectNumber, type: nil)
let aliasArg = RubyCommand.Argument(name: "alias", value: alias, type: nil)
let displayNameArg = RubyCommand.Argument(name: "display_name", value: displayName, type: nil)
let serviceCredentialsFileArg = serviceCredentialsFile.asRubyArgument(name: "service_credentials_file", type: nil)
let serviceCredentialsJsonDataArg = serviceCredentialsJsonData.asRubyArgument(name: "service_credentials_json_data", type: nil)
let firebaseCliTokenArg = firebaseCliToken.asRubyArgument(name: "firebase_cli_token", type: nil)
let debugArg = debug.asRubyArgument(name: "debug", type: nil)
let array: [RubyCommand.Argument?] = [projectNumberArg,
aliasArg,
displayNameArg,
serviceCredentialsFileArg,
serviceCredentialsJsonDataArg,
firebaseCliTokenArg,
debugArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "firebase_app_distribution_create_group", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Delete a tester group

 - parameters:
   - projectNumber: Your Firebase project number. You can find the project number in the Firebase console, on the General Settings page
   - alias: Alias of the group to be deleted
   - serviceCredentialsFile: Path to Google service credentials file
   - serviceCredentialsJsonData: Google service account json file content
   - firebaseCliToken: Auth token generated using the Firebase CLI's login:ci command
   - debug: Print verbose debug output

 Delete a tester group
*/
public func firebaseAppDistributionDeleteGroup(projectNumber: Int,
                                               alias: String,
                                               serviceCredentialsFile: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                               serviceCredentialsJsonData: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                               firebaseCliToken: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                               debug: OptionalConfigValue<Bool> = .fastlaneDefault(false)) {
let projectNumberArg = RubyCommand.Argument(name: "project_number", value: projectNumber, type: nil)
let aliasArg = RubyCommand.Argument(name: "alias", value: alias, type: nil)
let serviceCredentialsFileArg = serviceCredentialsFile.asRubyArgument(name: "service_credentials_file", type: nil)
let serviceCredentialsJsonDataArg = serviceCredentialsJsonData.asRubyArgument(name: "service_credentials_json_data", type: nil)
let firebaseCliTokenArg = firebaseCliToken.asRubyArgument(name: "firebase_cli_token", type: nil)
let debugArg = debug.asRubyArgument(name: "debug", type: nil)
let array: [RubyCommand.Argument?] = [projectNumberArg,
aliasArg,
serviceCredentialsFileArg,
serviceCredentialsJsonDataArg,
firebaseCliTokenArg,
debugArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "firebase_app_distribution_delete_group", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Fetches the latest release in Firebase App Distribution

 - parameters:
   - app: Your app's Firebase App ID. You can find the App ID in the Firebase console, on the General Settings page
   - firebaseCliToken: Auth token generated using Firebase CLI's login:ci command
   - serviceCredentialsFile: Path to Google service account json
   - serviceCredentialsJsonData: Google service account json file content
   - debug: Print verbose debug output

 - returns: Hash representation of the lastest release created in Firebase App Distribution (see https://firebase.google.com/docs/reference/app-distribution/rest/v1/projects.apps.releases#resource:-release). Example: {:name=>"projects/123456789/apps/1:1234567890:ios:0a1b2c3d4e5f67890/releases/0a1b2c3d4", :releaseNotes=>{:text=>"Here are some release notes!"}, :displayVersion=>"1.2.3", :buildVersion=>"10", :binaryDownloadUri=>"<URI>", :firebaseConsoleUri=>"<URI>", :testingUri=>"<URI>", :createTime=>"2021-10-06T15:01:23Z"}

 Fetches information about the most recently created release in App Distribution, including the version and release notes. Returns nil if no releases are found.
*/
@discardableResult public func firebaseAppDistributionGetLatestRelease(app: String,
                                                                       firebaseCliToken: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                                                       serviceCredentialsFile: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                                                       serviceCredentialsJsonData: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                                                       debug: OptionalConfigValue<Bool> = .fastlaneDefault(false)) -> [String : Any] {
let appArg = RubyCommand.Argument(name: "app", value: app, type: nil)
let firebaseCliTokenArg = firebaseCliToken.asRubyArgument(name: "firebase_cli_token", type: nil)
let serviceCredentialsFileArg = serviceCredentialsFile.asRubyArgument(name: "service_credentials_file", type: nil)
let serviceCredentialsJsonDataArg = serviceCredentialsJsonData.asRubyArgument(name: "service_credentials_json_data", type: nil)
let debugArg = debug.asRubyArgument(name: "debug", type: nil)
let array: [RubyCommand.Argument?] = [appArg,
firebaseCliTokenArg,
serviceCredentialsFileArg,
serviceCredentialsJsonDataArg,
debugArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "firebase_app_distribution_get_latest_release", className: nil, args: args)
  return parseDictionary(fromString: runner.executeCommand(command))
}

/**
 Download the UDIDs of your Firebase App Distribution testers

 - parameters:
   - projectNumber: Your Firebase project number. You can find the project number in the Firebase console, on the General Settings page
   - app: **DEPRECATED!** Use project_number (FIREBASEAPPDISTRO_PROJECT_NUMBER) instead - Your app's Firebase App ID. You can find the App ID in the Firebase console, on the General Settings page
   - outputFile: The path to the file where the tester UDIDs will be written
   - firebaseCliToken: Auth token generated using the Firebase CLI's login:ci command
   - serviceCredentialsFile: Path to Google service account json
   - serviceCredentialsJsonData: Google service account json file content
   - debug: Print verbose debug output

 Export your testers' device identifiers in a CSV file, so you can add them your provisioning profile. This file can be imported into your Apple developer account using the Register Multiple Devices option. See the [App Distribution docs](https://firebase.google.com/docs/app-distribution/ios/distribute-console#register-tester-devices) for more info.
*/
public func firebaseAppDistributionGetUdids(projectNumber: OptionalConfigValue<Int?> = .fastlaneDefault(nil),
                                            app: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                            outputFile: String,
                                            firebaseCliToken: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                            serviceCredentialsFile: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                            serviceCredentialsJsonData: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                            debug: OptionalConfigValue<Bool> = .fastlaneDefault(false)) {
let projectNumberArg = projectNumber.asRubyArgument(name: "project_number", type: nil)
let appArg = app.asRubyArgument(name: "app", type: nil)
let outputFileArg = RubyCommand.Argument(name: "output_file", value: outputFile, type: nil)
let firebaseCliTokenArg = firebaseCliToken.asRubyArgument(name: "firebase_cli_token", type: nil)
let serviceCredentialsFileArg = serviceCredentialsFile.asRubyArgument(name: "service_credentials_file", type: nil)
let serviceCredentialsJsonDataArg = serviceCredentialsJsonData.asRubyArgument(name: "service_credentials_json_data", type: nil)
let debugArg = debug.asRubyArgument(name: "debug", type: nil)
let array: [RubyCommand.Argument?] = [projectNumberArg,
appArg,
outputFileArg,
firebaseCliTokenArg,
serviceCredentialsFileArg,
serviceCredentialsJsonDataArg,
debugArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "firebase_app_distribution_get_udids", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Delete testers in bulk from a comma-separated list or a file

 - parameters:
   - projectNumber: Your Firebase project number. You can find the project number in the Firebase console, on the General Settings page
   - emails: Comma separated list of tester emails to be deleted (or removed from a group if a group alias is specified). A maximum of 1000 testers can be deleted/removed at a time
   - file: Path to a file containing a comma separated list of tester emails to be deleted (or removed from a group if a group alias is specified). A maximum of 1000 testers can be deleted/removed at a time
   - groupAlias: Alias of the group to remove the specified testers from. Testers will not be deleted from the project
   - serviceCredentialsFile: Path to Google service credentials file
   - serviceCredentialsJsonData: Google service account json file content
   - firebaseCliToken: Auth token generated using the Firebase CLI's login:ci command
   - debug: Print verbose debug output

 Delete testers in bulk from a comma-separated list or a file
*/
public func firebaseAppDistributionRemoveTesters(projectNumber: Int,
                                                 emails: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                                 file: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                                 groupAlias: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                                 serviceCredentialsFile: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                                 serviceCredentialsJsonData: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                                 firebaseCliToken: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                                 debug: OptionalConfigValue<Bool> = .fastlaneDefault(false)) {
let projectNumberArg = RubyCommand.Argument(name: "project_number", value: projectNumber, type: nil)
let emailsArg = emails.asRubyArgument(name: "emails", type: nil)
let fileArg = file.asRubyArgument(name: "file", type: nil)
let groupAliasArg = groupAlias.asRubyArgument(name: "group_alias", type: nil)
let serviceCredentialsFileArg = serviceCredentialsFile.asRubyArgument(name: "service_credentials_file", type: nil)
let serviceCredentialsJsonDataArg = serviceCredentialsJsonData.asRubyArgument(name: "service_credentials_json_data", type: nil)
let firebaseCliTokenArg = firebaseCliToken.asRubyArgument(name: "firebase_cli_token", type: nil)
let debugArg = debug.asRubyArgument(name: "debug", type: nil)
let array: [RubyCommand.Argument?] = [projectNumberArg,
emailsArg,
fileArg,
groupAliasArg,
serviceCredentialsFileArg,
serviceCredentialsJsonDataArg,
firebaseCliTokenArg,
debugArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "firebase_app_distribution_remove_testers", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Get the version number of your app in the App Store

 - parameters:
   - bundleId: Bundle ID of the application
   - xcodeproj: optional, you must specify the path to your main Xcode project if it is not in the project root directory
   - target: Specify a specific target if you have multiple per project, optional
   - scheme: Specify a specific scheme if you have multiple per project, optional
   - buildConfigurationName: Specify a specific build configuration if you have different Info.plist build settings for each configuration
   - country: Pass an optional country code, if your app's availability is limited to specific countries
*/
public func getAppStoreVersionNumber(bundleId: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                     xcodeproj: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                     target: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                     scheme: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                     buildConfigurationName: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                     country: OptionalConfigValue<String?> = .fastlaneDefault(nil)) {
let bundleIdArg = bundleId.asRubyArgument(name: "bundle_id", type: nil)
let xcodeprojArg = xcodeproj.asRubyArgument(name: "xcodeproj", type: nil)
let targetArg = target.asRubyArgument(name: "target", type: nil)
let schemeArg = scheme.asRubyArgument(name: "scheme", type: nil)
let buildConfigurationNameArg = buildConfigurationName.asRubyArgument(name: "build_configuration_name", type: nil)
let countryArg = country.asRubyArgument(name: "country", type: nil)
let array: [RubyCommand.Argument?] = [bundleIdArg,
xcodeprojArg,
targetArg,
schemeArg,
buildConfigurationNameArg,
countryArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "get_app_store_version_number", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Get the build number of your project

 - parameters:
   - xcodeproj: optional, you must specify the path to your main Xcode project if it is not in the project root directory
   - target: Specify a specific target if you have multiple per project, optional
   - scheme: Specify a specific scheme if you have multiple per project, optional
   - buildConfigurationName: Specify a specific build configuration if you have different Info.plist build settings for each configuration
   - plistBuildSettingSupport: support automatic resolution of build setting from xcodeproj if not a literal value in the plist

 This action will return the current build number set on your project's Info.plist. note that you can pass plist_build_setting_support: true, in which case it will return from your xcodeproj.
*/
public func getBuildNumberFromPlist(xcodeproj: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    target: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    scheme: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    buildConfigurationName: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                    plistBuildSettingSupport: OptionalConfigValue<Bool> = .fastlaneDefault(false)) {
let xcodeprojArg = xcodeproj.asRubyArgument(name: "xcodeproj", type: nil)
let targetArg = target.asRubyArgument(name: "target", type: nil)
let schemeArg = scheme.asRubyArgument(name: "scheme", type: nil)
let buildConfigurationNameArg = buildConfigurationName.asRubyArgument(name: "build_configuration_name", type: nil)
let plistBuildSettingSupportArg = plistBuildSettingSupport.asRubyArgument(name: "plist_build_setting_support", type: nil)
let array: [RubyCommand.Argument?] = [xcodeprojArg,
targetArg,
schemeArg,
buildConfigurationNameArg,
plistBuildSettingSupportArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "get_build_number_from_plist", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Get the build number of your project

 - parameters:
   - xcodeproj: Optional, you must specify the path to your main Xcode project if it is not in the project root directory or if you have multiple *.xcodeproj's in the root directory
   - target: Specify a specific target if you have multiple per project, optional
   - scheme: Specify a specific scheme if you have multiple per project, optional
   - buildConfigurationName: Specify a specific build configuration if you have different build settings for each configuration

 Gets the $(CURRENT_PROJECT_VERSION) build setting using the specified parameters, or the first if not enough parameters are passed.
*/
public func getBuildNumberFromXcodeproj(xcodeproj: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                        target: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                        scheme: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                        buildConfigurationName: OptionalConfigValue<String?> = .fastlaneDefault(nil)) {
let xcodeprojArg = xcodeproj.asRubyArgument(name: "xcodeproj", type: nil)
let targetArg = target.asRubyArgument(name: "target", type: nil)
let schemeArg = scheme.asRubyArgument(name: "scheme", type: nil)
let buildConfigurationNameArg = buildConfigurationName.asRubyArgument(name: "build_configuration_name", type: nil)
let array: [RubyCommand.Argument?] = [xcodeprojArg,
targetArg,
schemeArg,
buildConfigurationNameArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "get_build_number_from_xcodeproj", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Get the version number of your project

 - parameters:
   - xcodeproj: Optional, you must specify the path to your main Xcode project if it is not in the project root directory or if you have multiple *.xcodeproj's in the root directory
   - target: Specify a specific target if you have multiple per project, optional
   - scheme: Specify a specific scheme if you have multiple per project, optional
   - buildConfigurationName: Specify a specific build configuration if you have different Info.plist build settings for each configuration

 This action will return path to Info.plist for specific target in your project.
*/
public func getInfoPlistPath(xcodeproj: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                             target: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                             scheme: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                             buildConfigurationName: OptionalConfigValue<String?> = .fastlaneDefault(nil)) {
let xcodeprojArg = xcodeproj.asRubyArgument(name: "xcodeproj", type: nil)
let targetArg = target.asRubyArgument(name: "target", type: nil)
let schemeArg = scheme.asRubyArgument(name: "scheme", type: nil)
let buildConfigurationNameArg = buildConfigurationName.asRubyArgument(name: "build_configuration_name", type: nil)
let array: [RubyCommand.Argument?] = [xcodeprojArg,
targetArg,
schemeArg,
buildConfigurationNameArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "get_info_plist_path", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Extract version number from git branch name

 - parameter pattern: Pattern for branch name, should contain # character in place of version number
*/
public func getVersionNumberFromGitBranch(pattern: String = "release-#") {
let patternArg = RubyCommand.Argument(name: "pattern", value: pattern, type: nil)
let array: [RubyCommand.Argument?] = [patternArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "get_version_number_from_git_branch", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Get the version number of your project

 - parameters:
   - xcodeproj: optional, you must specify the path to your main Xcode project if it is not in the project root directory
   - target: Specify a specific target if you have multiple per project, optional
   - scheme: Specify a specific scheme if you have multiple per project, optional
   - buildConfigurationName: Specify a specific build configuration if you have different Info.plist build settings for each configuration
   - plistBuildSettingSupport: support automatic resolution of build setting from xcodeproj if not a literal value in the plist

 This action will return the current version number set on your project's Info.plist. note that you can pass plist_build_setting_support: true, in which case it will return from your xcodeproj.
*/
public func getVersionNumberFromPlist(xcodeproj: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                      target: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                      scheme: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                      buildConfigurationName: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                      plistBuildSettingSupport: OptionalConfigValue<Bool> = .fastlaneDefault(false)) {
let xcodeprojArg = xcodeproj.asRubyArgument(name: "xcodeproj", type: nil)
let targetArg = target.asRubyArgument(name: "target", type: nil)
let schemeArg = scheme.asRubyArgument(name: "scheme", type: nil)
let buildConfigurationNameArg = buildConfigurationName.asRubyArgument(name: "build_configuration_name", type: nil)
let plistBuildSettingSupportArg = plistBuildSettingSupport.asRubyArgument(name: "plist_build_setting_support", type: nil)
let array: [RubyCommand.Argument?] = [xcodeprojArg,
targetArg,
schemeArg,
buildConfigurationNameArg,
plistBuildSettingSupportArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "get_version_number_from_plist", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Get the version number of your project

 - parameters:
   - xcodeproj: Optional, you must specify the path to your main Xcode project if it is not in the project root directory or if you have multiple *.xcodeproj's in the root directory
   - target: Specify a specific target if you have multiple per project, optional
   - scheme: Specify a specific scheme if you have multiple per project, optional
   - buildConfigurationName: Specify a specific build configuration if you have different build settings for each configuration

 Gets the $(MARKETING_VERSION) build setting using the specified parameters, or the first if not enough parameters are passed.
*/
public func getVersionNumberFromXcodeproj(xcodeproj: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                          target: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                          scheme: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                          buildConfigurationName: OptionalConfigValue<String?> = .fastlaneDefault(nil)) {
let xcodeprojArg = xcodeproj.asRubyArgument(name: "xcodeproj", type: nil)
let targetArg = target.asRubyArgument(name: "target", type: nil)
let schemeArg = scheme.asRubyArgument(name: "scheme", type: nil)
let buildConfigurationNameArg = buildConfigurationName.asRubyArgument(name: "build_configuration_name", type: nil)
let array: [RubyCommand.Argument?] = [xcodeprojArg,
targetArg,
schemeArg,
buildConfigurationNameArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "get_version_number_from_xcodeproj", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Increment the build number of your project

 - parameters:
   - buildNumber: Change to a specific build number
   - xcodeproj: optional, you must specify the path to your main Xcode project if it is not in the project root directory
   - target: Specify a specific target if you have multiple per project, optional
   - scheme: Specify a specific scheme if you have multiple per project, optional
   - buildConfigurationName: Specify a specific build configuration if you have different Info.plist build settings for each configuration
   - plistBuildSettingSupport: support automatic resolution of build setting from xcodeproj if not a literal value in the plist

 This action will increment the build number directly in Info.plist
 unless plist_build_setting_support: true is passed in as parameters
*/
public func incrementBuildNumberInPlist(buildNumber: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                        xcodeproj: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                        target: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                        scheme: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                        buildConfigurationName: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                        plistBuildSettingSupport: OptionalConfigValue<Bool> = .fastlaneDefault(false)) {
let buildNumberArg = buildNumber.asRubyArgument(name: "build_number", type: nil)
let xcodeprojArg = xcodeproj.asRubyArgument(name: "xcodeproj", type: nil)
let targetArg = target.asRubyArgument(name: "target", type: nil)
let schemeArg = scheme.asRubyArgument(name: "scheme", type: nil)
let buildConfigurationNameArg = buildConfigurationName.asRubyArgument(name: "build_configuration_name", type: nil)
let plistBuildSettingSupportArg = plistBuildSettingSupport.asRubyArgument(name: "plist_build_setting_support", type: nil)
let array: [RubyCommand.Argument?] = [buildNumberArg,
xcodeprojArg,
targetArg,
schemeArg,
buildConfigurationNameArg,
plistBuildSettingSupportArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "increment_build_number_in_plist", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Increment build number in xcodeproj

 - parameters:
   - buildNumber: Change to a specific build number
   - xcodeproj: Optional, you must specify the path to your main Xcode project if it is not in the project root directory or if you have multiple *.xcodeproj's in the root directory
   - target: Specify a specific target if you have multiple per project, optional
   - scheme: Specify a specific scheme if you have multiple per project, optional
   - buildConfigurationName: Specify a specific build configuration if you have different build settings for each configuration
*/
public func incrementBuildNumberInXcodeproj(buildNumber: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                            xcodeproj: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                            target: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                            scheme: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                            buildConfigurationName: OptionalConfigValue<String?> = .fastlaneDefault(nil)) {
let buildNumberArg = buildNumber.asRubyArgument(name: "build_number", type: nil)
let xcodeprojArg = xcodeproj.asRubyArgument(name: "xcodeproj", type: nil)
let targetArg = target.asRubyArgument(name: "target", type: nil)
let schemeArg = scheme.asRubyArgument(name: "scheme", type: nil)
let buildConfigurationNameArg = buildConfigurationName.asRubyArgument(name: "build_configuration_name", type: nil)
let array: [RubyCommand.Argument?] = [buildNumberArg,
xcodeprojArg,
targetArg,
schemeArg,
buildConfigurationNameArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "increment_build_number_in_xcodeproj", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Increment the version number of your project

 - parameters:
   - bumpType: The type of this version bump. Available: patch, minor, major
   - versionNumber: Change to a specific version. This will replace the bump type value
   - omitZeroPatchVersion: If true omits zero in patch version(so 42.10.0 will become 42.10 and 42.10.1 will remain 42.10.1)
   - bundleId: Bundle ID of the application
   - xcodeproj: optional, you must specify the path to your main Xcode project if it is not in the project root directory
   - target: Specify a specific target if you have multiple per project, optional
   - scheme: Specify a specific scheme if you have multiple per project, optional
   - buildConfigurationName: Specify a specific build configuration if you have different Info.plist build settings for each configuration
   - versionSource: Source version to increment. Available options: plist, appstore
   - country: Pass an optional country code, if your app's availability is limited to specific countries
   - plistBuildSettingSupport: support automatic resolution of build setting from xcodeproj if not a literal value in the plist

 This action will increment the version number directly in Info.plist. 
 unless plist_build_setting_support: true is passed in as parameters
*/
public func incrementVersionNumberInPlist(bumpType: String = "patch",
                                          versionNumber: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                          omitZeroPatchVersion: OptionalConfigValue<Bool> = .fastlaneDefault(false),
                                          bundleId: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                          xcodeproj: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                          target: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                          scheme: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                          buildConfigurationName: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                          versionSource: String = "plist",
                                          country: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                          plistBuildSettingSupport: OptionalConfigValue<Bool> = .fastlaneDefault(false)) {
let bumpTypeArg = RubyCommand.Argument(name: "bump_type", value: bumpType, type: nil)
let versionNumberArg = versionNumber.asRubyArgument(name: "version_number", type: nil)
let omitZeroPatchVersionArg = omitZeroPatchVersion.asRubyArgument(name: "omit_zero_patch_version", type: nil)
let bundleIdArg = bundleId.asRubyArgument(name: "bundle_id", type: nil)
let xcodeprojArg = xcodeproj.asRubyArgument(name: "xcodeproj", type: nil)
let targetArg = target.asRubyArgument(name: "target", type: nil)
let schemeArg = scheme.asRubyArgument(name: "scheme", type: nil)
let buildConfigurationNameArg = buildConfigurationName.asRubyArgument(name: "build_configuration_name", type: nil)
let versionSourceArg = RubyCommand.Argument(name: "version_source", value: versionSource, type: nil)
let countryArg = country.asRubyArgument(name: "country", type: nil)
let plistBuildSettingSupportArg = plistBuildSettingSupport.asRubyArgument(name: "plist_build_setting_support", type: nil)
let array: [RubyCommand.Argument?] = [bumpTypeArg,
versionNumberArg,
omitZeroPatchVersionArg,
bundleIdArg,
xcodeprojArg,
targetArg,
schemeArg,
buildConfigurationNameArg,
versionSourceArg,
countryArg,
plistBuildSettingSupportArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "increment_version_number_in_plist", className: nil, args: args)
  _ = runner.executeCommand(command)
}

/**
 Increment build number in xcodeproj

 - parameters:
   - bumpType: The type of this version bump. Available: patch, minor, major
   - versionNumber: Change to a specific version. This will replace the bump type value
   - omitZeroPatchVersion: If true omits zero in patch version(so 42.10.0 will become 42.10 and 42.10.1 will remain 42.10.1)
   - bundleId: Bundle ID of the application
   - xcodeproj: optional, you must specify the path to your main Xcode project if it is not in the project root directory
   - target: Specify a specific target if you have multiple per project, optional
   - scheme: Specify a specific scheme if you have multiple per project, optional
   - buildConfigurationName: Specify a specific build configuration if you have different build settings for each configuration
   - versionSource: Source version to increment. Available options: xcodeproj, appstore
   - country: Pass an optional country code, if your app's availability is limited to specific countries
   - plistBuildSettingSupport: support automatic resolution of build setting from xcodeproj if not a literal value in the plist
*/
public func incrementVersionNumberInXcodeproj(bumpType: String = "patch",
                                              versionNumber: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                              omitZeroPatchVersion: OptionalConfigValue<Bool> = .fastlaneDefault(false),
                                              bundleId: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                              xcodeproj: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                              target: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                              scheme: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                              buildConfigurationName: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                              versionSource: String = "xcodeproj",
                                              country: OptionalConfigValue<String?> = .fastlaneDefault(nil),
                                              plistBuildSettingSupport: OptionalConfigValue<Bool> = .fastlaneDefault(false)) {
let bumpTypeArg = RubyCommand.Argument(name: "bump_type", value: bumpType, type: nil)
let versionNumberArg = versionNumber.asRubyArgument(name: "version_number", type: nil)
let omitZeroPatchVersionArg = omitZeroPatchVersion.asRubyArgument(name: "omit_zero_patch_version", type: nil)
let bundleIdArg = bundleId.asRubyArgument(name: "bundle_id", type: nil)
let xcodeprojArg = xcodeproj.asRubyArgument(name: "xcodeproj", type: nil)
let targetArg = target.asRubyArgument(name: "target", type: nil)
let schemeArg = scheme.asRubyArgument(name: "scheme", type: nil)
let buildConfigurationNameArg = buildConfigurationName.asRubyArgument(name: "build_configuration_name", type: nil)
let versionSourceArg = RubyCommand.Argument(name: "version_source", value: versionSource, type: nil)
let countryArg = country.asRubyArgument(name: "country", type: nil)
let plistBuildSettingSupportArg = plistBuildSettingSupport.asRubyArgument(name: "plist_build_setting_support", type: nil)
let array: [RubyCommand.Argument?] = [bumpTypeArg,
versionNumberArg,
omitZeroPatchVersionArg,
bundleIdArg,
xcodeprojArg,
targetArg,
schemeArg,
buildConfigurationNameArg,
versionSourceArg,
countryArg,
plistBuildSettingSupportArg]
let args: [RubyCommand.Argument] = array
.filter { $0?.value != nil }
.compactMap { $0 }
let command = RubyCommand(commandID: "", methodName: "increment_version_number_in_xcodeproj", className: nil, args: args)
  _ = runner.executeCommand(command)
}
