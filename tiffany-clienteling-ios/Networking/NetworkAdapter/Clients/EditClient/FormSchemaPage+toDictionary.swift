// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit
import MaisonKitUI

extension FormSchemaPage {
    func formFieldsAsDynamicData() -> [String: Any] {
        return self.sections.flatMap(\.fields)
            .reduce([String: Any]()) { partialResult, next in
                var partialResult = partialResult
                switch next.value {
                case .typedValueBoolean(let value):
                    partialResult[next.fieldId] = value.value
                case .typedValueDate(let value):
                    if next.fieldType == .birthdayDate, let birthday = value.value?.value {
                        let day = Calendar.gregorian.component(.day, from: birthday)
                        let month = Calendar.gregorian.component(.month, from: birthday)
                        let year = Calendar.gregorian.component(.year, from: birthday)
                        partialResult[next.fieldId] = Birthday(day: day,
                                                               month: month,
                                                               year: year != NetworkAdapter.defaultBirthdayYear ? year : nil)
                    } else {
                        partialResult[next.fieldId] = value.value?.value
                    }
                case .typedValueMultiPicklist(let value):
                    guard let options = value.picklistOptions,
                            !options.isEmpty else { break }
                    // Get all selected items
                    let itemIDs = value.value?.components(separatedBy: ",") ?? []
                    let filteredOptions = options.filter { item in
                        return itemIDs.contains(item.value)
                    }.map {
                        return SelectionListItem(id: $0.value, title: $0.label)
                    }
                    partialResult[next.fieldId] = filteredOptions
                case .typedValueMultiText(let value):
                    partialResult[next.fieldId] = value.value
                case .typedValueNumber(let value):
                    partialResult[next.fieldId] = value.value
                case .typedValuePicklist(let value):
                    guard let options = value.picklistOptions,
                          !options.isEmpty else { break }
                    // Get possible selected option
                    let selectedOption = options.first { item in
                        return item.value == value.value
                    }.map {
                        return SelectionListItem(id: $0.value, title: $0.label)
                    }
                    partialResult[next.fieldId] = selectedOption
                case .typedValueText(let value):
                    partialResult[next.fieldId] = value.value
                case .none, .typedValueCurrency, .typedValueDatetime:
                    break
                }
                return partialResult
            }
    }
}
