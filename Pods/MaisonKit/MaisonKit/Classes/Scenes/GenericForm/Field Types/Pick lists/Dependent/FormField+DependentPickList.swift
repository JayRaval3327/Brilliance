// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import SwiftUI
import Combine

public extension GenericForm.Field {

    // swiftlint:disable function_parameter_count
    /// Creates a picklist with a dictionary of options that depend on the value of another property in the object
    /// When the observed key path changes value, we reset the key path that this field is bound to.
    /// - Parameters:
    ///   - id: A stable identifier for this field
    ///   - title: The title to display above the field in the form
    ///   - itemDictionary: A dictionary of `Key` to `[SelectionListItem]`. `Key` can be any `Hashable` value.
    ///   You use the `valueMap` parameter to map an observed value to a new `Key`.
    ///   - placeholder: The placeholder to show
    ///   - validator: A validation object to locally validate this field before sending to the adapter.
    ///   - observedKeyPath: The key path to observe for changes. Changes to this keypath will modify the data source for the picklist this component creates.
    ///   - valueMap: A closure to transform the value that is observed to a key in the `itemDictionary`.
    ///   - keyPath: The keypath where we store the selected `SelectionListItem`
    /// - Returns: A new `GenericForm.Field` whose data will change depending on the observed field.
    static func dependentSingleSelection<Value: Equatable, Key: Hashable>(id: FieldID,
                                                                          title: String?,
                                                                          itemDictionary: [Key: [SelectionListItem]],
                                                                          placeholder: String? = nil,
                                                                          validator: Validation<SelectionListItem?>? = nil,
                                                                          observedKeyPath: KeyPath<Object, Value?>,
                                                                          valueMap: @escaping ((Value) -> Key),
                                                                          keyPath: WritableKeyPath<Object, SelectionListItem?>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosureForDependentList(validator: validator,
                                                                            observedKeyPath: observedKeyPath,
                                                                            valueMap: valueMap,
                                                                            itemDictionary: itemDictionary,
                                                                            keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error, actionHandler in
            let items = subject.value[keyPath: observedKeyPath].map {
                return itemDictionary[valueMap($0)] ?? []
            } ?? []
            if isReadOnly {
                let selectedItem = subject.value[keyPath: keyPath]
                ReadTextFormField(fieldID: id, title: title, value: selectedItem?.id.isEmpty == true ? nil : selectedItem?.title)
                    .frame(height: items.isEmpty ? 0 : nil)
                    .clipped()
            } else {
                NestedPicklistFormField(fieldID: id,
                                        title: title,
                                        subject: subject,
                                        items: items,
                                        placeholder: placeholder,
                                        validator: validator,
                                        keyPath: keyPath,
                                        actionHandler: actionHandler,
                                        error: error)
                .onChange(of: subject.value[keyPath: observedKeyPath], perform: { _ in
                    // When the observed value changes we clear the current selected item
                    subject.value[keyPath: keyPath] = SelectionListItem.dependentListNoItemSelected
                })
                .onChange(of: subject.value[keyPath: keyPath], perform: { value in
                    if value == nil {
                        subject.value[keyPath: keyPath] = SelectionListItem.dependentListNoItemSelected
                    }
                })
                .onAppear {
                    // When this control is created, if there is no value for the keypath we set to the default
                    if subject.value[keyPath: keyPath] == nil {
                        subject.value[keyPath: keyPath] = SelectionListItem.dependentListNoItemSelected
                    }
                }
                .disabled(items.isEmpty)
                .frame(height: items.isEmpty ? 0 : nil)
                .clipped()
            }
        }
    }

    /// Creates a multi-select picklist with a dictionary of options that depend on the value of another property in the object
    /// When the observed key path changes value, we reset the key path that this field is bound to.
    /// - Parameters:
    ///   - id: A stable identifier for this field
    ///   - title: The title to display above the field in the form
    ///   - itemDictionary: A dictionary of `Key` to `[SelectionListItem]`. `Key` can be any `Hashable` value.
    ///   You use the `valueMap` parameter to map an observed value to a new `Key`.
    ///   - placeholder: The placeholder to show
    ///   - validator: A validation object to locally validate this field before sending to the adapter.
    ///   - observedKeyPath: The key path to observe for changes. Changes to this keypath will modify the data source for the picklist this component creates.
    ///   - valueMap: A closure to transform the value that is observed to a key in the `itemDictionary`.
    ///   - keyPath: The keypath where we store the selected `[SelectionListItem]`
    /// - Returns: A new `GenericForm.Field` configured for a multi-picklist whose data will change depending on the observed field.
    static func dependentMultiSelection<Value: Equatable, Key: Hashable>(id: FieldID,
                                                                         title: String?,
                                                                         itemDictionary: [Key: [SelectionListItem]],
                                                                         placeholder: String? = nil,
                                                                         validator: Validation<[SelectionListItem]>? = nil,
                                                                         observedKeyPath: KeyPath<Object, Value?>,
                                                                         valueMap: @escaping ((Value) -> Key),
                                                                         keyPath: WritableKeyPath<Object, [SelectionListItem]>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosureForDependentList(validator: validator,
                                                                            observedKeyPath: observedKeyPath,
                                                                            valueMap: valueMap,
                                                                            itemDictionary: itemDictionary,
                                                                            keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error, actionHandler in
            let items = subject.value[keyPath: observedKeyPath].map {
                return itemDictionary[valueMap($0)] ?? []
            } ?? []
            if isReadOnly {
                ReadTextFormField(fieldID: id,
                                  title: title,
                                  value: subject.value[keyPath: keyPath].map { $0.title }.joined(separator: ", "))
                .frame(height: items.isEmpty ? 0 : nil)
                .clipped()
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
                .onChange(of: subject.value[keyPath: observedKeyPath], perform: { _ in
                    // When the observed value changes we clear the current selected item
                    subject.value[keyPath: keyPath] = []
                })
                .disabled(items.isEmpty)
                .frame(height: items.isEmpty ? 0 : nil)
                .clipped()
            }
        }
    }
    // swiftlint:enable function_parameter_count
}

public extension GenericForm.Field {

    /// A convenience initializer for the single selection dependent field where the value we are observing is
    /// an optional `SelectionListItem`.
    /// - Parameters:
    ///   - id: A stable identifier for this field
    ///   - title: The title to display above the field in the form
    ///   - itemDictionary: A dictionary of `Key` to `[SelectionListItem]`. `Key` can be any `Hashable` value.
    ///   You use the `valueMap` parameter to map an observed value to a new `Key`.
    ///   - placeholder: The placeholder to show
    ///   - validator: A validation object to locally validate this field before sending to the adapter.
    ///   - observedKeyPath: The key path to observe for changes. Changes to this keypath will modify the data source for the picklist this component creates.
    ///   - keyPath: The keypath where we store the selected `[SelectionListItem]`
    /// - Returns: A new `GenericForm.Field` configured for a multi-picklist whose data will change depending on the observed field.
    static func dependentSingleSelection(id: FieldID,
                                         title: String?,
                                         itemDictionary: [String: [SelectionListItem]],
                                         placeholder: String? = nil,
                                         validator: Validation<SelectionListItem?>? = nil,
                                         observedKeyPath: KeyPath<Object, SelectionListItem?>,
                                         keyPath: WritableKeyPath<Object, SelectionListItem?>) -> GenericForm.Field<Object> {
        return self.dependentSingleSelection(id: id,
                                             title: title,
                                             itemDictionary: itemDictionary,
                                             placeholder: placeholder,
                                             validator: validator,
                                             observedKeyPath: observedKeyPath,
                                             valueMap: { $0.id },
                                             keyPath: keyPath)
    }

    /// A convenience initializer for the multi selection dependent field where the value we are observing is
    /// an array of `SelectionListItem`.
    /// - Parameters:
    ///   - id: A stable identifier for this field
    ///   - title: The title to display above the field in the form
    ///   - itemDictionary: A dictionary of `String` to `[SelectionListItem]`.
    ///   - placeholder: The placeholder to show
    ///   - validator: A validation object to locally validate this field before sending to the adapter.
    ///   - observedKeyPath: The key path to observe for changes. Changes to this keypath will modify the data source for the picklist this component creates.
    ///   - keyPath: The keypath where we store the selected `[SelectionListItem]`
    /// - Returns: A new `GenericForm.Field` configured for a multi-picklist whose data will change depending on the observed field.
    static func dependentMultiSelection(id: FieldID,
                                        title: String?,
                                        itemDictionary: [String: [SelectionListItem]],
                                        placeholder: String? = nil,
                                        validator: Validation<[SelectionListItem]>? = nil,
                                        observedKeyPath: KeyPath<Object, SelectionListItem?>,
                                        keyPath: WritableKeyPath<Object, [SelectionListItem]>) -> GenericForm.Field<Object> {
        return self.dependentMultiSelection(id: id,
                                            title: title,
                                            itemDictionary: itemDictionary,
                                            placeholder: placeholder,
                                            validator: validator,
                                            observedKeyPath: observedKeyPath,
                                            valueMap: { $0.id },
                                            keyPath: keyPath)
    }
}

private extension SelectionListItem {
    // This is a special value because dependent lists have a condition where they are required always, but
    // not all selections in a dependent list have values. Therefore, we have agreed with the backend team
    // to temporarily pass in an empty ID as the selected value for a "no-value" available check.
    // Ideally, the solution to this will be that the backend make the changes required to validate that a
    // dependent picklist with no possible values should not be required.
    static let dependentListNoItemSelected = SelectionListItem(id: "", title: PicklistFormFieldLabels.selectTitle)
}

private extension GenericForm.Field {
    static func buildValidationClosureForDependentList<Value: Equatable, Key: Hashable>(validator: Validation<SelectionListItem?>?,
                                                                                        observedKeyPath: KeyPath<Object, Value?>,
                                                                                        valueMap: @escaping ((Value) -> Key),
                                                                                        itemDictionary: [Key: [SelectionListItem]],
                                                                                        keyPath: KeyPath<Object, SelectionListItem?>) -> ((Object) -> Bool)? {
        guard let validator else { return nil }
        return { object in
            guard let value = object[keyPath: observedKeyPath] else { return true }
            let key = valueMap(value)
            guard let available = itemDictionary[key], !available.isEmpty else { return true }
            let selectedValue = object[keyPath: keyPath]
            if selectedValue == .dependentListNoItemSelected {
                return validator.closure(nil)
            } else {
                return validator.closure(selectedValue)
            }
        }
    }

    static func buildValidationClosureForDependentList<Value: Equatable, Key: Hashable>(validator: Validation<[SelectionListItem]>?,
                                                                                        observedKeyPath: KeyPath<Object, Value?>,
                                                                                        valueMap: @escaping ((Value) -> Key),
                                                                                        itemDictionary: [Key: [SelectionListItem]],
                                                                                        keyPath: KeyPath<Object, [SelectionListItem]>) -> ((Object) -> Bool)? {
        guard let validator else { return nil }
        return { object in
            guard let value = object[keyPath: observedKeyPath] else { return true }
            let key = valueMap(value)
            guard let available = itemDictionary[key], !available.isEmpty else { return true }
            let selectedValue = object[keyPath: keyPath]
            return validator.closure(selectedValue)
        }
    }
}
