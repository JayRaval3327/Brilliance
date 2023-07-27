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
                              subtitle: self.isEnabled ? Labels.subtitle : nil,
                              showRequiredIndicator: self.validator?.showIndicator ?? false,
                              clearButtonTitle: Labels.clearButtonTitle,
                              signatureImage: self.$signature)
        }.onReceive(self.subject) { object in
            self.signature = object[keyPath: self.keyPath].map { UIImage(data: $0) } ?? nil
        }.onChange(of: self.signature, perform: { [signature] newValue in
            // Check the field is enabled and value really changed
            // Otherwise the onChange is called in the infinite loop
            // The reason is, that when the data is set on "signature" field, the system
            // compares the UIImage using "==" function, which is not implemented and always returns "false"
            if !self.isEnabled {
                return
            }
            let data = newValue?.pngData()
            if let oldData = signature?.pngData(), oldData == data {
                return
            }
            self.subject.value[keyPath: self.keyPath] = data
            guard let validator else { return }
            let isValid = validator.closure(data)
            self.error = isValid ? nil : GenericForm.FieldError(fieldID: self.fieldID,
                                                                variant: .error,
                                                                message: validator.errorMessage ?? Labels.validationErrorMessage,
                                                                blocksNextPage: true)
        })
    }
}
