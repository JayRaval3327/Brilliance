//
//  SearchToolbar.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-06.
//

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

