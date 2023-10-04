// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import Combine
import MaisonKitUI

struct TextFormField<Object>: View {

    private enum Constants {
        static var displayedTail: Int { 50 }
    }

    private enum Labels {
        // swiftlint:disable line_length
        static var charactersCount: String { MKLocalizedString("generic-form.field.textarea.characters-count.title",
                                                               comment: "The title for count of characters in textarea generic form field. First placeholder is the current characters count and second is the maximum allowed characters.") }
        // swiftlint:enable line_length
        static var validationErrorMessage: String { MKLocalizedString("generic-form.text.validation.error.message",
                                                                      comment: "The default error message to show on a toggle form field when validation fails") }
    }

    private let fieldID: FieldID
    private let subject: CurrentValueSubject<Object, Never>
    private let title: String?
    private let validator: Validation<String>?
    private let placeholder: String?
    private let keyboardType: UIKeyboardType
    private let keyPath: WritableKeyPath<Object, String>
    private let isMultiline: Bool
    private let textInputAutocapitalization: TextInputAutocapitalization?
    private let shouldEnableAutocorrect: Bool
    private let maximumCharacters: Int?

    @Binding private var error: GenericForm.FieldError?
    @State private var value: String = ""
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.isLoading) private var isLoading
    /// The scroll view proxy to be able to scroll
    @Environment(\.scrollViewProxy) private var scrollViewProxy: ScrollViewProxy?
    @FocusState private var fieldIsFocused: Bool
    // SwiftUI has trouble scrolling a multi-line text field when typing
    // so we have a workaround where we check the frame of the text field and if it changes
    // we ask SwiftUI to scroll
    @State private var textFieldFrame: CGRect = .zero

    init(fieldID: FieldID,
         subject: CurrentValueSubject<Object, Never>,
         title: String?,
         validator: Validation<String>?,
         placeholder: String?,
         keyboardType: UIKeyboardType,
         textInputAutocapitalization: TextInputAutocapitalization?,
         shouldEnableAutocorrect: Bool = true,
         maximumCharacters: Int? = nil,
         keyPath: WritableKeyPath<Object, String>,
         isMultiline: Bool,
         error: Binding<GenericForm.FieldError?>) {
        self.fieldID = fieldID
        self.subject = subject
        self.title = title
        self.validator = validator
        self.placeholder = placeholder
        self.keyboardType = keyboardType
        self.textInputAutocapitalization = textInputAutocapitalization
        self.shouldEnableAutocorrect = shouldEnableAutocorrect
        self.maximumCharacters = maximumCharacters
        self.keyPath = keyPath
        self.isMultiline = isMultiline
        self._error = error
    }

    private var tagView: (any View)? {
        let currentLength = self.value.count
        guard let maximumCharacters, (maximumCharacters - currentLength) <= Constants.displayedTail else {
            return nil
        }

        let tagText = String(format: Labels.charactersCount, currentLength, maximumCharacters)
        return Tag(title: tagText, variant: currentLength > maximumCharacters ? .alert : nil).tagStyle(.secondary)
    }

    private var scrollAnimation: Animation {
        return .easeOut(duration: 0.25)
    }

    var body: some View {
        FormField(title: self.title,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  trailingView: self.tagView,
                  state: FormFieldState(error: self.error, value: self.value, isEnabled: self.isEnabled),
                  message: self.error?.message,
                  content: {
            FormTypeText(value: self.$value,
                         multiline: self.isMultiline,
                         placeholder: self.placeholder,
                         subtitle: nil) {
                if self.isLoading {
                    SpinnerView().unredacted()
                }
            }
            .redacted(self.isLoading)
            .padding(.horizontal, 8)
            .keyboardType(self.keyboardType)
            .textInputAutocapitalization(self.textInputAutocapitalization)
            .autocorrectionDisabled(!self.shouldEnableAutocorrect)
            .focused(self.$fieldIsFocused)
            // Set the background of the view so we can monitor its size
            .background {
                GeometryReader { proxy in
                    Color.clear.onChange(of: proxy.frame(in: .local),
                                         perform: { newFrame in
                        self.textFieldFrame = newFrame
                    })
                }
            }
            .accessibilityIdentifier(self.fieldID)
        })
        // Set the ID for the whole field so we can scroll to it
        .id(self.fieldID)
        .onReceive(self.subject) { object in
            self.value = object[keyPath: self.keyPath]
        }
        .onChange(of: self.textFieldFrame, perform: { [textFieldFrame] newValue in
            // When the size of the text field changes, we scroll the view to the bottom
            guard newValue != textFieldFrame else { return }
            // Only scroll if we are focused
            guard self.fieldIsFocused else { return }
            withAnimation(self.scrollAnimation) {
                self.scrollViewProxy?.scrollTo(self.fieldID, anchor: .bottom)
            }
        })
        .onChange(of: self.value, perform: { newValue in
            self.subject.value[keyPath: self.keyPath] = newValue
            guard let validator else { return }
            let isValid = validator.closure(newValue)
            self.error = isValid ? nil : GenericForm.FieldError(fieldID: self.fieldID,
                                                                variant: .error,
                                                                message: validator.errorMessage ?? Labels.validationErrorMessage,
                                                                blocksNextPage: true)
        })
        .onChange(of: self.fieldIsFocused, perform: { isFocused in
            guard isFocused, self.isEnabled else { return }

            withAnimation(self.scrollAnimation) {
                self.scrollViewProxy?.scrollTo(self.fieldID, anchor: .bottom)
            }
        })
    }
}

public extension TagVariant {

    /// The `alert` type variant. Use this to indicate that the `Tag` is in alert state.
    static let alert: TagVariant = "alert"
}
