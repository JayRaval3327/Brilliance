// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension GenericForm.Page where Object == AnyFormData {
    init(page: FormSchemaPage) {
        let sections = page.sections.map { section in
            return GenericForm.Section(section: section)
        }
        self.init(id: "\(page.pageId)",
                  title: page.pageTitle.map { MKLocalizedString($0, comment: "The title for the page") },
                  sections: sections)
    }
}
