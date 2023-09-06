// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit
import MaisonKitUI
import SwiftUI
import StylableSwiftUI

extension FormSchemaPage {
    // swiftlint:disable:next cyclomatic_complexity function_body_length
    func formFieldsAsDynamicData() -> [String: Any] {
        let allFields = self.sections.flatMap(\.fields)
            .compactMap { $0 }

        return allFields
            .reduce(into: [String: Any]()) { partialResult, next in
                switch next.value {
                case .formFieldCollapsableElementValue(let value):
                    partialResult[next.fieldId] = value.value
                case .formFieldBirthdayDateValue(let date):
                    if let birthday = date.value {
                        guard let components = birthday.dateComponentsFromDateString else { break }
                        partialResult[next.fieldId] = Birthday(day: components.day!,
                                                               month: components.month!,
                                                               year: components.year)
                    } else {
                        partialResult[next.fieldId] = nil
                    }
                case .formFieldBooleanValue(let bool):
                    partialResult[next.fieldId] = bool.value
                case .formFieldDateValue(let date):
                    guard let dateValue = date.value?.value else { break }
                    partialResult[next.fieldId] = DateContext(date: dateValue, isDateOnly: false)
                case .formFieldMultiPicklistValue(let value):
                    switch value.picklistOptions {
                    case .picklistImageOptions(let picklistImageOptions):
                        let options = picklistImageOptions.options.map(\.carouselData)
                        partialResult[next.fieldId] = options.filter { value.value?.contains($0.id) ?? false }
                    case .picklistTextOptions(let picklistTextOptions):
                        let options = picklistTextOptions.options.map {
                            return SelectionListItem(id: $0.value, title: $0.label)
                        }
                        partialResult[next.fieldId] = options.filter { value.value?.contains($0.id) ?? false }
                    }
                case .formFieldSinglePicklistValue(let value):
                    switch value.picklistOptions {
                    case .picklistImageOptions(let picklistImageOptions):
                        let options = picklistImageOptions.options.map(\.carouselData)
                        partialResult[next.fieldId] = options.first { $0.id == value.value }
                    case .picklistTextOptions(let picklistTextOptions):
                        let options = picklistTextOptions.options.map {
                            return SelectionListItem(id: $0.value, title: $0.label)
                        }
                        partialResult[next.fieldId] = options.first { $0.id == value.value }
                    }
                case .formFieldTextValue(let text):
                    partialResult[next.fieldId] = text.value
                case .formFieldDateTimeValue(let datetime):
                    guard let dateValue = datetime.value?.value else { break }
                    partialResult[next.fieldId] = DateContext(date: dateValue, isDateOnly: false)
                case .formFieldSignatureValue:
                    // we don't get signatures from the server
                    break
                case .formFieldDependentMultiPicklistValue(let value):
                    guard let dependentField = allFields.first(where: { $0.fieldId == value.dependsOn }),
                          let dependentFieldValue = dependentField.valueForDependetPicklistOptions,
                          let options = value.dataSource[dependentFieldValue] else { break }
                    partialResult[next.fieldId] = options.filter { value.value?.contains($0.value) ?? false }.map {
                        return SelectionListItem(id: $0.value, title: $0.label)
                    }
                case .formFieldDependentSinglePicklistValue(let value):
                    guard let dependentField = allFields.first(where: { $0.fieldId == value.dependsOn }),
                          let dependentFieldValue = dependentField.valueForDependetPicklistOptions,
                          let options = value.dataSource[dependentFieldValue] else { break }
                    partialResult[next.fieldId] = options.first(where: { value.value == $0.value }).map {
                        return SelectionListItem(id: $0.value, title: $0.label)
                    }
                }
            }
    }
}

extension ImagePicklistOption {
    var carouselData: ImageCarouselData {
        switch self.representation {
        case .imagePicklistValueHexCode(let hex):
            return ImageCarouselData(id: self.value,
                                     content: .hex(hex.value),
                                     subtitle: self.label,
                                     badge: nil)
        case .imagePicklistValueIcon(let value):
            return ImageCarouselData(id: self.value,
                                     content: .image(.styledImage(identifier: StylistIdentifier(value.value))),
                                     subtitle: self.label,
                                     badge: nil)
        case .imagePicklistValueImageURL(let imageURL):
            return ImageCarouselData(id: self.value,
                                     content: .image(.url(imageURL.value)),
                                     subtitle: self.label,
                                     badge: nil)
        }
    }
}
extension String {

    var dateComponentsFromDateString: DateComponents? {
        let components = self.components(separatedBy: "-")
        if components.count == 2 { // "MM-DD"
            return DateComponents(calendar: .gregorian, month: Int(components[0]), day: Int(components[1]))
        } else if components.count == 3 {  // "YYYY-MM-DD"
            return DateComponents(calendar: .gregorian, year: Int(components[0]), month: Int(components[1]), day: Int(components[2]))
        } else {
            return nil
        }
    }
}
