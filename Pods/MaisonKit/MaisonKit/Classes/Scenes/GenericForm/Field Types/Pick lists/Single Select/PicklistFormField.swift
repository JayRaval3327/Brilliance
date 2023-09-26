// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import MaisonKitUI
import Combine

struct PicklistFormField<Object>: View {

    private let fieldID: String
    private let title: String?
    private let subject: CurrentValueSubject<Object, Never>
    private let items: [SelectionListItem]
    private let placeholder: String
    private let validator: Validation<SelectionListItem?>?
    private let keyPath: WritableKeyPath<Object, SelectionListItem?>
    private let trailingIcon: ImageSource?

    @Binding private var error: GenericForm.FieldError?
    @State private var selection: SelectionListItem?
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.isLoading) private var isLoading

    init(fieldID: FieldID,
         title: String?,
         subject: CurrentValueSubject<Object, Never>,
         items: [SelectionListItem],
         placeholder: String?,
         validator: Validation<SelectionListItem?>?,
         keyPath: WritableKeyPath<Object, SelectionListItem?>,
         error: Binding<GenericForm.FieldError?>,
         trailingIcon: ImageSource? = .styledImage(identifier: "icon-pick")) {
        self.fieldID = fieldID
        self.title = title
        self.subject = subject
        self.items = items
        self.placeholder = placeholder ?? PicklistFormFieldLabels.selectTitle
        self.validator = validator
        self.keyPath = keyPath
        self.trailingIcon = trailingIcon
        self._error = error
    }

    private var selectionFieldTitle: String? {
        return self.selection?.title
    }

    private var selectionTitle: String {
        self.selectionFieldTitle ?? self.placeholder
    }

    var body: some View {
        FormField(title: self.title,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  state: FormFieldState(error: self.error,
                                        value: self.selection?.id.isEmpty == true ? nil : self.selection,
                                        isEnabled: self.isEnabled),
                  message: self.error?.message,
                  content: {
            FormTypePicklist(selection: self.$selection,
                             options: self.items,
                             titleForOption: { $0.title },
                             titleForSelection: { _ in
                return nil
            },
                             title: self.error?.titleOverride ?? self.selectionTitle,
                             trailing: {
                if self.isLoading {
                    SpinnerView().unredacted()
                } else if let error {
                    // We can override the icon with the error if necessary
                    // Otherwise, show the trailing icon
                    if let errorIcon = error.icon {
                        MaisonKitImage(source: errorIcon)
                    } else {
                        self.trailingIcon.map { MaisonKitImage(source: $0) }
                    }
                } else {
                    self.trailingIcon.map { MaisonKitImage(source: $0) }
                }
            })
            .redacted(self.isLoading)
            .padding(.horizontal, 10)
            .overlayAction(self.error?.action)
            .accessibilityIdentifier(self.fieldID)
        }).onReceive(self.subject) { object in
            self.selection = object[keyPath: self.keyPath]
        }.onChange(of: self.selection, perform: { newValue in
            self.subject.value[keyPath: self.keyPath] = newValue
            guard let validator else { return }
            let isValid = validator.closure(newValue)
            self.error = isValid ? nil : GenericForm.FieldError(fieldID: self.fieldID,
                                                                variant: .error,
                                                                message: validator.errorMessage ?? PicklistFormFieldLabels.validationFailedErrorMessage,
                                                                blocksNextPage: true)
        })
    }
}
