// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The available variants for a `ButtonActionRow`.
/// Note: variants in the stylist are `String`s so even though these variants are the defaults ones, custom variants can be created.
public struct ButtonActionRowVariant: Variant {

    /// The `highlighted` type variant. Use this to show the user that the row is currently selected.
    public static let highlighted: ButtonActionRowVariant = "highlighted"

    /// The `disabled` type variant. Use this to show the user that the row is currently disabled for interaction.
    public static let disabled: ButtonActionRowVariant = "disabled"

    public let rawValue: String

    public init(stringLiteral value: StringLiteralType) {
        self.rawValue = value
    }

    public init?(rawValue: String) {
        self.rawValue = rawValue
    }
}
