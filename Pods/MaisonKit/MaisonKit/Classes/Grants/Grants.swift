// Copyright © 2023 LVMH. All rights reserved.

import Foundation

private extension String {
    /// MaisonKit's grants user defaults key
    static let grantsUserDefaultsKey = "fr.lvmh.grantsUserDefaultsKey"
}

/// The grants manager for MaisonKit.
public final class Grants {

    /// The default `Grants` manager.
    public static let manager = Grants()

    private static let defaultGrantsManagerName = "MKDefaultGrants"

    private let name: String
    private var grants: Set<Grant> = [] {
        didSet {
            UserDefaults.standard.saveValue(self.grants, forKey: self.userDefaultsKey)
        }
    }

    private var userDefaultsKey: String {
        return "\(self.name)_\(String.grantsUserDefaultsKey)"
    }

    private init() {
        self.name = Grants.defaultGrantsManagerName
        self.populateInitialGrants()
    }

    /// Creates a new `Grants` instance to manage user grants.
    /// - Parameter name: The name to use for this manager. This value is used when saving to user defaults, so it should be unique
    /// for each of the feature managers you are creating. Do **not** use the literal value `MKDefaultGrants`, as it is reserved.
    public init(name: String) {
        assert(name != Grants.defaultGrantsManagerName, "`name` must not be `\(Grants.defaultGrantsManagerName)`")
        self.name = name
        self.populateInitialGrants()
    }

    private func populateInitialGrants() {
        let grants: Set<Grant>? = UserDefaults.standard.retrieveValue(forKey: self.userDefaultsKey)
        self.grants = grants ?? []
    }

    /// Adds a new grant to the list of grants available to this user.
    /// - Parameter grant: the grant to add.
    public func addGrant(_ grant: Grant) {
        self.grants.insert(grant)
    }

    /// Adds a new array of grants to the list of grants available to the user.
    /// - Parameter grants: the array of grants to add to the current grants.
    public func addGrants(_ grants: [Grant]) {
        self.grants.formUnion(grants)
    }

    /// Adds a new set of grants to the list of grants available to the user.
    /// - Parameter grants: the set of grants to add to the current grants.
    public func addGrants(_ grants: Set<Grant>) {
        self.grants.formUnion(grants)
    }

    /// Clears all grants available.
    /// Use this method when the user logs out to clear the grants available to them.
    public func clearGrants() {
        self.grants = []
    }

    /// Queries the grants system on whether a user has the given grant
    /// - Parameters:
    ///   - grant: the name of the grant
    /// - Returns: A boolean indicating whether the grant is available or not.
    public func contains(_ grant: Grant) -> Bool {
        return self.grants.contains(grant)
    }
}
