// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import MaisonKitUI

public extension GenericForm {
    /// A page for a form in the  generic form.
    /// Pages are used to divide different parts of a form, and can have a title above the sections in the page.
    struct Page<Object> {
        /// An identifier for this form page
        public let id: String
        /// The title to display on the page
        @available(*, deprecated, message: "Deprecated on version 0.30.0. Use `heading` instead.")
        public var title: String?
        /// Optional. A View to display above the sections in the page.
        public var heading: (any View)?
        /// The sections that make up this page. This property cannot be empty.
        /// Sections are used to divide different parts of a form, and can have a title above the fields in that section.
        public var sections: [GenericForm.Section<Object>]

        /// Creates a new `GenericForm.page`
        /// - Parameters:
        ///   - id: An identifier for this page.
        ///   - heading: Optional. A closure that returns a view to display above the fields in the section.
        ///   - sections: The sections that make up this page. This property cannot be empty.
        ///     Sections are used to divide different parts of a form, and can have a title above the fields in that section.
        public init<Header: View>(id: String, @ViewBuilder heading: () -> Header?, sections: [GenericForm.Section<Object>]) {
            self.id = id
            self.heading = heading()
            self.sections = sections
        }

        /// Creates a new `GenericForm.page`
        /// - Parameters:
        ///   - id: An identifier for this page.
        ///   - heading: Optional. A struct to create an `HeadingFeature` to display above the fields in the section.
        ///   - sections: The sections that make up this page. This property cannot be empty.
        ///     Sections are used to divide different parts of a form, and can have a title above the fields in that section.
        public init(id: String, heading: HeadingData?, sections: [GenericForm.Section<Object>]) {
            self.id = id
            self.heading = heading.map { HeadingFeature(icon: $0.icon,
                                                        title: $0.title,
                                                        subtitle: $0.subtitle,
                                                        info: $0.info.map { Info(infoValue: $0.value) }) }
            self.sections = sections
        }

        /// Creates a new `GenericForm.page`
        /// - Parameters:
        ///   - id: An identifier for this page.
        ///   - sections: The sections that make up this page. This property cannot be empty.
        ///     Sections are used to divide different parts of a form, and can have a title above the fields in that section.
        public init(id: String, sections: [GenericForm.Section<Object>]) {
            self.id = id
            self.heading = nil
            self.sections = sections
        }

        /// Creates a new `GenericForm.page`
        /// - Parameters:
        ///   - id: An identifier for this page.
        ///   - title: Optional. A title that will be displayed into a `HeadingFeature` component. Defaults to `nil`.
        ///   - sections: The sections that make up this page. This property cannot be empty.
        ///     Sections are used to divide different parts of a form, and can have a title above the fields in that section.
        @available(*, deprecated, message: "Deprecated on version 0.30.0. Use `init(id:heading:sections:)` instead.")
        public init(id: String, title: String? = nil, sections: [GenericForm.Section<Object>]) {
            self.id = id
            self.title = title
            self.heading = title.map { HeadingFeature(icon: nil, title: $0, subtitle: nil, info: nil) }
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
