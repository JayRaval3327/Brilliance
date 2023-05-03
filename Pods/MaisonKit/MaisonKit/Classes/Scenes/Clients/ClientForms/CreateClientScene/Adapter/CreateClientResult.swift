// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The result response object after creating a client
public struct CreateClientResult {

    /// The client ID
    public let clientID: String

    /// Creates a new instance of `CreateClientResult`
    /// - Parameters:
    ///   - clientID: The client ID
    public init(clientID: String) {
        self.clientID = clientID
    }
}
