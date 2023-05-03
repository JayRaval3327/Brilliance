// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import StylableSwiftUI
import SwiftUI
import Combine

struct BirthdayFormField<Object>: View {

    private enum Labels {
        static var defaultBirthdayPlaceholder: String {
            return MKLocalizedString("generic-form.birthday.default-placeholder",
                                     comment: "The default placeholder for the birthday field in generic form")
        }
        static var validationFailedErrorMessage: String {
            return MKLocalizedString("generic-form.birthday.validation.error.message",
                                     comment: "The default error message to show if the birthday field failed local validation")
        }
    }

    private let fieldID: FieldID
    private let subject: CurrentValueSubject<Object, Never>
    private let title: String?
    private let validator: Validation<Birthday?>?
    private let keyPath: WritableKeyPath<Object, Birthday?>

    @Binding private var error: GenericForm.FieldError?
    @State private var birthday: Birthday?
    @Environment(\.isEnabled) private var isEnabled

    init(fieldID: FieldID,
         subject: CurrentValueSubject<Object, Never>,
         title: String?,
         validator: Validation<Birthday?>?,
         keyPath: WritableKeyPath<Object, Birthday?>,
         error: Binding<GenericForm.FieldError?>) {
        self.fieldID = fieldID
        self.subject = subject
        self.title = title
        self.validator = validator
        self.keyPath = keyPath
        self._error = error
    }

    var body: some View {
        FormField(title: self.title,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  state: FormFieldState(error: self.error, value: self.birthday, isEnabled: self.isEnabled),
                  message: self.error?.message,
                  content: {
            FormTypeBirthdayPicker(birthday: self.$birthday, titleForValue: { birthday in
                return birthday?.toString() ?? Labels.defaultBirthdayPlaceholder
            }).padding(.horizontal, 8)
        })
        .onReceive(self.subject) { object in
            self.birthday = object[keyPath: self.keyPath]
            self.error = nil
        }.onChange(of: self.birthday, perform: { [birthday] newValue in
            if let validator {
                let isValid = validator.closure(newValue)
                if isValid {
                    self.subject.value[keyPath: self.keyPath] = newValue
                } else {
                    self.birthday = birthday
                    self.error = GenericForm.FieldError(fieldID: self.fieldID,
                                                        variant: .error,
                                                        message: Labels.validationFailedErrorMessage,
                                                        blocksNextPage: true)
                }
            } else {
                self.subject.value[keyPath: self.keyPath] = newValue
            }
        })
    }
}
