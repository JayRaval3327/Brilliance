// Copyright © 2023 LVMH. All rights reserved.

import Foundation

extension FormSchemaField {
    var valueForDependetPicklistOptions: String? {
        switch self.value {
        case .formFieldSinglePicklistValue(let field):
            return field.value
        case .formFieldTextValue(let field):
            return field.value
        case .formFieldDependentSinglePicklistValue(let field):
            return field.value
        default:
            return nil
        }
    }
}
