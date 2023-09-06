// Copyright © 2022 LVMH. All rights reserved.

import Foundation

/// An object for declering a basic client info for presenting as a selected client
public struct SelectedClient: Equatable {

    /// The client id
    public let id: String
    /// The client name
    public let name: String

    /// Creates a new instanse of `SelectedClient`
    /// - Parameters:
    ///   - id: The client id
    ///   - name: The client name
    public init(id: String, name: String) {
        self.id = id
        self.name = name
    }
}
