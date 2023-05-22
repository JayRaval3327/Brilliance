// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import MaisonKitUI
import Combine
import StylableSwiftUI

struct TabSwitchPicklistFormField<Object>: View {

    private let fieldID: String
    private let title: String?
    private let subject: CurrentValueSubject<Object, Never>
    private let items: [SelectionListItem]
    private let validator: Validation<SelectionListItem?>?
    private let keyPath: WritableKeyPath<Object, SelectionListItem?>
    private let trailingIcon: ImageSource?
    private let showDivider: Bool
    @Binding private var error: GenericForm.FieldError?
    @State private var selection: SelectionListItem?
    @Environment(\.isEnabled) private var isEnabled

    init(fieldID: FieldID,
         title: String?,
         subject: CurrentValueSubject<Object, Never>,
         items: [SelectionListItem],
         validator: Validation<SelectionListItem?>?,
         keyPath: WritableKeyPath<Object, SelectionListItem?>,
         error: Binding<GenericForm.FieldError?>,
         trailingIcon: ImageSource? = .styledImage(identifier: "icon-pick"),
         showDivider: Bool = false) {
        self.fieldID = fieldID
        self.title = title
        self.subject = subject
        self.items = items
        self.validator = validator
        self.keyPath = keyPath
        self.trailingIcon = trailingIcon
        self.showDivider = showDivider
        self._error = error
    }

    private var selectionFieldTitle: String? {
        return self.selection?.title
    }

    private var selectionTitle: String {
        self.selectionFieldTitle ?? PicklistFormFieldLabels.selectTitle
    }

    var body: some View {
        FormField(title: self.title,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  state: FormFieldState(error: self.error, value: self.selection, isEnabled: self.isEnabled),
                  message: self.error?.message,
                  showDivider: self.showDivider,
                  content: {
            StylableGroup("tabswitch") {
                HStack(spacing: 1) {
                    ForEach(self.items) { tab in
                        TabButton(title: tab.title,
                                  badge: nil,
                                  isSelected: selection == tab,
                                  onTap: {
                            self.selection = tab
                        })
                    }.padding(1)
                }.style("background")
            }
            .padding(.horizontal, 10)
        }).onReceive(self.subject) { object in
            self.selection = object[keyPath: self.keyPath]
            self.error = nil
        }.onChange(of: self.selection, perform: { [selection] newValue in
            if let validator {
                let isValid = validator.closure(newValue)
                if isValid {
                    self.subject.value[keyPath: self.keyPath] = newValue
                } else {
                    self.selection = selection
                    self.error = GenericForm.FieldError(fieldID: self.fieldID,
                                                        variant: .error,
                                                        message: PicklistFormFieldLabels.validationFailedErrorMessage,
                                                        blocksNextPage: true)
                }
            } else {
                self.subject.value[keyPath: self.keyPath] = newValue
            }
        })
    }
}
