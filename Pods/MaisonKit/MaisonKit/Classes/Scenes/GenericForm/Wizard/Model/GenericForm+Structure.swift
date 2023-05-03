// Copyright © 2023 LVMH. All rights reserved.

import Foundation

extension GenericForm {
    /// A type to hold the pages and rules for a form.
    public struct Structure<Object> {
        /// The pages that make up this form.
        public let pages: [GenericForm.Page<Object>]
        /// The set of rules that apply to the fields in the form.
        public let rules: FieldRuleDictionary<Object>

        /// Creates a new `GenericForm.Structure` with the given pages and rules
        /// - Parameters:
        ///   - pages: The pages that make up this form.
        ///   - rules: The set of rules that apply to the fields in the form.
        public init(pages: [GenericForm.Page<Object>], rules: FieldRuleDictionary<Object>) {
            self.pages = pages
            self.rules = rules
        }
    }
}
