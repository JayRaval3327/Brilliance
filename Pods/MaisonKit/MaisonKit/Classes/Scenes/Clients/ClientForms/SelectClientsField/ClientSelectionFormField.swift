// Copyright © 2023 LVMH. All rights reserved.

import MaisonKitUI
import SwiftUI
import Combine
import StylableSwiftUI

struct ClientSelectionFormField<Object>: View {

    private enum Labels {
        static var validationErrorMessage: String { MKLocalizedString("generic-form.select-clients.validation.error.message",
                                                                      comment: "The default error message to show on a selected clients form field when validation fails") }
        static var emptyClientsValue: String { MKLocalizedString("generic-form.select-clients.no-clients-selected",
                                                                 comment: "The placeholder to show in select clients field when there are no clients selected") }
    }

    private let fieldID: FieldID
    private let subject: CurrentValueSubject<Object, Never>
    private let title: String
    private let placeholder: String
    private let validator: Validation<[String]>?
    private let keyPath: WritableKeyPath<Object, [String]>
    private let onTap: (ActionType) -> Void
    @Binding private var error: GenericForm.FieldError?
    @State private var selectedClientIDs: Set<String> = []
    @Environment(\.isEnabled) private var isEnabled

    init(fieldID: FieldID,
         subject: CurrentValueSubject<Object, Never>,
         title: String,
         placeholder: String?,
         validator: Validation<[String]>?,
         error: Binding<GenericForm.FieldError?>,
         onTap: @escaping (ActionType) -> Void,
         keyPath: WritableKeyPath<Object, [String]>) {
        self.fieldID = fieldID
        self.subject = subject
        self.title = title
        self.placeholder = placeholder ?? Labels.emptyClientsValue
        self.validator = validator
        self._error = error
        self.keyPath = keyPath
        self.onTap = onTap
    }

    private var selectionTitle: String {
        if self.selectedClientIDs.isEmpty {
            return self.placeholder
        }
        return String(format: ClientSelectionFormFieldLabels.selectedClients, self.selectedClientIDs.count)
    }

    var body: some View {
        FormField(title: self.title,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  state: FormFieldState(error: self.error, value: self.selectedClientIDs, isEnabled: self.isEnabled),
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
            self.selectedClientIDs = Set(object[keyPath: self.keyPath])
        }.onChange(of: self.selectedClientIDs, perform: { newValue in
            self.subject.value[keyPath: self.keyPath] = Array(newValue)
            guard let validator else { return }
            let isValid = validator.closure(Array(newValue))
            self.error = isValid ? nil : GenericForm.FieldError(fieldID: self.fieldID,
                                                                variant: .error,
                                                                message: validator.errorMessage ?? Labels.validationErrorMessage,
                                                                blocksNextPage: true)
        })
    }

    private func getClientSelectionAction() -> ActionType {
        return .routeDescriptorProvider(routeDescriptorFactory: { actionTypeHandler in
            SearchEditableClientListRouteDescriptor(initialSelectedClientIds: self.selectedClientIDs, title: self.title) {
                actionTypeHandler.onDone?($0)
            } onDone: { controller, selectedClientIDs in
                if self.selectedClientIDs != selectedClientIDs {
                    self.selectedClientIDs = selectedClientIDs
                }
                actionTypeHandler.onDone?(controller)
            }
        }, preferredPresentationStyle: .modal)
    }

}
