// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import MaisonKitUI
import Combine

struct NestedMultiPicklistFormField<Object>: View {

    private let fieldID: FieldID
    private let title: String?
    private let subject: CurrentValueSubject<Object, Never>
    private let items: [SelectionListItem]
    private let placeholder: String?
    private let validator: Validation<[SelectionListItem]>?
    private let keyPath: WritableKeyPath<Object, [SelectionListItem]>
    private let actionHandler: (ActionType) -> Void
    @Binding private var error: GenericForm.FieldError?

    init(fieldID: FieldID,
         title: String?,
         subject: CurrentValueSubject<Object, Never>,
         items: [SelectionListItem],
         placeholder: String?,
         validator: Validation<[SelectionListItem]>?,
         keyPath: WritableKeyPath<Object, [SelectionListItem]>,
         actionHandler: @escaping (ActionType) -> Void,
         error: Binding<GenericForm.FieldError?>) {
        self.fieldID = fieldID
        self.title = title
        self.subject = subject
        self.items = items
        self.placeholder = placeholder
        self.validator = validator
        self.keyPath = keyPath
        self.actionHandler = actionHandler
        self._error = error
    }

    var body: some View {
        MultiPicklistFormField(fieldID: self.fieldID,
                               title: self.title,
                               subject: self.subject,
                               items: self.items,
                               placeholder: self.placeholder,
                               validator: self.validator,
                               keyPath: self.keyPath,
                               error: self.$error,
                               trailingIcon: .styledImage(identifier: "icon-right"))
        .onPicklistTapped {
            self.actionHandler(.routeDescriptorProvider(routeDescriptorFactory: { actionTypeHandler in
                return MultipleSelectionListRouteDescriptor(
                    items: self.items,
                    selection: Set(self.subject.value[keyPath: self.keyPath].map { $0.id }),
                    title: self.title ?? PicklistFormFieldLabels.selectTitle,
                    onDismiss: actionTypeHandler.onDone,
                    doneButtonTitle: Localization.Keys.picklistDoneButtonTitle,
                    onDone: { controllerToDismiss, selection in
                        subject.value[keyPath: self.keyPath] = self.items.filter({ selection.contains($0.id) })
                        actionTypeHandler.onDone?(controllerToDismiss)
                    },
                    shouldShowToolbar: true)
            },
                                                        preferredPresentationStyle: .modal))
        }
    }
}
