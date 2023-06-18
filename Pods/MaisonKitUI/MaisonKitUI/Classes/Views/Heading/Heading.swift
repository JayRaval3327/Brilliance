// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A `Heading` indicates a component with title and actions with different status
public struct Heading: View {

    /// The Heading's title  will be styled with a `title` style.
    private let title: String

    /// Optional. A variant to apply to the Heading.
    private let variant: HeadingVariant?

    /// The  accessory used to hold any type of views
    private let accessory: (any View)?

    /// horizontalAlignment sets the horizontal alignment of the texts inside the Heading.
    private let horizontalAlignment: HorizontalAlignment

    /// Creates a new `Heading` with title and variant.
    /// - Parameters:
    ///   - title: Should be styled with `title` style.
    ///   - buttons: The buttons to be added to the view. These buttons will be styled as `.tertiary`
    ///   - variant: Optional. MaisonKit ships with a default `.error` variant but you can create your own.
    ///   - alignment: Alignment sets the horizontal alignment of the texts inside the Heading.
    public init<T: View>(title: String,
                         buttons: [T],
                         variant: HeadingVariant? = nil,
                         alignment: HorizontalAlignment = .leading) {
        self.title = title
        self.variant = variant
        self.accessory = {
            HStack(spacing: 10) {
                ForEach(0..<buttons.count, id: \.self) { index in
                    buttons[index]
                }
            }.buttonStyle(.tertiary)
        }()
        self.horizontalAlignment = alignment
    }

    /// Creates a new `Heading` with title and variant.
    /// - Parameters:
    ///   - title: Should be styled with `title` style.
    ///   - accessory: Accessory to display any type of views not only tertiary buttons
    ///   - variant: Optional. MaisonKit ships with a default `.error` variant but you can create your own.
    ///   - alignment: Alignment sets the horizontal alignment of the texts inside the Heading.
    public init<T: View>(title: String,
                         accessory: () -> T,
                         variant: HeadingVariant? = nil,
                         alignment: HorizontalAlignment = .leading) {
        self.title = title
        self.variant = variant
        self.accessory = accessory()
        self.horizontalAlignment = alignment
    }

    /// Creates a new `Heading` with title, variant and no buttons nor accessories.
    /// - Parameters:
    ///   - title: Should be styled with `title` style.
    ///   - variant: Optional. MaisonKit ships with a default `.error`
    ///   - alignment: Alignment sets the horizontal alignment of the texts inside the Heading.
    public init(title: String,
                variant: HeadingVariant? = nil,
                alignment: HorizontalAlignment = .leading) {
        self.title = title
        self.variant = variant
        self.accessory = nil
        self.horizontalAlignment = alignment
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "heading", variant: self.variant)) {
            VStack(alignment: self.horizontalAlignment) {
                HStack {
                    Text(self.title)
                        .style("title")
                        .padding(.vertical, 13)
                        .frame(maxHeight: .infinity)
                    if let accessory {
                        accessory.eraseToAnyView()
                    }
                }
                .style("background")
                .buttonStyle(.tertiary)
                Divider()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, 8)
        }
        .accessibilityLabel("Heading")
        .accessibilityValue("Heading \(self.title)")
    }
}

#if DEBUG
struct Heading_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            Heading(title: "test heading", buttons: [Button(title: "Label", icon: .styledImage(identifier: "icon-search"), action: { }),
                                                     Button(title: "Label", icon: .styledImage(identifier: "icon-trash"), action: { }),
                                                     Button(title: "Label", icon: .styledImage(identifier: "button-tertiary_icon-notes"), action: { })], variant: nil)
            Heading(title: "test accessory", variant: "feature", alignment: .center)
            Heading(title: "test accessory", accessory: { createMixedView() })
        }
        .fixedSize()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }

}

/// `createmixedView` used to combine different components in a stack to be displayed as accessory
/// - Returns: horizental srack with 3 different components.
@ViewBuilder
private func createMixedView() -> some View {
    HStack {
        Badge(value: "test")
        Tag(title: "new tag")
        Button(title: "Label", icon: .styledImage(identifier: "icon-trash"), expandHorizontally: true, action: { })
    }
}
#endif
