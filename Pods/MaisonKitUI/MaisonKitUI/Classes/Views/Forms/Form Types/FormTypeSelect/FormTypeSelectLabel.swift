// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

struct FormTypeSelectLabel: View {
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.formTypeSelectStyle) private var style
    private let title: String
    private let isSelected: Bool
    private let subtitle: String?
    private let image: (any View)?
    private let badge: String?
    private let tag: (any View)?
    private let onTap: () -> Void

    init(title: String,
         isSelected: Bool,
         subtitle: String?,
         image: (any View)?,
         badge: String?,
         tag: (any View)?,
         onTap: @escaping () -> Void) {
        self.title = title
        self.isSelected = isSelected
        self.subtitle = subtitle
        self.image = image
        self.badge = badge
        self.tag = tag
        self.onTap = onTap
    }

    var body: some View {
        Button {
            self.onTap()
        } label: {
            self.style.makeBody(configuration: FormTypeSelectStyleConfiguration(
                title: self.title,
                isSelected: self.isSelected,
                subtitle: self.subtitle,
                image: self.image,
                badge: self.badge,
                tag: self.tag))
            .eraseToAnyView()
            .contentShape(Rectangle())
            .padding(.vertical, 7)
            .style("background")
        }.buttonStyle(.plain)
    }
}
