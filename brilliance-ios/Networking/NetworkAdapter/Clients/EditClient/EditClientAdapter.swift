// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit
import Combine
import MaisonKitUI

extension NetworkAdapter: EditClientAdapter {

    static let defaultBirthdayYear = 1901

    func getEditClientFields(clientID: String) -> AnyPublisher<Result<AnyFormDisplayable, ErrorDisplayable>, Error> {
        return self.networking.clientsControllerGetFormSchemaByResourceId(clientId: clientID)
            .unwrapDefaultSuccessResponse()
            .tryMap { schema -> FormSchemaPage in
                guard let page = schema.pages.first else {
                    throw DefaultAPIError()
                }
                return page
            }
            .mapToResultViewModel { page -> AnyFormDisplayable in
                let sections = page.sections.compactMap {
                    return FormSection.build(from: $0)
                }

                let formData = AnyFormData(data: page.formFieldsAsDynamicData())

                return AnyFormDisplayable(sections: sections, data: formData)
            }
    }

    func saveClient(clientID: String, data: AnyFormData) -> AnyPublisher<Result<Void, ErrorDisplayable>, Error> {
        // Only boolean, number and string changes are supported, but from the GET endpoint we receive
        // an array of `TypedValue` fields (which can have bool, date, picklist, text, number) so we
        // have to map the types we send to the SDK back to what the API expects
        let changes = data.diff.compactMap { key, value in
            // If the value is nil, it's a deletion
            guard let value else {
                return ClientChanges(fieldId: key)
            }
            if let bool = value as? Bool {
                return ClientChanges(fieldId: key, value: .bool(bool))
            }
            if let date = value as? Date {
                return ClientChanges(fieldId: key, value: .string(DateFormatter.utcDateOnly.string(from: date)))
            }
            if let birthday = value as? Birthday {
                let dateComponents = DateComponents(calendar: .gregorian,
                                                    timeZone: TimeZone(secondsFromGMT: 0),
                                                    year: birthday.year ?? Self.defaultBirthdayYear,
                                                    month: birthday.month,
                                                    day: birthday.day)
                guard let date = dateComponents.date else { return nil }
                return ClientChanges(fieldId: key, value: .string(DateFormatter.utcDateOnly.string(from: date)))
            }
            if let multiPicklist = value as? [SelectionListItem] {
                return ClientChanges(fieldId: key, value: .string(multiPicklist.map { $0.id }.joined(separator: ",")))
            }
            if let singlePicklist = value as? SelectionListItem {
                return ClientChanges(fieldId: key, value: .string(singlePicklist.id))
            }
            if let text = value as? String {
                return ClientChanges(fieldId: key, value: .string(text))
            }
            if let number = value as? Double {
                return ClientChanges(fieldId: key, value: .double(number))
            }
            return nil
        }

        return self.networking.clientsControllerUpdateClient(clientId: clientID,
                                                             patchOrPostClient: changes)
        .unwrapDefaultSuccessResponse()
        .onFinished { [weak self] in
            self?.updateClientDetails(for: clientID)
            self?.updateClientHeader(for: clientID)
        }
        .mapToResultViewModel { _ in }
    }

    func getConfirmEditClientFields(clientID: String, data: AnyFormData) -> AnyPublisher<Result<[EditedField], ErrorDisplayable>, Error> {
        return self.networking.clientsControllerGetFormSchemaByResourceId(clientId: clientID)
            .unwrapDefaultSuccessResponse()
            .tryMap { schema -> FormSchemaPage in
                guard let page = schema.pages.first else {
                    throw DefaultAPIError()
                }
                return page
            }
            .mapToResultViewModel { page -> [EditedField] in
                let allFields = page.sections.flatMap {
                    return $0.fields
                }

                return allFields.compactMap { field -> EditedField? in
                    guard data.diff.keys.contains(field.fieldId) else { return nil }
                    guard let value = field.value else { return nil }
                    guard let newValue = data.diff[field.fieldId] else { return nil }

                    return self.buildEditedField(title: field.title, fieldType: field.fieldType, from: value, newValue: newValue)
                }
            }
    }

    private func buildEditedField(title: String, fieldType: FieldType?, from value: TypedValue, newValue: Any?) -> EditedField? {
        // Get all fields, and for each field:
        // If it is not in the diff, continue
        // Get the value and compare:
        // If the value is `nil` in the diff, the value was removed
        // If the value was `nil` or empty before and it now is not `nil` it is added
        // Otherwise the value was updated
        switch value {
        case .typedValueBoolean(let boolean):
            return self.buildEditedField(title: title,
                                         newValue: (newValue as? Bool).map { $0 ? "Yes" : "No" },
                                         oldValue: boolean.value.map { $0 ? "Yes" : "No" })
        case .typedValueCurrency:
            // Not currently supported
            return nil
        case .typedValueDate(let date):
            if fieldType == .birthdayDate {
                let oldComponents = date.value.map { return Calendar.gregorian.dateComponents([.year, .month, .day], from: $0.value) }
                let oldBirthday = oldComponents.map { Birthday(day: $0.day!,
                                                               month: $0.month!,
                                                               year: $0.year == NetworkAdapter.defaultBirthdayYear ? nil : $0.year) }
                return self.buildEditedField(title: title,
                                             newValue: (newValue as? Birthday).map { $0.toString() },
                                             oldValue: oldBirthday?.toString())
            } else {
                return self.buildEditedField(title: title,
                                             newValue: (newValue as? Date).map { DateFormatter.default.string(from: $0) },
                                             oldValue: date.value.map { DateFormatter.default.string(from: $0.value) })
            }
        case .typedValueDatetime:
            // Not currently supported
            return nil
        case .typedValueMultiPicklist(let pickList):
            guard let items = newValue as? [SelectionListItem] else { return nil }
            guard let oldItems = pickList.value?.components(separatedBy: ",") else { return nil }
            return self.buildEditedField(title: title,
                                         newValue: items.map { $0.title }.joined(separator: ", "),
                                         oldValue: pickList.picklistOptions?.filter { oldItems.contains($0.value) }.map { $0.value }.joined(separator: ", "))
        case .typedValueMultiText(let multiText):
            return self.buildEditedField(title: title,
                                         newValue: newValue as? String,
                                         oldValue: multiText.value?.joined(separator: "\n"))
        case .typedValueNumber(let number):
            return self.buildEditedField(title: title,
                                         newValue: (newValue as? Double).map { "\($0)" },
                                         oldValue: number.value.map { "\($0)" })
        case .typedValuePicklist(let pickList):
            return self.buildEditedField(title: title,
                                         newValue: (newValue as? SelectionListItem)?.title,
                                         oldValue: pickList.picklistOptions?.first { pickList.value == $0.value }?.label)
        case .typedValueText(let text):
            return self.buildEditedField(title: title,
                                         newValue: newValue as? String,
                                         oldValue: text.value)
        }
    }

    private func buildEditedField(title: String, newValue: String?, oldValue: String?) -> EditedField? {
        if newValue == nil, let oldValue {
            return EditedField(operation: .removed, title: title, value: oldValue)
        }

        if oldValue == nil, let newValue {
            return EditedField(operation: .added, title: title, value: newValue)
        }

        guard let newValue else { return nil }
        return EditedField(operation: .updated, title: title, value: newValue)
    }

}
