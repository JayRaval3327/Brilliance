// Copyright © 2023 LVMH. All rights reserved.

import MaisonKitUI
import SwiftUI
import Combine
import StylableSwiftUI

struct ClientSelectionFormField<Object>: View {

    private enum Labels {
        static var validationErrorMessage: String { MKLocalizedString("generic-form.select-clients.validation.error.message",
                                                                      comment: "The default error message to show on a selectedClients form field when validation fails") }
    }

    private let fieldID: FieldID
    private let subject: CurrentValueSubject<Object, Never>
    private let title: String
    private let validator: Validation<[String]>?
    private let keyPath: WritableKeyPath<Object, [String]>
    private let onTap: (ActionType) -> Void
    @Binding private var error: GenericForm.FieldError?
    @State private var selectedClientIDs: Set<String> = []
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
                  state: FormFieldState(error: self.error, value: self.selectedClientIDs, isEnabled: self.isEnabled),
                  message: self.error?.message,
                  content: {
            FormTypeValue(title: self.selectedClientsText, icon: .styledImage(identifier: "icon-right"))
                .padding(.horizontal, 10)
                .contentShape(Rectangle())
                .onTapGesture {
                    self.onTap(self.getClientSelectionAction())
                }
        })
        .onReceive(self.subject) { object in
            self.selectedClientIDs = Set(object[keyPath: self.keyPath])
            self.error = nil
        }.onChange(of: self.selectedClientIDs, perform: { newValue in
            if let validator {
                let isValid = validator.closure(Array(newValue))
                if isValid {
                    self.subject.value[keyPath: self.keyPath] = Array(newValue)
                } else {
                    self.selectedClientIDs = newValue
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

    private func getClientSelectionAction() -> ActionType {
        return .routeDescriptorProvider(routeDescriptorFactory: { onDone in
            SearchEditableClientListRouteDescriptor(initialSelectedClientIds: self.selectedClientIDs, title: self.title) {
                onDone?($0)
            } onDone: { controller, selectedClientIDs in
                self.selectedClientIDs = selectedClientIDs
                onDone?(controller)
            }
        }, preferredPresentationStyle: .modal)
    }

    private var selectedClientsText: String {
        String(format: ClientSelectionFormFieldLabels.selectedClients, self.selectedClientIDs.count)
    }
}
