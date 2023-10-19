// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public struct InfoData: Identifiable {
    /// the idetifier of the data.
    public let id: String
    /// The info title
    public let label: String
    /// The info value
    public let value: String
    /// A varaible to be applied to the info.
    public let variant: InfoVariant?

    /// Create new `InfoData`
    /// - Parameters:
    ///   - label: The info title
    ///   - value: The info value
    ///   - variant: Optional. A varaible to be applied to the info.
    public init(label: String, value: String, variant: InfoVariant? = nil) {
        self.id = UUID().uuidString
        self.label = label
        self.value = value
        self.variant = variant
    }
}
