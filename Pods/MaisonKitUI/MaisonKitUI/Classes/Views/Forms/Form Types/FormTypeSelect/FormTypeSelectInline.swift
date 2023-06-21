// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// The form selection row for inline selection
public struct FormTypeSelectInline: View {

    @Environment(\.isEnabled) private var isEnabled

    private let title: String
    private let isSelected: Bool
    private let subtitle: String?
    private let image: (any View)?
    private let badge: String?
    private let tag: (any View)?
    private let onTap: () -> Void

    /// Creates a new `FormTypeSelectInline` instance
    /// - Parameters:
    ///   - title: the row title
    ///   - isSelected: whether the row is selected or not
    ///   - subtitle: the row title
    ///   - image: optional. an image to show leading to the title
    ///   - badge: optional. a badge to show next to the title
    ///   - tag: the tag view builder to show at the row traling
    ///   - onTap: a closure to invoke when this raw is tapped
    public init(title: String,
                isSelected: Bool,
                subtitle: String? = nil,
                image: ImageSource? = nil,
                badge: String? = nil,
                tag: (any View)? = nil,
                onTap: @escaping () -> Void) {
        self.title = title
        self.isSelected = isSelected
        self.subtitle = subtitle
        self.image = image.map { MaisonKitImage(source: $0) }
        self.badge = badge
        self.tag = tag
        self.onTap = onTap
    }

    /// Creates a new `FormTypeSelectInline` instance
    /// - Parameters:
    ///   - title: the row title
    ///   - isSelected: whether the row is selected or not
    ///   - subtitle: the row title
    ///   - color: color to show leading to the title
    ///   - badge: optional. a badge to show next to the title
    ///   - tag: the tag view builder to show at the row traling
    ///   - onTap: a closure to invoke when this raw is tapped
    public init(title: String,
                isSelected: Bool,
                subtitle: String? = nil,
                color: Color,
                badge: String? = nil,
                tag: (any View)? = nil,
                onTap: @escaping () -> Void) {
        self.title = title
        self.isSelected = isSelected
        self.subtitle = subtitle
        self.image = color
        self.badge = badge
        self.tag = tag
        self.onTap = onTap
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "form-type-select-inline",
                                                            variant: FormTypeState.state(isEnabled: self.isEnabled,
                                                                                         isSelected: self.isSelected))) {
            FormTypeSelectLabel(title: self.title,
                                isSelected: self.isSelected,
                                subtitle: self.subtitle,
                                image: self.image,
                                badge: self.badge,
                                tag: self.tag,
                                onTap: self.onTap)
        }
    }
}

#if DEBUG
struct FormTypeSelectInline_Previews: PreviewProvider {
    static var previews: some View {
        ScrollView {
            VStack {
                Section("Inline") {
                    FormTypeSelectInline(title: "Title 1",
                                   isSelected: false,
                                   subtitle: "Description",
                                   image: .styledImage(identifier: "-"),
                                   badge: "(1)",
                                   tag: HStack {
                        Tag(title: "Tag").tagStyle(.secondary)
                        MaisonKitImage(source: .styledImage(identifier: "icon-check"))
                            .frame(width: 20, height: 20)
                    },
                                   onTap: {})
                    FormTypeSelectInline(title: "Title 2",
                                   isSelected: false,
                                   subtitle: "Description",
                                   image: .styledImage(identifier: "-"),
                                   badge: "(1)",
                                   tag: HStack {
                        Tag(title: "Tag").tagStyle(.secondary)
                        MaisonKitImage(source: .styledImage(identifier: "icon-check"))
                            .frame(width: 20, height: 20)
                    },
                                   onTap: {})
                    FormTypeSelectInline(title: "Title 3",
                                   isSelected: false,
                                   subtitle: "Description",
                                   image: .styledImage(identifier: "-"),
                                   badge: "(1)",
                                   tag: HStack {
                        Tag(title: "Tag").tagStyle(.secondary)
                        MaisonKitImage(source: .styledImage(identifier: "icon-check"))
                            .frame(width: 20, height: 20)
                    },
                                   onTap: {})
                    .disabled(true)
                }
            }
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
