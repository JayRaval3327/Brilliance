// Copyright © 2023 LVMH. All rights reserved.

/// The available variants for a `BlockStatsWithBar`.
/// Note: variants in the stylist are `String`s so even though these variants are the defaults ones, custom variants can be created.
public struct BlockStatsVariant: Variant {

    /// The `small`  variant used for small block
    public static let small: BlockStatsVariant = "bar-small"
    /// The `medium` variant used for medium block
    public static let medium: BlockStatsVariant = "bar-medium"
    /// The `large` variant used for large block
    public static let large: BlockStatsVariant = "bar-large"
    /// The `circleWide` variant used for circle graph in the block
    public static let circleWide: BlockStatsVariant = "circle-wide"
    /// The `circle2Wide` variant used for circle graph in the block
    public static let circle2Wide: BlockStatsVariant = "circle2-wide"
    /// The `circle3Wide` variant used for circle graph in the block
    public static let circle3Wide: BlockStatsVariant = "circle3-wide"

    public let rawValue: String

    public init(stringLiteral value: StringLiteralType) {
        self.rawValue = value
    }

    public init?(rawValue: String) {
        self.rawValue = rawValue
    }
}
