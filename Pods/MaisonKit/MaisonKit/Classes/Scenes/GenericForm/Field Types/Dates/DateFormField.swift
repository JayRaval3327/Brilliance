// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import StylableSwiftUI
import SwiftUI
import Combine

struct DateFormField<Object>: View {

    private enum Labels {
        static var validationFailedErrorMessage: String {
            return MKLocalizedString("generic-form.date.validation.error.message",
                                     comment: "The default error message to show if the date field failed local validation")
        }
    }

    private let fieldID: FieldID
    private let subject: CurrentValueSubject<Object, Never>
    private let title: String?
    private let timeZone: TimeZone
    private let dateComponents: DatePickerComponents
    private let isExpanded: Bool
    private let titleForValue: (Date?) -> String
    private let validator: Validation<Date?>?
    private let isDateOnly: Bool
    private let keyPath: WritableKeyPath<Object, DateContext?>

    @Binding private var error: GenericForm.FieldError?
    @State private var date: Date?
    @Environment(\.isEnabled) private var isEnabled

    init(fieldID: FieldID,
         subject: CurrentValueSubject<Object, Never>,
         title: String?,
         timeZone: TimeZone,
         dateComponents: DatePickerComponents,
         isExpanded: Bool = false,
         titleForValue: @escaping (Date?) -> String,
         validator: Validation<Date?>?,
         isDateOnly: Bool = false,
         keyPath: WritableKeyPath<Object, DateContext?>,
         error: Binding<GenericForm.FieldError?>) {
        self.fieldID = fieldID
        self.subject = subject
        self.title = title
        self.timeZone = timeZone
        self.dateComponents = dateComponents
        self.isExpanded = isExpanded
        self.titleForValue = titleForValue
        self.validator = validator
        self.keyPath = keyPath
        self.isDateOnly = isDateOnly
        self._error = error
    }

    var body: some View {
        FormField(title: self.title,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  state: FormFieldState(error: self.error, value: self.date, isEnabled: self.isEnabled),
                  message: self.error?.message,
                  content: {
            FormTypeDatePicker(date: self.$date,
                               timeZone: self.timeZone,
                               pickerComponents: self.dateComponents,
                               isExpanded: self.isExpanded,
                               titleForValue: self.titleForValue)
            .padding(.horizontal, 8)
        })
        .onReceive(self.subject) { object in
            self.date = object[keyPath: self.keyPath]?.date
            self.error = nil
        }.onChange(of: self.date, perform: { [date] newValue in
            let newDateTime = newValue.map { DateContext(date: $0, isDateOnly: self.isDateOnly) }
            if let validator {
                let isValid = validator.closure(newValue)
                if isValid {
                    self.subject.value[keyPath: self.keyPath] = newDateTime
                } else {
                    self.date = date
                    self.error = GenericForm.FieldError(fieldID: self.fieldID,
                                                        variant: .error,
                                                        message: Labels.validationFailedErrorMessage,
                                                        blocksNextPage: true)
                }
            } else {
                self.subject.value[keyPath: self.keyPath] = newDateTime
            }
        })
    }
}
