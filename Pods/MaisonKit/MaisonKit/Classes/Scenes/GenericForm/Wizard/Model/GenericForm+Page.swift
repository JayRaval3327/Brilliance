// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension GenericForm {
    /// A page for a form in the  generic form.
    /// Pages are used to divide different parts of a form, and can have a title above the sections in the page.
    struct Page<Object> {
        /// An identifier for this form page
        public let id: String
        /// Optional. A title to display above the sections in the page.
        public let title: String?
        /// The sections that make up this page. This property cannot be empty.
        /// Sections are used to divide different parts of a form, and can have a title above the fields in that section.
        public let sections: [GenericForm.Section<Object>]

        /// Creates a new `GenericForm.page`
        /// - Parameters:
        ///   - id: An identifier for this page.
        ///   - title: Optional. A title to display above the fields in the section. Defaults to `nil`.
        ///   - sections: The sections that make up this page. This property cannot be empty.
        ///     Sections are used to divide different parts of a form, and can have a title above the fields in that section.
        public init(id: String, title: String? = nil, sections: [GenericForm.Section<Object>]) {
            self.id = id
            self.title = title
            self.sections = sections
        }
    }
}
