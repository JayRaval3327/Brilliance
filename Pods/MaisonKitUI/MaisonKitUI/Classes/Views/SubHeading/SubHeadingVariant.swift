// Copyright © 2022 LVMH. All rights reserved.

/// The available variants for a `Subheading`.
/// Note: variants in the stylist are `String`s so even though these variants are the defaults ones, custom variants can be created.
public struct SubHeadingVariant: Variant {

    /// The `error` type variant. Use this to grab the user's attention for errors.
    public static let error: SubHeadingVariant = "error"

    public let rawValue: String

    public init(stringLiteral value: StringLiteralType) {
        self.rawValue = value
    }

    public init?(rawValue: String) {
        self.rawValue = rawValue
    }
}
