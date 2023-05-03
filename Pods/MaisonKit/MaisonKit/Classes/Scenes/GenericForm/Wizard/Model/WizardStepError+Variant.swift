// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension GenericForm.FieldError {

    /// The variant to use for the error. This is used to create the variant that the stylist will use to style the form field.
    struct Variant: ExpressibleByStringLiteral {

        /// The text value of the variant
        public let value: String

        public init(stringLiteral: String) {
            self.value = stringLiteral
        }
    }
}

public extension GenericForm.FieldError.Variant {
    /// A convenience initializer for an `error` variant
    static let error: Self = "error"
    /// A convenience initializer for a `warning` variant
    static let warning: Self = "warning"
}
