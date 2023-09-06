// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// Configuration for `FormTypeSelectStyle`
public struct FormTypeSelectStyleConfiguration {

    /// Creates a new `FormTypeSelectStyleConfiguration` used to create the views inside a `FormTypeSelectStyle`.
    /// - Parameters:
    ///   - title: The string to use to as the primary text that will appear on the form type
    ///   - isSelected: Whether or not we should apply the selected state
    ///   - subtitle: Optional. The string to use as a secondary text on the form type. Depending on the style it may be stacked below or next to the title.
    ///   - image: Optional. A view to show more context related to the selection.
    ///   - badge: Optional. A string to show additional information about the selection.
    ///   - tag: Optional. A view used for extra context.
    public init(title: String,
                isSelected: Bool,
                subtitle: String? = nil,
                image: (any View)? = nil,
                badge: String? = nil,
                tag: (any View)? = nil) {
        self.selectIcon = SelectIcon()
        self.title = Title(title: title)
        self.badge = badge.map { TitleBadge(badge: $0) }
        self.subtitle = subtitle.map { Subtitle(subtitle: $0) }
        self.image = image.map { Image(content: $0) }
        self.tag = tag.map { Tag(content: $0) }
    }

    /// The select icon
    public struct SelectIcon: View {
        public var body: some View {
            MaisonKitImage(source: .styledImage(identifier: "icon-select"))
                .frame(width: 20, height: 20)
                .padding(.trailing, 8)
        }
    }

    /// The image content will be an image or a color
    public struct Image: View {
        let content: any View

        public var body: some View {
            StylableGroup("image") {
                content.eraseToAnyView()
                    .frame(width: 30, height: 30)
                    .style("background")
            }
            .padding(.trailing, 8)
        }
    }

    /// The row title with the badge next to it
    public struct Title: View {
        let title: String

        public var body: some View {
            Text.title(self.title)
                .lineLimit(1)
        }
    }

    /// The tag view
    public struct Tag: View {
        let content: any View

        public var body: some View {
            self.content.eraseToAnyView()
                .padding(.leading, 5)
        }
    }

    /// The subtitle view
    public struct Subtitle: View {
        let subtitle: String

        public var body: some View {
            Text.subtitle(self.subtitle)
        }
    }

    /// The badge view
    public struct TitleBadge: View {
        let badge: String

        public var body: some View {
            Badge(value: self.badge)
        }
    }

    /// The select icon
    public let selectIcon: SelectIcon

    /// The image content will be an image or a color
    public let image: Image?

    /// The row title with the badge next to it
    public let title: Title

    /// The tag view
    public let tag: Tag?

    /// The subtitle view
    public var subtitle: Subtitle?

    /// The badge view
    public var badge: TitleBadge?
}
