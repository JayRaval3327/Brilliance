// Copyright © 2023 LVMH. All rights reserved.

import Foundation
/// The available variants for a `TaskRow`.
/// Note: variants in the stylist are `String`s so even though these variants are the defaults ones, custom variants can be created.
public struct TaskRowVariant: Variant {

    /// The `cpmpleted` type variant. Used to show completed status
    public static let completed: TaskRowVariant = "completed"
    /// The `selected` type variant. Used this show selected status
    public static let selected: TaskRowVariant = "selected"

    public let rawValue: String

    public init(stringLiteral value: StringLiteralType) {
        self.rawValue = value
    }

    public init?(rawValue: String) {
        self.rawValue = rawValue
    }
}
