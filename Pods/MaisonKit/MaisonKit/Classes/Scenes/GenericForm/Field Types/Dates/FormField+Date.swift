// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import SwiftUI

public extension GenericForm.Field {

    private enum Labels {
        static var defaultDatePlaceholder: String {
            return MKLocalizedString("generic-form.date.default-placeholder",
                                     comment: "The default placeholder for the date field in generic form")
        }
        static var defaultTimePlaceholder: String {
            return MKLocalizedString("generic-form.time.default-placeholder",
                                     comment: "The default placeholder for the time field in generic form")
        }
    }

    /// Creates generic form date field.
    /// - Parameters:
    ///   - id: The stable identifier for this field
    ///   - title: The title for the field
    ///   - formatter: The formatter to use when displaying the selected date. Defaults to `DateFormatter.medium`
    ///   - isExpanded: Whether or not to show the view in expanded mode when it's first displayed.
    ///   - placeholder: The placeholder to show   
    ///   - validator: The object to use for validating the value.
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: A new `GenericForm.Field` configured for displaying a date picker.
    static func date(id: FieldID,
                     title: String?,
                     formatter: DateFormatter = .mediumUTC,
                     isExpanded: Bool = false,
                     placeholder: String? = nil,
                     validator: Validation<Date?>? = nil,
                     keyPath: WritableKeyPath<Object, DateContext?>) -> GenericForm.Field<Object> {
        let validationClosure: ((Object) -> Bool)? = {
            guard let validator else { return nil }
            return { object in
                return validator.closure(object[keyPath: keyPath]?.date)
            }
        }()
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(fieldID: id, title: title, value: subject.value[keyPath: keyPath]?.date.toString(with: formatter))
            } else {
                DateFormField(fieldID: id,
                              subject: subject,
                              title: title,
                              timeZone: TimeZone(identifier: "UTC")!,
                              dateComponents: .date,
                              isExpanded: isExpanded,
                              titleForValue: { date in
                    guard let date else {
                        return placeholder ?? Labels.defaultDatePlaceholder
                    }
                    return formatter.string(from: date)
                },
                              validator: validator,
                              isDateOnly: true,
                              keyPath: keyPath,
                              error: error)
            }
        }
    }

    /// Creates generic form date and time field.
    /// - Parameters:
    ///   - id: The stable identifier for this field
    ///   - title: The title for the field
    ///   - timeZone: A timezone to use for the date. Defaults to `autoupdatingCurrent`
    ///   - formatter: The formatter to use when displaying the selected date. Defaults to `DateFormatter.dateAndTime`
    ///   - isExpanded: Whether or not to show the view in expanded mode when it's first displayed.
    ///   - placeholder: The placeholder to show
    ///   - validator: The object to use for validating the value.
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: A new `GenericForm.Field` configured for displaying a date and time picker.
    static func dateTime(id: FieldID,
                         title: String?,
                         timeZone: TimeZone = .autoupdatingCurrent,
                         formatter: DateFormatter = .dateAndTime(dateFormatter: .medium),
                         isExpanded: Bool = false,
                         placeholder: String? = nil,
                         validator: Validation<Date?>? = nil,
                         keyPath: WritableKeyPath<Object, DateContext?>) -> GenericForm.Field<Object> {
        let validationClosure: ((Object) -> Bool)? = {
            guard let validator else { return nil }
            return { object in
                return validator.closure(object[keyPath: keyPath]?.date)
            }
        }()
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(fieldID: id, title: title, value: subject.value[keyPath: keyPath]?.date.toString(with: formatter))
            } else {
                DateFormField(fieldID: id,
                              subject: subject,
                              title: title,
                              timeZone: timeZone,
                              dateComponents: [.date, .hourAndMinute],
                              isExpanded: isExpanded,
                              titleForValue: { date in
                    guard let date else {
                        return placeholder ?? Labels.defaultDatePlaceholder
                    }
                    return formatter.string(from: date)
                },
                              validator: validator,
                              isDateOnly: false,
                              keyPath: keyPath,
                              error: error)
            }
        }
    }

    /// Creates generic form date field.
    /// - Parameters:
    ///   - id: The stable identifier for this field
    ///   - title: The title for the field
    ///   - timeZone: A timezone to use for the date. Defaults to `autoupdatingCurrent`
    ///   - formatter: The formatter to use when displaying the selected date. Defaults to `DateFormatter.timeOnlyFormatter`
    ///   - isExpanded: Whether or not to show the view in expanded mode when it's first displayed.
    ///   - placeholder: The placeholder to show
    ///   - validator: The object to use for validating the value.
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: A new `GenericForm.Field` configured for displaying a date picker.
    static func time(id: FieldID,
                     title: String?,
                     timeZone: TimeZone = .autoupdatingCurrent,
                     formatter: DateFormatter = .timeOnlyFormatter,
                     isExpanded: Bool = false,
                     placeholder: String? = nil,
                     validator: Validation<Date?>? = nil,
                     keyPath: WritableKeyPath<Object, DateContext?>) -> GenericForm.Field<Object> {
        let validationClosure: ((Object) -> Bool)? = {
            guard let validator else { return nil }
            return { object in
                return validator.closure(object[keyPath: keyPath]?.date)
            }
        }()
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(fieldID: id, title: title, value: subject.value[keyPath: keyPath]?.date.toString(with: formatter))
            } else {
                DateFormField(fieldID: id,
                              subject: subject,
                              title: title,
                              timeZone: timeZone,
                              dateComponents: .hourAndMinute,
                              isExpanded: isExpanded,
                              titleForValue: { date in
                    guard let date else {
                        return placeholder ?? Labels.defaultTimePlaceholder
                    }
                    return formatter.string(from: date)
                },
                              validator: validator,
                              keyPath: keyPath,
                              error: error)
            }
        }
    }
}
