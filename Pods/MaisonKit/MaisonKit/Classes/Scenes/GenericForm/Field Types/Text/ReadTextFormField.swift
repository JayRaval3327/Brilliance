// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct ReadTextFormField: View {

    private let fieldID: String
    private let title: String?
    private let value: String?
    private let icon: ImageSource?
    private let onTap: (() -> Void)?

    init(fieldID: String, title: String?, value: String?, icon: ImageSource? = nil, onTap: (() -> Void)? = nil) {
        self.fieldID = fieldID
        self.title = title
        self.value = value
        self.icon = icon
        self.onTap = onTap
    }

    var body: some View {
        FormField(title: self.title,
                  content: {
            FormTypeValue(title: self.value ?? "", icon: self.icon)
                .contentShape(Rectangle())
                .padding(.horizontal, 10)
                .onTapGesture(action: self.onTap)
                .accessibilityIdentifier(self.fieldID)
        })
    }
}

private extension View {
    @ViewBuilder
    func onTapGesture(action: (() -> Void)?) -> some View {
        if let action {
            self.onTapGesture(perform: action)
        } else {
            self
        }
    }
}
