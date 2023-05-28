// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The available variants for a `NoteInstructions`.
/// Note: variants in the stylist are `String`s so even though these variants are the defaults ones, custom variants can be created.
public struct NoteInstructionsVariant: Variant {

    /// The `alert` type variant. Use this to grab the user's attention to the instruction
    public static let alert: NoteInstructionsVariant = "alert"

    public let rawValue: String

    public init(stringLiteral value: StringLiteralType) {
        self.rawValue = value
    }

    public init?(rawValue: String) {
        self.rawValue = rawValue
    }
}
