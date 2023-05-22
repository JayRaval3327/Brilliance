// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The available variants for a `Toast`.
public struct ToastVariant: Variant {

    /// The identifier of the variant.
    public let rawValue: String

    public init(stringLiteral value: StringLiteralType) {
        self.rawValue = value
    }

    public init?(rawValue: String) {
        self.rawValue = rawValue
    }

    /// The `fail` type variant. Use this to grab the user's attention for errors.
    public static let fail: ToastVariant = "fail"

    /// The `success` type variant. Use this to grab the user's attention for success.
    public static let success: ToastVariant = "success"

}
