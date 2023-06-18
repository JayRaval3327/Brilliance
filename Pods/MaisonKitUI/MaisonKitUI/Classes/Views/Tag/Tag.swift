// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI

/// A tag to show additional information, or additional context to the user.
public struct Tag: View {

    let title: String?
    let icon: ImageSource?
    let padded: Bool
    let variant: TagVariant?

    @Environment(\.tagStyle) private var style

    /// This is used to create either one of the two type of `Tag` UI element.
    public enum Display {
        /// Display a `Tag` composed of an icon.
        case icon(_ source: ImageSource)
        /// Display a `Tag` composed of text.
        case text(_ name: String, _ padded: Bool = false, _ variant: TagVariant? = nil)
    }

    /// Describe a `Tag` UI element.
    public struct Item: Identifiable {
        public let id = UUID()
        /// The display configuration to represent a `Tag`
        public let display: Display

        /// Creates a new Iterable value representing a `Tag`
        /// - Parameter display: Used to choose one of the two configuration available for a `Tag`
        public init(display: Display) {
            /// The display configuration to represent a `Tag`
            self.display = display
        }
    }

    /// Creates a new `Tag`.
    /// - Parameters:
    ///   - title: The title to use in this tag
    ///   - padded: Whether or not this tag will be vertically padded.
    ///   - variant: The variant to use for this `Tag`
    public init(title: String, padded: Bool = false, variant: TagVariant? = nil) {
        self.title = title
        self.icon = nil
        self.padded = padded
        self.variant = variant
    }

    /// Creates a new `Tag`
    /// - Parameter icon: The icon to display in the tag.
    public init(icon: ImageSource) {
        self.title = nil
        self.icon = icon
        self.padded = false
        self.variant = nil
    }

    public var body: some View {
        self.style
            .makeBody(configuration: TagStyleConfiguration(title: self.title.map { TagStyleConfiguration.Title(text: $0) },
                                                           icon: self.icon.map { TagStyleConfiguration.Icon(source: $0) },
                                                           padded: self.padded,
                                                           variant: self.variant))
            .eraseToAnyView()
    }
}

#if DEBUG
struct Tag_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            HStack {
                Tag(title: "Default")
                Tag(title: "Primary").tagStyle(.primary)
                Tag(title: "highlighted", variant: .highlighted)
                Tag(title: "Padded", padded: true)
                Tag(title: "Pad + High", padded: true, variant: .highlighted)
            }
            HStack {
                Tag(title: "Secondary").tagStyle(.secondary)
                Tag(title: "highlighted", variant: .highlighted).tagStyle(.secondary)
                Tag(title: "Padded", padded: true).tagStyle(.secondary)
                Tag(title: "Pad + High", padded: true, variant: .highlighted).tagStyle(.secondary)
            }
            HStack {
                Tag(title: "Tertiary").tagStyle(.tertiary)
                Tag(title: "highlighted", variant: .highlighted).tagStyle(.tertiary)
                Tag(title: "Padded", padded: true).tagStyle(.tertiary)
                Tag(title: "Pad + High", padded: true, variant: .highlighted).tagStyle(.tertiary)
            }
            HStack {
                Tag(title: "Quaternary").tagStyle(.quaternary)
                Tag(title: "highlighted", variant: .highlighted).tagStyle(.quaternary)
                Tag(title: "Padded", padded: true).tagStyle(.quaternary)
                Tag(title: "Pad + High", padded: true, variant: .highlighted).tagStyle(.quaternary)
            }
            HStack {
                Tag(title: "Available", variant: "available")
                    .tagStyle(.status())
                Tag(title: "On Demand", variant: "on-demand")
                    .tagStyle(.status())
                Tag(title: "Out Of Stock", variant: "out-of-stock")
                    .tagStyle(.status())
            }
            HStack {
                Tag(title: "Pink")
                    .tagStyle(.status(indicatorColor: .pink))
                Tag(title: "Variant and color", variant: "out-of-stock")
                    .tagStyle(.status(indicatorColor: .pink))
            }
            HStack {
                Tag(icon: .system(name: "globe.europe.africa")).tagStyle(.primaryIcon)
                    .foregroundColor(.white)
                Tag.mine
            }
        }
        .fixedSize()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
