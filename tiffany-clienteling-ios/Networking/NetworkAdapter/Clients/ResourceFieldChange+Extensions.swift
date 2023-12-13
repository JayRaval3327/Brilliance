//
//  ResourceFieldChange+Extensions.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 20/06/2023.
//

import Foundation
import MaisonKit
import MaisonKitUI

extension Array where Element == ResourceFieldChange {
    static func createChanges(from data: [String: Any?], removeIfEmpty: Bool = false) -> [ResourceFieldChange] {
        return ResourceFieldChange.createChanges(from: data, removeIfEmpty: removeIfEmpty)
    }
    
    func asDictionary() -> [String: Any] {
        let dictionary = self.reduce(into: [String: Any]()) { dict, fieldChange in
            guard let fieldValue = fieldChange.value else { return }
            switch fieldValue {
            case .bool(let wrapped):
                dict[fieldChange.fieldId] = wrapped
            case .double(let wrapped):
                dict[fieldChange.fieldId] = wrapped
            case .string(let wrapped):
                dict[fieldChange.fieldId] = wrapped
            case .stringArray(let wrapped):
                dict[fieldChange.fieldId] = wrapped.joined(separator: ",")
            }
        }
        return dictionary
    }
}

extension ResourceFieldChange {

    static let defaultBirthdayYear = 1901

    static func createChanges(from data: [String: Any?], removeIfEmpty: Bool = false) -> [ResourceFieldChange] {
        data.compactMap { key, value in
            Self.createChange(key: key, value: value, removeIfEmpty: removeIfEmpty)
        }
    }
    // swiftlint:disable:next cyclomatic_complexity
    private static func createChange(key: String, value: Any?, removeIfEmpty: Bool = false) -> ResourceFieldChange? {
        if let value = value as? EmptyStateRepresentable, value.isEmpty, removeIfEmpty { return nil }
        switch value {
        case .none:
            // If the value is nil, it's a deletion
            return removeIfEmpty ? nil : ResourceFieldChange(fieldId: key)

        case let bool as Bool:
            return ResourceFieldChange(fieldId: key, value: .bool(bool))

        case let date as DateContext:
            let formatter = date.isDateOnly ? DateFormatter.utcDateOnly : DateFormatter.iso8601Full
            return ResourceFieldChange(fieldId: key, value: .string(formatter.string(from: date.date)))

        case let birthday as Birthday:
            let dateComponents = DateComponents(calendar: .gregorian,
                                                timeZone: TimeZone(secondsFromGMT: 0),
                                                year: birthday.year ?? Self.defaultBirthdayYear,
                                                month: birthday.month,
                                                day: birthday.day)
            guard let date = dateComponents.date else { return nil }
            return ResourceFieldChange(fieldId: key, value: .string(DateFormatter.utcDateOnly.string(from: date)))

        case let carousel as [ImageCarouselData]:
            if carousel.isEmpty, removeIfEmpty {
                return nil
            }
            return ResourceFieldChange(fieldId: key, value: .stringArray(carousel.map { $0.id }))

        case let singleCarousel as ImageCarouselData:
            return ResourceFieldChange(fieldId: key, value: .string(singleCarousel.id))

        case let multiPicklist as [SelectionListItem]:
            if multiPicklist.isEmpty, removeIfEmpty {
                return nil
            }
            return ResourceFieldChange(fieldId: key, value: .stringArray(multiPicklist.map { $0.id }))

        case let singlePicklist as SelectionListItem:
            if singlePicklist.id.isEmpty, removeIfEmpty { return nil }
            return ResourceFieldChange(fieldId: key, value: .string(singlePicklist.id))

        case let text as String:
            if text.isEmpty, removeIfEmpty {
                return nil
            }
            return ResourceFieldChange(fieldId: key, value: .string(text))

        case let number as Double:
            return ResourceFieldChange(fieldId: key, value: .double(number))

        case let data as Data:
            return ResourceFieldChange(fieldId: key, value: .string(data.base64EncodedString()))

        default:
            return nil
        }
    }
}
