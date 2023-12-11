// Copyright © 2023 LVMH. All rights reserved.

import MaisonKitUI
import SwiftUI
import Combine
import StylableSwiftUI

struct SelectAvatarFormField<Object>: View {

    private let fieldID: FieldID
    private let subject: CurrentValueSubject<Object, Never>
    private let title: String
    private let placeholder: String?
    private let pickerNoteTitle: String
    private let pickerNoteSubtitle: String
    private let stylistSection: StylistIdentifier?
    private let options: [SelectedAvatar]
    private let selectFirstAvatar: Bool
    private let validator: Validation<SelectedAvatar?>?
    private let keyPath: WritableKeyPath<Object, SelectedAvatar?>
    private let onTap: (ActionType) -> Void
    @Binding private var error: GenericForm.FieldError?
    @State private var selectedAvatar: SelectedAvatar?
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.isLoading) private var isLoading

    init(fieldID: FieldID,
         subject: CurrentValueSubject<Object, Never>,
         title: String,
         placeholder: String?,
         pickerNoteTitle: String,
         pickerNoteSubtitle: String,
         stylistSection: StylistIdentifier?,
         options: [SelectedAvatar],
         selectFirstAvatar: Bool,
         validator: Validation<SelectedAvatar?>?,
         error: Binding<GenericForm.FieldError?>,
         onTap: @escaping (ActionType) -> Void,
         keyPath: WritableKeyPath<Object, SelectedAvatar?>) {
        self.fieldID = fieldID
        self.subject = subject
        self.title = title
        self.placeholder = placeholder
        self.pickerNoteTitle = pickerNoteTitle
        self.pickerNoteSubtitle = pickerNoteSubtitle
        self.stylistSection = stylistSection
        self.options = options
        self.selectFirstAvatar = selectFirstAvatar
        self.validator = validator
        self._error = error
        self.onTap = onTap
        self.keyPath = keyPath
    }

    private var selectionTitle: String {
        self.selectedAvatar?.name ?? self.placeholder ?? ""
    }

    private var onPicklistTapped: (() -> Void)? {
        // We don't want to do anything if the field is loading
        if self.isLoading { return { } }
        return { self.onTap(self.getAdvisorSelectionAction()) }
    }

    var body: some View {
        FormField(title: self.title,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  state: FormFieldState(error: self.error,
                                        value: self.selectedAvatar,
                                        isEnabled: self.isEnabled),
                  message: self.error?.message,
                  content: {
            FormTypePicklist(title: self.selectionTitle, trailing: {
                if self.isLoading {
                    SpinnerView().unredacted()
                } else {
                    MaisonKitImage(source: .styledImage(identifier: "icon-right"))
                }
            })
            .padding(.horizontal, 10)
            .onPicklistTapped(self.onPicklistTapped)
            .accessibilityIdentifier(self.fieldID)
        })
        .onReceive(self.subject) { object in
            self.selectedAvatar = object[keyPath: self.keyPath]
        }.onChange(of: self.selectedAvatar, perform: { newValue in
            self.subject.value[keyPath: self.keyPath] = newValue
            guard let validator else { return }
            let isValid = validator.closure(newValue)
            self.error = isValid ? nil : GenericForm.FieldError(fieldID: self.fieldID,
                                                                variant: .error,
                                                                message: validator.errorMessage ?? PicklistFormFieldLabels.validationFailedErrorMessage,
                                                                blocksNextPage: true)
        })
    }

    private func getAdvisorSelectionAction() -> ActionType {
        return .routeDescriptorProvider(routeDescriptorFactory: { onApply in
            AvatarPickerRouteDescriptor(title: self.title,
                                        noteTitle: self.pickerNoteTitle,
                                        noteSubtitle: self.pickerNoteSubtitle,
                                        stylistSection: self.stylistSection,
                                        data: self.options,
                                        selectedAvatar: self.selectedAvatar ?? (self.selectFirstAvatar ? self.options.first : nil),
                                        onDismiss: { controller in
                                            onApply.onDone?(controller)
                                        },
                                        onApply: { controller, selectedAvatar in
                                            self.selectedAvatar = selectedAvatar
                                            onApply.onDone?(controller)
                                        })
        }, preferredPresentationStyle: .modal)
    }
}
