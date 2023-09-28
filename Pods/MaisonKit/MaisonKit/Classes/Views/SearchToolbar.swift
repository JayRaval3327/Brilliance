// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct SearchToolbar<Content: View>: View {
    private let title: any View
    private let content: Content

    init<Title: View>(@ViewBuilder title: () -> Title, @ViewBuilder content: () -> Content) {
        self.title = title()
        self.content = content()
    }

    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = Text.title(title)
        self.content = content()
    }

    var body: some View {
        Toolbar(content: {
            HStack {
                self.title
                    .eraseToAnyView()
                    .padding(.vertical, 16)
                Spacer()
                self.content
            }
            .padding(.horizontal)
        }, variant: .search)
    }
}
