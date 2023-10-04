// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI
import Combine

struct MultiSelectCloudFormField<Object>: View {
    private let fieldID: FieldID
    private let title: String?
    private let subject: CurrentValueSubject<Object, Never>
    private let items: [SelectionListItem]
    private let validator: Validation<[SelectionListItem]>?
    private let keyPath: WritableKeyPath<Object, [SelectionListItem]>

    @Binding private var error: GenericForm.FieldError?
    @State private var selection: [SelectionListItem] = []
    @Environment(\.isEnabled) private var isEnabled

    init(fieldID: FieldID,
         title: String?,
         subject: CurrentValueSubject<Object, Never>,
         items: [SelectionListItem],
         validator: Validation<[SelectionListItem]>?,
         keyPath: WritableKeyPath<Object, [SelectionListItem]>,
         error: Binding<GenericForm.FieldError?>) {
        self.fieldID = fieldID
        self.title = title
        self.subject = subject
        self.items = items
        self.validator = validator
        self.keyPath = keyPath
        self._error = error
    }

    var body: some View {
        FormField(title: self.title,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  message: self.error?.message) {
            FormTypeGroupCloud(items: self.items.map { item in
                FormTypeButton(multiSelectTitle: item.title,
                               isSelected: self.selection.contains(item),
                               badge: nil,
                               onTap: { self.didSelectItem(item) })
                .accessibilityIdentifier(self.fieldID)
            })
            .padding(.vertical, 6)
        }
        .onReceive(self.subject) { object in
            self.selection = object[keyPath: self.keyPath]
            self.error = nil
        }
        .onChange(of: self.selection, perform: { [selection] newValue in
            if let validator {
                let isValid = validator.closure(newValue)
                if isValid {
                    self.subject.value[keyPath: self.keyPath] = newValue
                } else {
                    self.selection = selection
                    self.error = GenericForm.FieldError(fieldID: self.fieldID,
                                                        variant: .error,
                                                        icon: nil,
                                                        message: PicklistFormFieldLabels.validationFailedErrorMessage,
                                                        blocksNextPage: true)
                }
            } else {
                self.subject.value[keyPath: self.keyPath] = newValue
            }
        })
    }

    private func didSelectItem(_ item: SelectionListItem) {
        if let index = self.selection.firstIndex(of: item) {
            self.selection.remove(at: index)
        } else {
            self.selection.append(item)
        }
    }
}
