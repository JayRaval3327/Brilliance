// Copyright © 2022 LVMH. All rights reserved.

import Foundation

public extension GenericForm {
    /// A section for a form in the  generic form.
    /// Sections are used to divide different parts of a form, and can have a title above the fields in that section.
    struct Section<Object> {

        /// Optional. A title to display above the fields in the section.
        public var title: String?
        /// The fields that make up this section.
        /// If this property is empty (`[]`), the whole section will be hidden.
        public var fields: [GenericForm.Field<Object>]

        /// Creates a new `FormSection`
        /// - Parameters:
        ///   - title: Optional. A title to display above the fields in the section. Defaults to `nil`.
        ///   - fields: The fields that make up this section.
        ///   If this property is empty (`[]`), the whole section will be hidden.
        public init(title: String? = nil, fields: [GenericForm.Field<Object>]) {
            self.title = title
            self.fields = fields
        }
    }
}

public extension GenericForm.Section {
    mutating func replaceField(withID fieldID: FieldID, withField newField: GenericForm.Field<Object>) {
        guard let index = self.fields.firstIndex(where: { $0.id == fieldID }) else { return }
        self.fields[index] = newField
    }
}
