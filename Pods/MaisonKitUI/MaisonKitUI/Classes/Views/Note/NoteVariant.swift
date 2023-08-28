// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// Variant for the `Note` view
public struct NoteVariant: Variant {

    /// This variant make the `Note` text color red to catch user's attention
    public static let alert: NoteVariant = "alert"

    public let rawValue: String

    public init(stringLiteral value: StringLiteralType) {
        self.rawValue = value
    }

    public init?(rawValue: String) {
        self.rawValue = rawValue
    }
}
