// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension Validation where T == String {
    static func array(validators: [FormSchemaFieldValidation], isRequired: Bool) -> Self {
        return Validation(closure: { value in
            if value.isEmpty {
                return !isRequired
            }
            let range = NSRange(location: 0, length: value.utf16.count)
            do {
                for validator in validators {
                    let regex = try NSRegularExpression(pattern: validator.validator.value)
                    if regex.numberOfMatches(in: value, range: range) == 0 {
                        return false
                    }
                }
            } catch {
                return false
            }
            return true

        }, showIndicator: isRequired)
    }
}
