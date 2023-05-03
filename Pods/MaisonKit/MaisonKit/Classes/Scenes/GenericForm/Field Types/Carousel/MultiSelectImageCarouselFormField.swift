// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import Combine
import MaisonKitUI

struct MultiSelectImageCarouselFormField<Object>: View {

    private let fieldID: FieldID
    private let title: String?
    private let subject: CurrentValueSubject<Object, Never>
    private let items: [ImageCarouselData]
    private let validator: Validation<[ImageCarouselData]>?
    private let keyPath: WritableKeyPath<Object, [ImageCarouselData]>

    @Binding private var error: GenericForm.FieldError?
    @State private var selection: [ImageCarouselData] = []
    @Environment(\.isEnabled) private var isEnabled

    init(fieldID: FieldID,
         title: String?,
         subject: CurrentValueSubject<Object, Never>,
         items: [ImageCarouselData],
         validator: Validation<[ImageCarouselData]>?,
         keyPath: WritableKeyPath<Object, [ImageCarouselData]>,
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
                  tag: nil,
                  state: FormFieldState(error: self.error, value: self.selection, isEnabled: self.isEnabled),
                  message: self.error?.message) {
            FormTypeGroupCarousel(variant: .multi) {
                ForEach(self.items) { item in
                    self.createItemView(item: item)
                        .padding(.trailing, self.items.last == item ? 0 : 10)
                }
            }.padding(.vertical, 6)
        }.onReceive(self.subject) { object in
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
                                                        icon: nil,
                                                        message: PicklistFormFieldLabels.validationFailedErrorMessage,
                                                        blocksNextPage: true)
                }
            } else {
                self.subject.value[keyPath: self.keyPath] = newValue
            }
        })
    }

    @ViewBuilder
    private func createItemView(item: ImageCarouselData) -> some View {
        let closure: (ImageCarouselData) -> Void = { selectedItem in
            if let index = self.selection.firstIndex(of: selectedItem) {
                self.selection.remove(at: index)
            } else {
                self.selection.append(selectedItem)
            }
        }
        switch item.content {
        case .color(let color):
            FormTypeImage(color: color,
                          subtitle: item.subtitle,
                          badge: item.badge,
                          isSelected: self.selection.contains(item),
                          onTap: {
                closure(item)
            })
        case .hex(let hexCode):
            FormTypeImage(colorHex: hexCode,
                          subtitle: item.subtitle,
                          badge: item.badge,
                          isSelected: self.selection.contains(item),
                          onTap: {
                closure(item)
            })
        case .image(let image):
            FormTypeImage(image: image,
                          subtitle: item.subtitle,
                          badge: item.badge,
                          isSelected: self.selection.contains(item),
                          onTap: {
                closure(item)
            })
        case .string(let string):
            FormTypeImage(title: string,
                          subtitle: item.subtitle,
                          badge: item.badge,
                          isSelected: self.selection.contains(item),
                          onTap: {
                closure(item)
            })
        }
    }
}
