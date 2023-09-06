// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The variants of the `ButtonLabel` view.
/// Note: variants in the stylist are `String`s so even though these variants are the defaults ones, custom variants can be created.
public struct ButtonLabelVariant: Variant {
    /// The `Highlighted` variant. Use this variant to style the `ButtonLabel` when it is highlighted.
    public static let highlighted: ButtonLabelVariant = "highlighted"
    /// The `focused` variant. Use this variant to style the `ButtonLabel` when it is focused.
    public static let focused: ButtonLabelVariant = "focused"
    /// The `Disabled` variant. Use this variant to style the `ButtonLabel` when it is disabled.
    public static let disabled: ButtonLabelVariant = "disabled"

    public let rawValue: String

    public init(stringLiteral value: StringLiteralType) {
        self.rawValue = value
    }

    public init?(rawValue: String) {
        self.rawValue = rawValue
    }
}
