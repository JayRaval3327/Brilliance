// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension Optional where Wrapped == FormFieldTextValue.FormFieldTextValueUiVariation {
    var keyboardType: UIKeyboardType {
        return self?.keyboardType ?? .default
    }
}

extension FormFieldTextValue.FormFieldTextValueUiVariation {
    var keyboardType: UIKeyboardType {
        switch self {
        case .email:
            return .emailAddress
        case .phone:
            return .phonePad
        case .url:
            return .URL
        case .textarea, ._default:
            return .default
        }
    }
}
