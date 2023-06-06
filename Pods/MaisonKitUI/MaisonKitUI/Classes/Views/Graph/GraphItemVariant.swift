// Copyright © 2023 LVMH. All rights reserved.

/// The available variants for a `GraphVariant`.
/// Note: variants in the stylist are `String`s so even though these variants are the defaults ones, custom variants can be created.
public struct GraphItemVariant: Variant {

    /// The `bar`
    public static let accent: GraphItemVariant = "accent"

    /// The `one` variant indicate a color
    public static let one: GraphItemVariant = "one"

    /// The `two` variant indicate a color
    public static let two: GraphItemVariant = "two"

    /// The `three` variant indicate a color
    public static let three: GraphItemVariant = "three"

    /// The `four` variant indicate a color
    public static let four: GraphItemVariant = "four"

    /// The `five` variant indicate a color
    public static let five: GraphItemVariant = "five"

    /// The `six` variant indicate a color
    public static let six: GraphItemVariant = "six"

    /// The `seven` variant indicate a color
    public static let seven: GraphItemVariant = "seven"

    /// The `eight` variant indicate a color
    public static let eight: GraphItemVariant = "eight"

    /// The `nine` variant indicate a color
    public static let nine: GraphItemVariant = "nine"

    /// The `ten` variant indicate a color
    public static let ten: GraphItemVariant = "ten"

    public let rawValue: String

    public init(stringLiteral value: StringLiteralType) {
        self.rawValue = value
    }

    public init?(rawValue: String) {
        self.rawValue = rawValue
    }
}
