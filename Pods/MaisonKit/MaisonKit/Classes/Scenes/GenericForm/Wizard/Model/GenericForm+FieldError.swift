// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension GenericForm {
    struct FieldError {
        /// The ID of the field that the error is reflecting. This is used to match up the error with the field and display it correctly.
        public let fieldID: String
        /// A variant to use for this error. MaisonKit ships with `error` and `warning`.
        public let variant: Variant
        /// Optional. An icon to use on the field when this error occurs. This will usually replace other icons in the field type (like a clear button, for example)
        public let icon: ImageSource?
        /// Optional. A string to use to override the title in teh field. This is used when we want the error to replace
        /// the content of the field, for example when a field requires to load its values but the loading failed.
        public let titleOverride: String?
        /// Optional. A message displayed for more context with the error.
        public let message: String?
        /// Whether or not this error should block continuing to the next page
        public let blocksNextPage: Bool
        /// Optional. If available, defines the action that will be performed when the user taps the field while the error is present.
        /// This is useful for when a field is to be reloaded after an error.
        public let action: (() -> Void)?

        /// Creates a new `GenericForm.FieldError`
        /// - Parameters:
        ///   - fieldID: The ID of the field that the error is reflecting. This is used to match up the error with the field and display it correctly.
        ///   - variant: A variant to use for this error. MaisonKit ships with `error` and `warning`.
        ///   - icon: Optional. An icon to use on the field when this error occurs.
        ///   This will usually replace other icons in the field type (like a clear button, for example). Defaults to `nil`.
        ///   - message: Optional. A message displayed for more context with the error. Defaults to `nil`.
        ///   - blocksNextPage: Whether or not this error should block continuing to the next page. Defaults to `false`.
        ///   - titleOverride: Optional. A string to use to override the title in teh field. This is used when we want the error to replace
        ///   the content of the field, for example when a field requires to load its values but the loading failed. Defaults to `nil`.
        ///   - action: Optional. If available, defines the action that will be performed when the user taps the field while the error is present.
        ///   This is useful for when a field is to be reloaded after an error. Defaults to `nil`.
        public init(fieldID: String,
                    variant: Variant,
                    icon: ImageSource? = nil,
                    message: String? = nil,
                    blocksNextPage: Bool = false,
                    titleOverride: String? = nil,
                    action: (() -> Void)? = nil) {
            self.fieldID = fieldID
            self.variant = variant
            self.icon = icon
            self.message = message
            self.blocksNextPage = blocksNextPage
            self.titleOverride = titleOverride
            self.action = action
        }
    }
}
