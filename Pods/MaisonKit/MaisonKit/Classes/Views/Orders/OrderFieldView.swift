// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct OrderFieldView: View {

    private let field: OrderSectionField
    private let isLast: Bool

    init(field: OrderSectionField, isLast: Bool = false) {
        self.field = field
        self.isLast = isLast
    }

    private var fieldTag: some View {
        self.field.tag.map { Tag(title: $0).tagStyle(.secondary) }
    }

    var body: some View {
        FormField(title: self.field.subtitle,
                  trailingView: self.field.subtitle != nil ? self.fieldTag : nil,
                  showDivider: !self.isLast) {
            VStack(alignment: .leading, spacing: 6) {
                if let onTap = self.field.onTap {
                    FormTypePicklist(title: self.field.title, trailingIcon: .styledImage(identifier: "icon-right"))
                        .onPicklistTapped(onTap)
                } else {
                    FormTypeValue(title: self.field.title,
                                  trailingView: {
                        self.field.subtitle == nil ? self.fieldTag : nil
                    })
                }
                if let footer = self.field.footer {
                    footer
                }
            }
            .padding(.vertical, 2)
            .padding(.horizontal, 10)
        }
    }
}
