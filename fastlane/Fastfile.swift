// This file contains the fastlane.tools configuration
// You can find the documentation at https://docs.fastlane.tools
//
// For a list of all available actions, check out
//
//     https://docs.fastlane.tools/actions
//

import Foundation

struct DEV {
    static let appId: OptionalConfigValue = "1:817663004794:ios:324a8c80cc4bd362546bc3"
}

struct Staff {
    static let appID: OptionalConfigValue = "1:817663004794:ios:433e2c9991a232b4546bc3"
}

struct UAT {
    static let appId: OptionalConfigValue = ""
}

struct PreProd {
    static let appId: OptionalConfigValue = ""
}

struct Prod {
    static let appId: OptionalConfigValue = ""
}
struct Constants {
//    static let firebaseCLIToken = "1//03e8KO-LAFQsSCgYIARAAGAMSNwF-L9Irmxz3RGUVpsvsSw9e_xLLoYrnz1hlsJjszLutTwmY6Z9GYjcH2spT11RyfyDUef704oo"
    static let firebaseCLIToken = "1//03I3Li41c9sUjCgYIARAAGAMSNwF-L9IrdL445WkZxZzgsr7MAx4OJAFRqS11mT6QRkXlWh34uJiNpI72rCJ7fCyx7I9eImZW5yU"
    static let XCWorkspaceName = "tiffany-clienteling-ios.xcworkspace"
    static let XCProjectName = "tiffany-clienteling-ios.xcodeproj"
    static let exportOptions: [String: Any] = [
        "provisioningProfiles": [
            "com.tiffany.brilliance.dev": "Tiffany Brilliance DEV - exp 2024Jun28",
            "com.tiffany.brilliance.staff": "Tiffany Brilliance Staff exp 2024 April 27"
        ]
    ]
}

enum ReleaseType: String {
    case dev, staff, uat, preprod, prod
}

extension ReleaseType {
    var commitMessage: String {
        switch self {
        case .dev:
            return "firebase release DEV"
        case .staff:
            return "firebase release STAFF"
        case .uat:
            return "firebase release UAT"
        case .preprod:
            return "firebase release PreProd"
        case .prod:
            return "firebase release PROD"
        }
    }
    
    var bundleID: String? {
        switch self {
        case .dev:
            return "com.tiffany.brilliance.dev"
        case .staff:
            return "com.tiffany.brilliance.staff"
        default: return nil
        }
    }
    
    var scheme: String {
        switch self {
        case .dev, .staff:
            return "Dev"
        case .uat:
            return "UAT"
        case .preprod:
            return "PreProd"
        case .prod:
            return "PROD"
        }
    }
    
    var releaseConfiguration: String {
        switch self {
        case .dev:
            return "Dev Release"
        case .staff:
            return "Dev Staff Release"
        default:
            return ""
        }
    }
    
    var appId: OptionalConfigValue<String?> {
        switch self {
        case .dev:
            return DEV.appId
        case .uat:
            return UAT.appId
        case .preprod:
            return PreProd.appId
        case .prod:
            return Prod.appId
        case .staff:
            return Staff.appID
        }
    }
    
    static var supportedTypes: String {
        return [dev, preprod, uat, prod, staff].map(\.rawValue).joined(separator: ", ")
    }
}

class Fastfile: LaneFile {
    
    override init() {
        super.init()
        environmentVariable(set: .userDefined([
            "FIREBASE_TOKEN": Constants.firebaseCLIToken
        ]))
    }
    
    func createReleaseLane(withOptions options: [String: String]?) {
        let selection = prompt(text: "Choose options:\n1.Dev\n2.Staff")
        let index = Int(selection)!
        switch index {
        case 1:
            devLane(withOptions: options)
        case 2:
            staffLane(withOptions: options)
        default:
            fatalError("Wrong selection")
        }
    }
    
    func releaseLane(withOptions options: [String: String]?) {
        desc("Release Lane")
        guard let target = options?["target"] else {
            let failureMessage = """
                target is not provided.
                Please provide one of the following supported types: \(ReleaseType.supportedTypes)
            """
            fatalError(failureMessage)
        }
        guard let releaseType = ReleaseType(rawValue: target) else {
            let failureMessage = """
                target is not supported,
                Please provide one of the following supported types: \(ReleaseType.supportedTypes)
            """
            fatalError(failureMessage)
        }
        
        puts(message: "Creating and pushing a new \(target.uppercased()) version...")
        executeLane(options: options, releaseType: releaseType)
    }
    
    // MARK: - DEV Release Lane
    func devLane(withOptions options: [String: String]?) {
        desc("Push a new dev version")
        executeLane(options: options, releaseType: .dev)
    }

    // MARK: - Staff Release Lane
    func staffLane(withOptions options: [String: String]?) {
        desc("Push a new dev version")
        executeLane(options: options, releaseType: .staff)
    }
    
    func buildApp(for releaseType: ReleaseType, version: String) {
        let name = "Brilliance \(releaseType.scheme) Version \(version).ipa"
        gym(workspace: .userDefined(Constants.XCWorkspaceName),
            scheme: .userDefined(releaseType.scheme),
            outputDirectory: "ipa/\(releaseType.rawValue)",
            outputName: .userDefined(name),
            configuration: .userDefined(releaseType.releaseConfiguration),
            silent: true,
            includeSymbols: .userDefined(false),
            includeBitcode: .userDefined(false),
            exportMethod: "enterprise",
            exportOptions: .userDefined(Constants.exportOptions))
    }
    
    func executeLane(options: [String: String]?, releaseType: ReleaseType) {
        let releaseNotes = updateVersion(
            version: options?["version"],
            for: releaseType
        )
        let appVersion = getVersionNumber()
        let build = getBuildNumber()
        echo(message: "version number: \(appVersion)")
        notification(title: appVersion,message: "Version number updated, starting building")
        buildApp(for: releaseType, version: appVersion)
        notification(title: "Finished Building Brilliance \(releaseType.scheme)",
                     message: "uploading to Fireabse")
        firebaseAppDistribution(app: releaseType.appId,
                                groups: .userDefined(["testers"].joined(separator: ", ")),
                                releaseNotes: .userDefined(releaseNotes))
        notification(message: "uploaded IPA to Firebase")
        pushGit(type: releaseType, version: appVersion, build: build)
    }
    
    func addVersionTagLane(withOptions options: [String: String]?) {
        let title = prompt(text: "provide title")
        let appVersion = getVersionNumber()
        let build = getBuildNumber()
        pushGit(title: title, version: appVersion, build: build)
    }
    
    func lintLane(withOptions options: [String: String]?) {
        swiftlint(
            mode: "lint",
            ignoreExitStatus: true,
            raiseIfSwiftlintError: true
        )
    }
    func autocorrectLane(withOptions options: [String: String]?) {
        swiftlint(
            mode: "fix",
            ignoreExitStatus: true,
            raiseIfSwiftlintError: true
        )
    }
    /// pushing all the changes to current branch
    /// - Parameters:
    ///   - type: the type of release (target)
    ///   - version: the new release version
    func pushGit(type: ReleaseType, version: String, build: String) {
        self.pushGit(title: type.rawValue, commitMessage: type.commitMessage, version: version, build: build)
    }
    
    
    /// pushing git tag into the current branch
    /// - Parameters:
    ///   - title: tag title
    ///   - commitMessage: the message of the commit
    ///   - version: version
    ///   - build: build
    func pushGit(title: String, commitMessage: String? = nil, version: String, build: String) {
        gitCommit(path: ["."], message: commitMessage ?? "")
        pushToGitRemote()
        addGitTag(tag: .userDefined(String(format: "release_%@_%@_build_%@", title, version, build)))
        pushGitTags()
    }
    
    /// updating current version
    /// - Parameters:
    ///   - version: optional, if doesn't exists, the patch will be incremented
    ///   - releaseType: the type of release (target)
    /// - Returns: the release notes input by user
    func updateVersion(version: String?, for releaseType: ReleaseType) -> String {
        let releaseNotes = prompt(text: "Please enter release notes", ciInput: "firebase release")
        if let version {
            echo(message: "you have put version \(version)")
            incrementVersionNumberInXcodeproj(versionNumber: .userDefined(version),
                                              buildConfigurationName: .userDefined(releaseType.releaseConfiguration))
        } else {
            echo(message: "incrementing version autmatically")
            incrementVersionNumberInXcodeproj(bumpType: "patch",
                                              buildConfigurationName: .userDefined(releaseType.releaseConfiguration))
        }
        return releaseNotes
    }
}
