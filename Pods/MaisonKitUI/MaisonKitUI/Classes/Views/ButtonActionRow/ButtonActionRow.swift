// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct ButtonActionRow: View {

    /// Define the leading end image of the button.
    let mainIcon: StylistIdentifier

    /// The title text shown on top of the button.
    let title: String

    /// The description text shown right after the title.
    let description: String

    /// `Optional`. Passed to decorate the trailing end of the button.
    let trailingIcon: ImageSource?

    /// An array of `TagDisplay` object that helps to create multiple successive `Tag` elements.
    let tag: Tag.Item?

    /// `Optional`. The variant of the button, use this to define the state your button is actually in.
    let variant: ButtonActionRowVariant?

    /// Create a new `ButtonActionRow` with custom leading image, title, description and `Optional` trailing image and tags. Use the variant to show the state of the button.
    /// - Parameters:
    ///   - mainIcon: You need to pass a `StylistIdentifier` to show the corresponding Image to add context to the button.
    ///   - title: The title text shown on top of the button.
    ///   - description: The description text shown right after the title.
    ///   - trailingIcon: `Optional`. you can pass an image to decorate the trailing end of the button.
    ///                   (if your image have the same stylist variant as the button it will respond to the change of the button)
    ///   - tag: A `TagItem` object that helps to create a `Tag` element.
    ///   - variant: `Optional`. The variant of the button, use this to define the state your button is actually in.
    public init(mainIcon: StylistIdentifier, title: String, description: String, trailingIcon: ImageSource? = nil, tag: Tag.Item? = nil, variant: ButtonActionRowVariant? = nil) {
        self.mainIcon = mainIcon
        self.title = title
        self.description = description
        self.trailingIcon = trailingIcon
        self.tag = tag
        self.variant = variant
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "button-action-row",
                                                            variant: self.variant)) {
            HStack(alignment: .top, spacing: 10) {
                HStack(spacing: 0) {
                    Block(iconIdentifier: mainIcon).blockStyle(IconBlockStyle(edgeInsets: EdgeInsets(vertical: 10, horizontal: 14)))
                        .frame(height: 60)
                }
                HStack(alignment: .center) {
                    VStack(alignment: .leading) {
                        Text(self.title)
                            .lineLimit(1)
                            .style("title")
                        Text(self.description)
                            .fixedSize(horizontal: false, vertical: true)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .style("subtitle")
                        if let tag {
                            switch tag.display {
                            case .icon(let icon):
                                Tag(icon: icon).tagStyle(.primaryIcon)
                                    .foregroundColor(.white)
                            case .text(let text, let padded, let variant):
                                Tag(title: text, padded: padded, variant: variant)
                            }
                        }
                    }
                    if let trailingIcon {
                        MaisonKitImage(source: trailingIcon)
                            .frame(width: 20, height: 20)
                    }
                }
            }
            .padding(10)
            .style("background")
        }
        .accessibilityLabel("Button Action Row")
        .accessibilityValue("Button Action Row \(self.title)")
    }
}

#if DEBUG
struct ButtonActionRow_Previews: PreviewProvider {
    static var previews: some View {
        ButtonActionRow(mainIcon: "icon-favorite",
                        title: "myTitle",
                        description: "myDesc myDesc myDesc myDesc myDesc",
                        trailingIcon: .system(name: "star"),
                        tag: Tag.Item(display: .text("text"))
        ).inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
