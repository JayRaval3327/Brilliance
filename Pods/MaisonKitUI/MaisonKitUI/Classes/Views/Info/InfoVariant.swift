// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The available variants for a `Info`.
/// Note: variants in the stylist are `String`s so even though these variants are the defaults ones, custom variants can be created.
public struct InfoVariant: Variant {

    /// The `error` type variant. Use this to grab the user's attention for errors and alerts.
    public static let error: InfoVariant = "error"
    /// The `highlighted` type variant. Use this to grab the user's attention.
    public static let highlighted: InfoVariant = "highlighted"

    public let rawValue: String

    public init(stringLiteral value: StringLiteralType) {
        self.rawValue = value
    }

    public init?(rawValue: String) {
        self.rawValue = rawValue
    }
}
