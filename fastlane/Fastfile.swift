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
    static let profile = "Tiffany Brilliance DEV - exp 2024Jun28"
    static let bundleID = "com.tiffany.brilliance.dev"
}

struct Staff {
    static let appID: OptionalConfigValue = "1:817663004794:ios:433e2c9991a232b4546bc3"
    static let profile = "Tiffany Brilliance Staff exp 2024 April 27"
    static let bundleID = "com.tiffany.brilliance.staff"
}

struct QA {
    static let appId: OptionalConfigValue = "1:817663004794:ios:645d5b828ee976fe546bc3"
    static let profile = "Tiffany Brilliance QA - exp 2024 Apr 26"
    static let bundleID = "com.tiffany.brilliance.qa"
}

struct Prod {
    static let appID: OptionalConfigValue = "1:817663004794:ios:d8259fbf79e5d830546bc3"
    static let profile = "Tiffany Brilliance Prod - exp 2024 April 20"
    static let bundleID = "com.tiffany.brilliance"
}

struct Constants {
    static let firebaseCLIToken = "1//03I3Li41c9sUjCgYIARAAGAMSNwF-L9IrdL445WkZxZzgsr7MAx4OJAFRqS11mT6QRkXlWh34uJiNpI72rCJ7fCyx7I9eImZW5yU"
    static let XCWorkspaceName = "tiffany-clienteling-ios.xcworkspace"
    static let XCProjectName = "tiffany-clienteling-ios.xcodeproj"
    static let provisioningProfilesKey = "provisioningProfiles"
    static let exportOptions: [String: Any] = [
        Constants.provisioningProfilesKey: [
            DEV.bundleID: DEV.profile,
            QA.bundleID: QA.profile,
            Staff.bundleID: Staff.profile,
            Prod.bundleID: Prod.profile
        ]
    ]
}

enum ReleaseType: String {
    case dev, qa, preprod, prod, staff
}

extension ReleaseType {
    var commitMessage: String {
        switch self {
        case .dev:
            return "firebase release DEV"
        case .staff:
            return "firebase release STAFF"
        case .qa:
            return "firebase release QA"
        case .preprod:
            return "firebase release PreProd"
        case .prod:
            return "firebase release PROD"
        }
    }
    
    var bundleID: String? {
        switch self {
        case .dev:
            return DEV.bundleID
        case .staff:
            return Staff.bundleID
        case .prod:
            return Prod.bundleID
        case .qa:
            return QA.bundleID
        default: return nil
        }
    }
    
    var scheme: String {
        switch self {
        case .dev, .staff: "Dev"
        case .qa: "Staging"
        case .preprod: "PreProd"
        case .prod: "Prod"
        }
    }
    
    var releaseConfiguration: String {
        switch self {
        case .dev: "Dev Release"
        case .staff: "Dev Staff Release"
        case .qa: "Staging Release"
        case .prod: "Release"
        default: ""
        }
    }
    
    var appId: OptionalConfigValue<String?> {
        switch self {
        case .dev:
            return DEV.appId
        case .qa:
            return QA.appId
        case .preprod:
            return nil
        case .prod:
            return Prod.appID
        case .staff:
            return Staff.appID
        }
    }
    
    static var supportedTypes: String {
        return [dev, prod, staff, qa].map(\.rawValue).joined(separator: ", ")
    }
}
extension ReleaseType: Selectionable {
    var optionDescription: String { self.releaseConfiguration }
}

class Fastfile: LaneFile {
    
    override init() {
        super.init()
        environmentVariable(set: .userDefined([
            "FIREBASE_TOKEN": Constants.firebaseCLIToken
        ]))
    }

    func createReleaseLane(withOptions options: [String: String]?) {
        let type: ReleaseType = self.selectOption(options: [.dev, .staff, .qa, .prod], title: "Choose configuration")
        self.executeLane(options: options, releaseType: type)
    }
    
    func selectOption<Option: Selectionable>(options: [Option], title: String = "Choose Options:") -> Option {
        var index = 1
        let breakLine = "\n"
        let promptText = title + breakLine + options.reduce(into: "") { text, option in
            text += "\(index). \(option.optionDescription)" + breakLine
            index += 1
        }
        let selection = prompt(text: promptText)
        let selectedIndex = Int(selection)!
        return options[selectedIndex - 1]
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
    // MARK: - QA Release Lane
    func qaLane(withOptions options: [String: String]?) {
        desc("Push a new qa version")
        executeLane(options: options, releaseType: .qa)
    }

    // MARK: - QA Release Lane
    func prodLane(withOptions options: [String: String]?) {
        desc("Push a new prod version")
        executeLane(options: options, releaseType: .prod)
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
        if options?["firebase"]?.trimmingCharacters(in: .whitespacesAndNewlines) != "false" {
            firebaseAppDistribution(app: releaseType.appId,
//                                    groups: .userDefined(["testers"].joined(separator: ", ")),
                                    releaseNotes: .userDefined(releaseNotes))
            notification(message: "uploaded IPA to Firebase")
        }
        pushGit(type: releaseType, version: appVersion, build: build)
    }
    
    func addVersionTagLane(withOptions options: [String: String]?) {
        let title = prompt(text: "provide tag title")
        let commitMessage = prompt(text: "Provide commite message")
        let appVersion = getVersionNumber()
        let build = getBuildNumber()
        pushGit(title: title, commitMessage: commitMessage, version: appVersion, build: build)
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
            if version == "current" { return releaseNotes }
            echo(message: "you have put version \(version)")
            incrementVersionNumberInXcodeproj(versionNumber: .userDefined(version),
                                              buildConfigurationName: .userDefined(releaseType.releaseConfiguration))
            incrementVersionNumberInXcodeproj(versionNumber: .userDefined(version))
        } else {
            echo(message: "incrementing version autmatically")
            incrementVersionNumberInXcodeproj(bumpType: "patch",
                                              buildConfigurationName: .userDefined(releaseType.releaseConfiguration))
        }
        return releaseNotes
    }
}

protocol Selectionable {
    var optionDescription: String { get }
}
