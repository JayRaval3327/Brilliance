// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension FormSchemaField {
    var title: String {
        let translationKey: String? = {
            switch self.value {
            case .typedValueBoolean(let value):
                return value.translationKey
            case .typedValueCurrency(let value):
                return value.translationKey
            case .typedValueDate(let value):
                return value.translationKey
            case .typedValueDatetime(let value):
                return value.translationKey
            case .typedValueMultiPicklist(let value):
                return value.translationKey
            case .typedValueMultiText(let value):
                return value.translationKey
            case .typedValueNumber(let value):
                return value.translationKey
            case .typedValuePicklist(let value):
                return value.translationKey
            case .typedValueText(let value):
                return value.translationKey
            case .none:
                return ""
            }
        }()
        return translationKey.map { MKLocalizedString($0, comment: "") } ?? ""
    }
}
