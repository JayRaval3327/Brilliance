// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension GenericForm.Section where Object == AnyFormData {
    init(section: FormSchemaSection) {
        let fields = section.fields.compactMap { field in
            return GenericForm.Field(field: field)
        }
        self.init(title: section.sectionTitle.map { MKLocalizedString($0, comment: "The title for the section") },
                  fields: fields)
    }
}
