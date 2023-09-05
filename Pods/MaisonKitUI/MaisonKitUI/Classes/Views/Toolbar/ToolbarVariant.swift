// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The available variants for a `Toolbar`.
public struct ToolbarVariant: Variant {

    /// The identifier of the variant.
    public let rawValue: String

    public init(stringLiteral value: StringLiteralType) {
        self.rawValue = value
    }

    public init?(rawValue: String) {
        self.rawValue = rawValue
    }

    /// The `search` variant.
    public static let search: ToolbarVariant = "search"

    /// The `tabs` variant.
    public static let tabs: ToolbarVariant = "tabs"

}
