// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension GenericForm {

    /// The generic form validation error types
    enum ValidationError: Error {
        /// Error on the fields
        case fields([GenericForm.FieldError])
        /// A general error to present. usually will be a validation server error
        case general(ErrorDisplayable)
    }
}
