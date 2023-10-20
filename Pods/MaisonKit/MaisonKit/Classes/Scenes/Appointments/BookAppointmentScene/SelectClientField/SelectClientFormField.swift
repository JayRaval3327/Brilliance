// Copyright © 2023 LVMH. All rights reserved.

import MaisonKitUI
import SwiftUI
import Combine
import StylableSwiftUI

struct SelectClientFormField<Object>: View {

    private enum Labels {
        static var validationErrorMessage: String { MKLocalizedString("generic-form.select-client.validation.error.message",
                                                                      comment: "The default error message to show on a selected client form field when validation fails") }
    }

    private let fieldID: FieldID
    private let subject: CurrentValueSubject<Object, Never>
    private let title: String
    private let placeholder: String?
    private let validator: Validation<SelectedClient?>?
    private let keyPath: WritableKeyPath<Object, SelectedClient?>
    private let onTap: (ActionType) -> Void
    @Binding private var error: GenericForm.FieldError?
    @State private var selectedClient: SelectedClient?
    @Environment(\.isEnabled) private var isEnabled

    init(fieldID: FieldID,
         subject: CurrentValueSubject<Object, Never>,
         title: String,
         placeholder: String?,
         validator: Validation<SelectedClient?>?,
         error: Binding<GenericForm.FieldError?>,
         onTap: @escaping (ActionType) -> Void,
         keyPath: WritableKeyPath<Object, SelectedClient?>) {
        self.fieldID = fieldID
        self.subject = subject
        self.title = title
        self.placeholder = placeholder
        self.validator = validator
        self._error = error
        self.keyPath = keyPath
        self.onTap = onTap
    }

    private var selectionTitle: String {
        self.selectedClient?.name ?? self.placeholder ?? ""
    }

    var body: some View {
        FormField(title: self.title,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  state: FormFieldState(error: self.error, value: self.selectedClient, isEnabled: self.isEnabled),
                  message: self.error?.message,
                  content: {
            FormTypePicklist(title: self.selectionTitle, trailingIcon: .styledImage(identifier: "icon-right"))
                .padding(.horizontal, 10)
                .onTapGesture {
                    self.onTap(self.getClientSelectionAction())
                }
                .accessibilityIdentifier(self.fieldID)
        })
        .onReceive(self.subject) { object in
            self.selectedClient = object[keyPath: self.keyPath]
        }.onChange(of: self.selectedClient, perform: { newValue in
            self.subject.value[keyPath: self.keyPath] = newValue
            guard let validator else { return }
            let isValid = validator.closure(newValue)
            self.error = isValid ? nil : GenericForm.FieldError(fieldID: self.fieldID,
                                                                variant: .error,
                                                                message: validator.errorMessage ?? Labels.validationErrorMessage,
                                                                blocksNextPage: true)
        })
    }

    private func getClientSelectionAction() -> ActionType {
        return .routeDescriptorProvider(routeDescriptorFactory: { actionTypeHandler in
            SelectClientRouteDescriptor(title: self.title) {
                actionTypeHandler.onDone?($0)
            } onDone: {  controller, selectedClient in
                self.selectedClient = selectedClient
                actionTypeHandler.onDone?(controller)
            }
        }, preferredPresentationStyle: .modal)
    }

}
