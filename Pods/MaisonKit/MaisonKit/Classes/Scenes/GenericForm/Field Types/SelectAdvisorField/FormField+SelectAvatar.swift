// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import SwiftUI
import Combine
import StylableSwiftUI

public extension GenericForm.Field {

    // swiftlint:disable function_parameter_count
    /// Creates a generic form field that opens a advisor search controller and is being used to select a advisor that retrieves `SelectedAvatar` object.
    /// - Parameters:
    ///   - id: the stable identifier for the field. This is used to compare it with errors retrived when validating and showing the correct state.
    ///   - title: The field title
    ///   - placeholder: The placeholder to show
    ///   - pickerNoteTitle: The title of the `Note` shown in `AvatarPicker`
    ///   - pickerNoteSubtitle: The subtitle of the `Note` shown in `AvatarPicker`
    ///   - stylistSection: The stylist section the opened `ViewController` will conform to.
    ///   - options: the array of available options to select from
    ///   - selectFirstAvatar: A boolean that indicates whether or not to make the first advisor selected. `false` by defualt.
    ///   - validator: An optional validation to know whether the field is valid
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for a advisor selection field
    static func selectAvatar(id: FieldID,
                             title: String,
                             placeholder: String? = nil,
                             pickerNoteTitle: String,
                             pickerNoteSubtitle: String,
                             stylistSection: StylistIdentifier?,
                             options: [SelectedAvatar],
                             selectFirstAvatar: Bool = false,
                             validator: Validation<SelectedAvatar?>? = nil,
                             keyPath: WritableKeyPath<Object, SelectedAvatar?>) -> GenericForm.Field<Object> {
        // swiftlint:enable function_parameter_count
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error, onTap in
            if isReadOnly {
                ReadTextFormField(fieldID: id, title: title, value: subject.value[keyPath: keyPath]?.name ?? placeholder)
            } else {
                SelectAvatarFormField(fieldID: id,
                                      subject: subject,
                                      title: title,
                                      placeholder: placeholder,
                                      pickerNoteTitle: pickerNoteTitle,
                                      pickerNoteSubtitle: pickerNoteSubtitle,
                                      stylistSection: stylistSection,
                                      options: options,
                                      selectFirstAvatar: selectFirstAvatar,
                                      validator: validator,
                                      error: error,
                                      onTap: onTap,
                                      keyPath: keyPath)
            }
        }
    }
}

public extension Validation where T == SelectedAvatar? {
    /// SelectedAvatar field required validation
    static let required = Validation(closure: { $0 != nil }, showIndicator: true)
}

public extension AnyFormData {
    subscript(dynamicMember member: String) -> SelectedAvatar? {
        get { self.data[member] as? SelectedAvatar }
        set { self.updateValue(newValue, forKey: member) }
    }
}
