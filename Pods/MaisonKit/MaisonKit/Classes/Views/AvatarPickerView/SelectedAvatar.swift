// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// An object for declering a basic advisor info for presenting as a selected advisor
public struct SelectedAvatar: Equatable, Identifiable {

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
    public init(id: String, name: String, imageURL: URL?) {
        self.id = id
        self.name = name
        self.imageURL = imageURL
    }
}
