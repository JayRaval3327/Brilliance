// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import SwiftUI
import Combine

public extension GenericForm.Field {

    /// Creates a generic form inline multiple selection field with the given items.
    /// - Parameters:
    ///   - id: the stable identifier for the field. This is used to compare it with errors retrived when validating and showing the correct state.
    ///   - title: The field title; displayed above the content.
    ///   - items: The picklist options to show when tapping on the field
    ///   - placeholder: The placeholder to show
    ///   - validator: An optional validation to know whether the field is valid
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for an inline multiple selection.
    static func inlineMultipleSelection(id: FieldID,
                                        title: String?,
                                        items: [SelectionListItem],
                                        placeholder: String? = nil,
                                        validator: Validation<[SelectionListItem]>? = nil,
                                        keyPath: WritableKeyPath<Object, [SelectionListItem]>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(fieldID: id,
                                  title: title,
                                  value: subject.value[keyPath: keyPath].map { $0.title }.joined(separator: ", "))
            } else {
                MultiPicklistFormField(fieldID: id,
                                       title: title,
                                       subject: subject,
                                       items: items,
                                       placeholder: placeholder,
                                       validator: validator,
                                       keyPath: keyPath,
                                       error: error)
            }
        }
    }

    /// Creates a generic form nested multiple selection field with the given items.
    /// - Parameters:
    ///   - id: the stable identifier for the field. This is used to compare it with errors retrived when validating and showing the correct state.
    ///   - title: The field title; displayed above the content.
    ///   - items: The picklist options to show when tapping on the field
    ///   - placeholder: The placeholder to show
    ///   - validator: An optional validation to know whether the field is valid
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for an nested multiple selection.
    static func nestedMultipleSelection(id: FieldID,
                                        title: String?,
                                        items: [SelectionListItem],
                                        placeholder: String? = nil,
                                        validator: Validation<[SelectionListItem]>? = nil,
                                        keyPath: WritableKeyPath<Object, [SelectionListItem]>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error, actionHandler in
            if isReadOnly {
                ReadTextFormField(fieldID: id,
                                  title: title,
                                  value: subject.value[keyPath: keyPath].map { $0.title }.joined(separator: ", "))
            } else {
                NestedMultiPicklistFormField(fieldID: id,
                                             title: title,
                                             subject: subject,
                                             items: items,
                                             placeholder: placeholder,
                                             validator: validator,
                                             keyPath: keyPath,
                                             actionHandler: actionHandler,
                                             error: error)
            }
        }
    }

    /// Creates generic form multiple selection field that adapts to display depending on the number of items in the list.
    /// If the number of items in the `items` array is more than the `maxNumberOfItems`, the selection is done in a different screen
    /// if it is equal or less, the selection is inline.
    /// - Parameters:
    ///   - id: the stable identifier for the field. This is used to compare it with errors retrived when validating and showing the correct state.
    ///   - maxNumberOfItems: The maximum number of items in the selection that will enable an inline pick list
    ///   - title: The field title
    ///   - items: The picklist options to show when tapping on the field
    ///   - validator: An optional validation to know whether the filed is valid
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for an multiple selection.
    static func bestFitMultipleSelection(id: FieldID,
                                         maxNumberOfItems: Int = 4,
                                         title: String?,
                                         items: [SelectionListItem],
                                         validator: Validation<[SelectionListItem]>? = nil,
                                         keyPath: WritableKeyPath<Object, [SelectionListItem]>) -> GenericForm.Field<Object> {
        if items.count > maxNumberOfItems {
            return Self.nestedMultipleSelection(id: id,
                                                title: title,
                                                items: items,
                                                validator: validator,
                                                keyPath: keyPath)
        } else {
            return Self.inlineMultipleSelection(id: id,
                                                title: title,
                                                items: items,
                                                validator: validator,
                                                keyPath: keyPath)
        }
    }
}
