// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import Combine
import MaisonKitUI

struct TextFormField<Object>: View {

    private enum Labels {
        static var validationErrorMessage: String { MKLocalizedString("generic-form.text.validation.error.message",
                                                                      comment: "The default error message to show on a toggle form field when validation fails") }
    }

    private let fieldID: FieldID
    private let subject: CurrentValueSubject<Object, Never>
    private let title: String?
    private let validator: Validation<String>?
    private let placeholder: String?
    private let keyboardType: UIKeyboardType
    private let keyPath: WritableKeyPath<Object, String>
    private let isMultiline: Bool
    private let textInputAutocapitalization: TextInputAutocapitalization?

    @Binding private var error: GenericForm.FieldError?
    @State private var value: String = ""
    @Environment(\.isEnabled) private var isEnabled

    init(fieldID: FieldID,
         subject: CurrentValueSubject<Object, Never>,
         title: String?,
         validator: Validation<String>?,
         placeholder: String?,
         keyboardType: UIKeyboardType,
         textInputAutocapitalization: TextInputAutocapitalization?,
         keyPath: WritableKeyPath<Object, String>,
         isMultiline: Bool,
         error: Binding<GenericForm.FieldError?>) {
        self.fieldID = fieldID
        self.subject = subject
        self.title = title
        self.validator = validator
        self.placeholder = placeholder
        self.keyboardType = keyboardType
        self.textInputAutocapitalization = textInputAutocapitalization
        self.keyPath = keyPath
        self.isMultiline = isMultiline
        self._error = error
    }

    var body: some View {
        FormField(title: self.title,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  state: FormFieldState(error: self.error, value: self.value, isEnabled: self.isEnabled),
                  message: self.error?.message,
                  content: {
            FormTypeText(value: self.$value,
                         multiline: self.isMultiline,
                         placeholder: self.placeholder,
                         subtitle: nil,
                         icon: nil)
            .padding(.horizontal, 8)
            .keyboardType(self.keyboardType)
            .textInputAutocapitalization(self.textInputAutocapitalization)
        }).onReceive(self.subject) { object in
            self.value = object[keyPath: self.keyPath]
            self.error = nil
        }.onChange(of: self.value, perform: { newValue in
            if let validator {
                let isValid = validator.closure(newValue)
                if isValid {
                    self.subject.value[keyPath: self.keyPath] = newValue
                } else {
                    self.value = newValue
                    self.error = GenericForm.FieldError(fieldID: self.fieldID,
                                                        variant: .error,
                                                        message: Labels.validationErrorMessage,
                                                        blocksNextPage: true)
                }
            } else {
                self.subject.value[keyPath: self.keyPath] = newValue
            }
        })
    }
}
