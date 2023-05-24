//
//  MultilineTextField.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 24/05/2023.
//

import SwiftUI

/// A multi-line text editor.
struct MultilineTextField: View {

    private let placeholder: String
    private let minimumHeight: Double

    @Binding private var text: String

    init (_ placeholder: String = "", minimumHeight: Double = 0, text: Binding<String>) {
        self.placeholder = placeholder
        self.minimumHeight = minimumHeight
        self._text = text
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            self.placeholderView
            TextEditor(text: self.$text)
                .padding(.top, 4)
                .frame(minHeight: self.minimumHeight)
                .clearScrollBackground()
        }
        // Remove default padding to match other views
        .padding(.leading, -4)
        .padding(.top, -12)
    }

    @ViewBuilder
    private var placeholderView: some View {
        if self.text.isEmpty {
            Text(verbatim: self.placeholder)
                // Fix to align the placeholder view
                .padding(.leading, 4)
                .padding(.top, 12)
                .disabled(true)
        }
    }
}

struct MultilineTextField_Previews: PreviewProvider {
    static var previews: some View {
        MultilineTextField(text: .constant("Hello World!"))
    }
}
