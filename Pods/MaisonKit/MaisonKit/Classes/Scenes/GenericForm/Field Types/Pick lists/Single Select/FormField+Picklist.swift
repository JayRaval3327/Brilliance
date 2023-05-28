// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import SwiftUI
import Combine

public extension GenericForm.Field {

    /// Creates a generic form inline single selection field with the given items.
    /// - Parameters:
    ///   - id: the stable identifier for the field. This is used to compare it with errors retrived when validating and showing the correct state.
    ///   - title: The field title; displayed above the content.
    ///   - items: The picklist options to show when tapping on the field
    ///   - validator: An optional validation to know whether the field is valid
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for an inline single selection.
    static func inlineSingleSelection(id: FieldID,
                                      title: String?,
                                      items: [SelectionListItem],
                                      validator: Validation<SelectionListItem?>? = nil,
                                      keyPath: WritableKeyPath<Object, SelectionListItem?>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(title: title, value: subject.value[keyPath: keyPath]?.title)
            } else {
                PicklistFormField(fieldID: id,
                                  title: title,
                                  subject: subject,
                                  items: items,
                                  validator: validator,
                                  keyPath: keyPath,
                                  error: error)
            }
        }
    }

    /// Creates a generic form tabged single selection field with the given items.
    /// - Parameters:
    ///   - id: the stable identifier for the field. This is used to compare it with errors retrived when validating and showing the correct state.
    ///   - title: The field title; displayed above the content.
    ///   - items: The picklist options to show when tapping on the field
    ///   - validator: An optional validation to know whether the field is valid
    ///   - showDivider: Whether to show a divider.
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for an inline single selection.
    static func tabbedSingleSelection(id: FieldID,
                                      title: String? = nil,
                                      items: [SelectionListItem],
                                      validator: Validation<SelectionListItem?>? = nil,
                                      showDivider: Bool = false,
                                      keyPath: WritableKeyPath<Object, SelectionListItem?>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, _, error in
            return TabSwitchPicklistFormField(fieldID: id,
                                              title: title,
                                              subject: subject,
                                              items: items,
                                              validator: validator,
                                              keyPath: keyPath,
                                              error: error,
                                              showDivider: showDivider)
        }
    }

    /// Creates a generic form nested single selection field with the given items.
    /// - Parameters:
    ///   - id: the stable identifier for the field. This is used to compare it with errors retrived when validating and showing the correct state.
    ///   - title: The field title; displayed above the content.
    ///   - items: The picklist options to show when tapping on the field
    ///   - validator: An optional validation to know whether the field is valid
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for an nested single selection.
    static func nestedSingleSelection(id: FieldID,
                                      title: String?,
                                      items: [SelectionListItem],
                                      validator: Validation<SelectionListItem?>? = nil,
                                      keyPath: WritableKeyPath<Object, SelectionListItem?>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error, actionHandler in
            if isReadOnly {
                ReadTextFormField(title: title, value: subject.value[keyPath: keyPath]?.title)
            } else {
                NestedPicklistFormField(fieldID: id,
                                        title: title,
                                        subject: subject,
                                        items: items,
                                        validator: validator,
                                        keyPath: keyPath,
                                        actionHandler: actionHandler,
                                        error: error)
            }
        }
    }

    /// Creates generic form single selection field that adapts to display depending on the number of items in the list.
    /// If the number of items in the `items` array is more than the `maxNumberOfItems`, the selection is done in a different screen
    /// if it is equal or less, the selection is inline.
    /// - Parameters:
    ///   - id: the stable identifier for the field. This is used to compare it with errors retrived when validating and showing the correct state.
    ///   - maxNumberOfItems: The maximum number of items in the selection that will enable an inline pick list
    ///   - title: The field title
    ///   - items: The picklist options to show when tapping on the field
    ///   - validator: An optional validation to know whether the filed is valid
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for an inline single selection.
    static func bestFitSingleSelection(id: FieldID,
                                       maxNumberOfItems: Int = 4,
                                       title: String?,
                                       items: [SelectionListItem],
                                       validator: Validation<SelectionListItem?>? = nil,
                                       keyPath: WritableKeyPath<Object, SelectionListItem?>) -> GenericForm.Field<Object> {
        if items.count > maxNumberOfItems {
            return Self.nestedSingleSelection(id: id,
                                              title: title,
                                              items: items,
                                              validator: validator,
                                              keyPath: keyPath)
        } else {
            return Self.inlineSingleSelection(id: id,
                                              title: title,
                                              items: items,
                                              validator: validator,
                                              keyPath: keyPath)
        }
    }
}
