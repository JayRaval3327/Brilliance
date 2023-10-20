// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

struct OS15MultiLineTextView: View {

    @Binding var value: String
    @State private var textEditorHeight: Double = 20

    var body: some View {
        ZStack {
            self.hiddenTextView
            TextEditor(text: self.$value)
                .style("title")
        }
        .frame(minHeight: max(20, self.textEditorHeight))
    }

    @ViewBuilder
    private var hiddenTextView: some View {
        Text.title(self.value)
            .lineLimit(nil)
            .fixedSize(horizontal: false, vertical: true)
            .readSize(onChange: { newSize in
                // + 20 to add some padding to make sure the scrollview doesn't appear
                self.textEditorHeight = newSize.height + 20
            })
            .hidden()
    }
}
