// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

extension FormFieldState {
    init?<Value: EmptyStateRepresentable>(error: GenericForm.FieldError?, value: Value, isEnabled: Bool) {
        if let error {
            self.init(rawValue: error.variant.value)
            return
        }

        guard isEnabled else {
            self = .disabled
            return
        }

        guard value.isEmpty else { return nil }
        self = .placeholder
    }

    init?<Value>(error: GenericForm.FieldError?, value: Value?, isEnabled: Bool) {
        if let error {
            self.init(rawValue: error.variant.value)
            return
        }

        guard isEnabled else {
            self = .disabled
            return
        }

        if value != nil {
            return nil
        }
        self = .placeholder
    }
}
