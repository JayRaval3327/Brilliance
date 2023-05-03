// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import Combine
import MaisonKitUI

struct SignatureFormField<Object>: View {

    private enum Labels {
        static var title: String {
            MKLocalizedString("generic-form.fields.signature.title",
                              comment: "The title for the signature component")
        }
        static var subtitle: String {
            MKLocalizedString("generic-form.fields.signature.subtitle",
                              comment: "The subtitle for the signature component")
        }
        static var clearButtonTitle: String {
            MKLocalizedString("generic-form.fields.signature.clear-button.title",
                              comment: "The title for the clear button in the signature component. Tapping this will remove the signature.")
        }
        static var validationErrorMessage: String {
            MKLocalizedString("generic-form.fields.signature.error.message",
                              comment: "The default error message to display when validation fails locally.")
        }

    }

    private let fieldID: FieldID
    private let subject: CurrentValueSubject<Object, Never>
    private let keyPath: WritableKeyPath<Object, Data?>
    private let validator: Validation<Data?>?

    @Binding private var error: GenericForm.FieldError?
    @State private var signature: UIImage?
    @Environment(\.isEnabled) private var isEnabled

    init(fieldID: FieldID,
         subject: CurrentValueSubject<Object, Never>,
         keyPath: WritableKeyPath<Object, Data?>,
         validator: Validation<Data?>?,
         error: Binding<GenericForm.FieldError?>) {
        self.fieldID = fieldID
        self.subject = subject
        self.keyPath = keyPath
        self.validator = validator
        self._error = error
    }

    var body: some View {
        FormField {
            FormTypeSignature(title: Labels.title,
                              subtitle: Labels.subtitle,
                              showRequiredIndicator: self.validator?.showIndicator ?? false,
                              clearButtonTitle: Labels.clearButtonTitle,
                              signatureImage: self.$signature)
            .disabled(false)
        }.onReceive(self.subject) { object in
            self.signature = object[keyPath: self.keyPath].map { UIImage(data: $0) } ?? nil
            self.error = nil
        }.onChange(of: self.signature, perform: { [signature] newValue in
            let data = newValue?.pngData()
            if let validator {
                let isValid = validator.closure(data)
                if isValid {
                    self.subject.value[keyPath: self.keyPath] = data
                } else {
                    self.signature = signature
                    self.error = GenericForm.FieldError(fieldID: self.fieldID,
                                                        variant: .error,
                                                        message: Labels.validationErrorMessage,
                                                        blocksNextPage: true)
                }
            } else {
                self.subject.value[keyPath: self.keyPath] = data
            }
        })
    }
}
