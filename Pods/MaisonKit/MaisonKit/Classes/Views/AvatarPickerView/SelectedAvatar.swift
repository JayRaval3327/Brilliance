// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// An object for declering a basic advisor info for presenting as a selected advisor
public struct SelectedAvatar: Equatable, Identifiable {

    private enum Labels {
        static let myselfName = MKLocalizedString("avatar.picker.myself-item.title",
                                                  comment: "The avatar title in case of it's the connected user in the avatars list")
    }

    /// The avatar id
    public let id: String
    /// The avatar name
    public let name: String
    /// The avatar representative image URL
    public let imageURL: URL?

    /// Creates a new instanse of `SelectedAvatar`
    /// - Parameters:
    ///   - id: The avatar id
    ///   - name: The avatar name
    ///   - imageURL: The avatar representative image URL
    ///   - replaceMyselfName: Whether to replace or not the name to "Myself" in case of detecting this record belongs to the connected user
    public init(id: String, name: String, imageURL: URL?, replaceMyselfName: Bool = true) {
        self.id = id
        self.imageURL = imageURL
        if replaceMyselfName, MaisonKitUser.currentLoggedInUser?.id == id {
            self.name = Labels.myselfName
        } else {
            self.name = name
        }
    }
}
