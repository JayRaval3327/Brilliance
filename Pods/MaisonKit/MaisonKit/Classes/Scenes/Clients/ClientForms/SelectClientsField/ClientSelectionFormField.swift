// Copyright © 2023 LVMH. All rights reserved.

import MaisonKitUI
import SwiftUI
import Combine
import StylableSwiftUI

struct ClientSelectionFormField<Object>: View {

    private enum Labels {
        static var validationErrorMessage: String { MKLocalizedString("generic-form.select-clients.validation.error.message",
                                                                      comment: "The default error message to show on a selectedClients form field when validation fails") }
        static var selectedClientsFieldTitle: String { MKLocalizedString("list.form-field.selected-clients.title", comment: "Title for the selected clients field in the form") }
        static var selectedClientsValue: String { MKLocalizedString("list.form-field.selected-clients.number-of-clients",
                                                            comment: "Text to show the number of selected clients in singular") }
        static var emptyClientsValue: String { MKLocalizedString("list.form-field.selected-clients.no-clients-selected",
                                                                 comment: "Text to show when there are no clients selected") }
    }

    private let fieldID: FieldID
    private let subject: CurrentValueSubject<Object, Never>
    private let title: String
    private let validator: Validation<[String]>?
    private let keyPath: WritableKeyPath<Object, [String]>
    private let onTap: (ActionType) -> Void
    @Binding private var error: GenericForm.FieldError?
    @State private var value: Set<String> = []
    @Environment(\.isEnabled) private var isEnabled

    init(fieldID: FieldID,
         subject: CurrentValueSubject<Object, Never>,
         title: String,
         validator: Validation<[String]>?,
         error: Binding<GenericForm.FieldError?>,
         onTap: @escaping (ActionType) -> Void,
         keyPath: WritableKeyPath<Object, [String]>) {
        self.fieldID = fieldID
        self.subject = subject
        self.title = title
        self.validator = validator
        self._error = error
        self.keyPath = keyPath
        self.onTap = onTap
    }

    var body: some View {
        FormField(title: self.title,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  state: FormFieldState(error: self.error, value: self.value, isEnabled: self.isEnabled),
                  message: self.error?.message,
                  content: {
            Button {
                self.onTap(self.openClientSelection())
            } label: {
                MaisonKitUI.FormTypeText(value: .constant(self.selectedClientsText))
                    .padding(.horizontal, 8)
            }
            .buttonStyle(.plain)
        })
        .onReceive(self.subject) { object in
            self.value = Set(object[keyPath: self.keyPath])
            self.error = nil
        }.onChange(of: self.value, perform: { newValue in
            if let validator {
                let isValid = validator.closure(Array(newValue))
                if isValid {
                    self.subject.value[keyPath: self.keyPath] = Array(newValue)
                } else {
                    self.value = newValue
                    self.error = GenericForm.FieldError(fieldID: self.fieldID,
                                                        variant: .error,
                                                        message: Labels.validationErrorMessage,
                                                        blocksNextPage: true)
                }
            } else {
                self.subject.value[keyPath: self.keyPath] = Array(newValue)
            }
        })
    }

    private func openClientSelection() -> ActionType {
        return .routeDescriptorProvider(routeDescriptorFactory: { onDone in
            SearchEditableClientListRouteDescriptor(initialSelectedClientIds: value, title: self.title) {
                $0.dismiss(animated: true)
            } onDone: { controller, selectedClients in
                self.value = selectedClients
                onDone?(controller)
            }
        }, preferredPresentationStyle: .modal)
    }

    private var selectedClientsText: String {
        if self.value.isEmpty {
            return Labels.emptyClientsValue
        }
        return String(format: Labels.selectedClientsValue, self.value.count)
    }
}
