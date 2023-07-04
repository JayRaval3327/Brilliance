// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// The form selection row
public struct FormTypeSelect: View {

    @Environment(\.isEnabled) private var isEnabled

    private let title: String
    private let isSelected: Bool
    private let subtitle: String?
    private let image: (any View)?
    private let badge: String?
    private let tag: (any View)?
    private let showDivider: Bool
    private let onTap: () -> Void

    /// Creates a new `FormTypeSelect` instance
    /// - Parameters:
    ///   - title: the row title
    ///   - isSelected: whether the row is selected or not
    ///   - subtitle: the row title
    ///   - image: optional. an image to show leading to the title
    ///   - badge: optional. a badge to show next to the title
    ///   - tag: the tag view builder to show at the row traling
    ///   - showDivider: Whether or not to show a divider after this field. Defaults to `true` you might want to hide the divider if this is the last field in your form.
    ///   - onTap: a closure to invoke when this raw is tapped
    public init(title: String,
                isSelected: Bool,
                subtitle: String? = nil,
                image: ImageSource? = nil,
                badge: String? = nil,
                tag: (any View)? = nil,
                showDivider: Bool = true,
                onTap: @escaping () -> Void) {
        self.title = title
        self.isSelected = isSelected
        self.subtitle = subtitle
        self.image = image.map { MaisonKitImage(source: $0) }
        self.badge = badge
        self.tag = tag
        self.onTap = onTap
        self.showDivider = showDivider
    }

    /// Creates a new `FormTypeSelect` instance
    /// - Parameters:
    ///   - title: the row title
    ///   - isSelected: whether the row is selected or not
    ///   - subtitle: the row title
    ///   - color: color to show leading to the title
    ///   - badge: optional. a badge to show next to the title
    ///   - tag: the tag view builder to show at the row traling
    ///   - showDivider: Whether or not to show a divider after this field. Defaults to `true` you might want to hide the divider if this is the last field in your form.
    ///   - onTap: a closure to invoke when this raw is tapped
    public init(title: String,
                isSelected: Bool,
                subtitle: String? = nil,
                color: Color,
                badge: String? = nil,
                tag: (any View)? = nil,
                showDivider: Bool = true,
                onTap: @escaping () -> Void) {
        self.title = title
        self.isSelected = isSelected
        self.subtitle = subtitle
        self.image = color
        self.badge = badge
        self.tag = tag
        self.showDivider = showDivider
        self.onTap = onTap
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "form-type-select",
                                                            variant: FormTypeState.state(isEnabled: self.isEnabled,
                                                                                         isSelected: self.isSelected))) {
            VStack(spacing: 0) {
                FormTypeSelectLabel(title: self.title,
                                    isSelected: self.isSelected,
                                    subtitle: self.subtitle,
                                    image: self.image,
                                    badge: self.badge,
                                    tag: self.tag,
                                    onTap: self.onTap)
                .padding(.vertical, 4)
                Divider()
                    .opacity(self.showDivider ? 1 : 0)
            }
            .style("background")
        }
    }
}

#if DEBUG
struct FormTypeSelect_Previews: PreviewProvider {
    static var previews: some View {
        StylableGroup("form-field") {
            VStack {
                Section("Inline") {
                    FormTypeSelect(title: "Title",
                                   isSelected: false,
                                   subtitle: "Description",
                                   image: .system(name: "star"),
                                   badge: "(1)",
                                   tag: Tag(title: "Tag").tagStyle(.secondary),
                                   onTap: {})
                    FormTypeSelect(title: "Very",
                                   isSelected: true,
                                   subtitle: "Description",
                                   image: .system(name: "star"),
                                   badge: "(1)",
                                   tag: HStack {
                        Tag(title: "Tag").tagStyle(.secondary)
                        MaisonKitImage(source: .styledImage(identifier: "icon-check"))
                            .frame(width: 20, height: 20)
                    },
                                   onTap: {})
                    FormTypeSelect(title: "Very long title very long title",
                                   isSelected: false,
                                   subtitle: "Very long subtitle very long subtitle Very long subtitle very long subtitle",
                                   color: .green,
                                   badge: "(1)",
                                   tag: Tag(title: "Tag").tagStyle(.secondary),
                                   onTap: {})
                    FormTypeSelect(title: "Title",
                                   isSelected: false,
                                   subtitle: "Very long subtitle very long subtitle Very long subtitle very long subtitle",
                                   image: .system(name: "star"),
                                   badge: "(1)",
                                   tag: Tag(title: "Tag").tagStyle(.secondary),
                                   onTap: {})
                    .disabled(true)
                    FormTypeSelect(title: "Title", isSelected: false, showDivider: false, onTap: {})
                }
                Section("Stack") {
                    FormTypeSelect(title: "Title",
                                   isSelected: false,
                                   subtitle: "Description",
                                   image: .system(name: "star"),
                                   badge: "(1)",
                                   tag: Tag(title: "Tag").tagStyle(.secondary),
                                   onTap: {})
                    FormTypeSelect(title: "Very long title very long title",
                                   isSelected: false,
                                   subtitle: "Very long subtitle very long subtitle Very long subtitle very long subtitle",
                                   color: .green,
                                   badge: "(1)",
                                   tag: Tag(title: "Tag").tagStyle(.secondary),
                                   onTap: {})
                    FormTypeSelect(title: "Title",
                                   isSelected: false,
                                   subtitle: "Very long subtitle very long subtitle Very long subtitle very long subtitle",
                                   image: .system(name: "star"),
                                   badge: "(1)",
                                   tag: Tag(title: "Tag").tagStyle(.secondary),
                                   onTap: {})
                    .disabled(true)
                    FormTypeSelect(title: "Title",
                                   isSelected: false,
                                   showDivider: false,
                                   onTap: {})
                }
                .formTypeSelectStyle(.stacked)
            }
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
