// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI

/// The available variants for a `Tag`.
/// Note: variants in the stylist are `String`s so even though these variants are the defaults ones, custom variants can be created.
public struct TagVariant: Variant {

    /// The `highlighted` type variant. Use this to indicate that the `Tag` is in highlighted state.
    public static let highlighted: TagVariant = "highlighted"
    /// The `appointments` type variant.
    public static let appointments: TagVariant = "appointments"
    /// The `consultation` type variant.
    public static let consultation: TagVariant = "consultation"
    /// The `important` type variant.
    public static let important: TagVariant = "important"
    /// The `newsletter` type variant. Use this to indicate that  is important..
    public static let newsletter: TagVariant = "newsletter"
    /// The `outreaches` type variant.
    public static let outreaches: TagVariant = "outreaches"
    /// The `transactions` type variant.
    public static let transactions: TagVariant = "transactions"
    /// The `alert` type variant. Use this to indicate that the `Tag` is in alert state.
    public static let alert: TagVariant = "alert"
    /// The `success` type variant. Use this to indicate that the `Tag` is in success state.
    public static let success: TagVariant = "success"
    /// The `fail` type variant. Use this to indicate that the `Tag` is in fail state.
    public static let fail: TagVariant = "fail"

    public let rawValue: String

    public init(stringLiteral value: StringLiteralType) {
        self.rawValue = value
    }

    public init?(rawValue: String) {
        self.rawValue = rawValue
    }
}
