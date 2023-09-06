// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension GenericForm {
    /// A page for a form in the  generic form.
    /// Pages are used to divide different parts of a form, and can have a title above the sections in the page.
    struct Page<Object> {
        /// An identifier for this form page
        public let id: String
        /// Optional. A title to display above the sections in the page.
        public var title: String?
        /// The sections that make up this page. This property cannot be empty.
        /// Sections are used to divide different parts of a form, and can have a title above the fields in that section.
        public var sections: [GenericForm.Section<Object>]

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

public extension GenericForm.Page {
    mutating func replaceField(withID fieldID: FieldID, with newField: GenericForm.Field<Object>) {
        let findFieldClosure: (GenericForm.Section<Object>) -> Bool = { section in
            section.fields.contains(where: { $0.id == fieldID })
        }
        guard let sectionIndex = self.sections.firstIndex(where: findFieldClosure) else { return }
        var sectionToReplace = self.sections[sectionIndex]

        sectionToReplace.replaceField(withID: fieldID, withField: newField)
        self.sections[sectionIndex] = sectionToReplace
    }
}
