// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension FormSection where Object == AnyFormData {
    static func build(from section: FormSchemaSection) -> FormSection<Object> {

        let fields = [GFField<AnyFormData>].create(from: section)

        return FormSection(title: section.sectionTitle.map { MKLocalizedString($0, comment: "") },
                           fields: fields)
    }
}
