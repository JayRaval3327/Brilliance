// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A multi-purpose layout with an image and accessory text below it.
public struct Tile: View {

    private let image: ImageSource
    private let title: String
    private let subtitle: String?
    private let tag: String?

    /// Creates a new `Tile` component
    /// - Parameters:
    ///   - image: The image to show in the background of this tile
    ///   - title: The title shown below the image
    ///   - subtitle: The subtitle shown below the title
    ///   - tag: An optional tag to display on the top leading corner of the image.
    public init(image: ImageSource,
                title: String,
                subtitle: String? = nil,
                tag: String? = nil) {
        self.image = image
        self.title = title
        self.subtitle = subtitle
        self.tag = tag
    }

    public var body: some View {
        StylableGroup("tile") {
            VStack(alignment: .leading, spacing: 0) {
                StylableGroup("image") {
                    MaisonKitImage(source: self.image)
                        .overlay(alignment: .topLeading) {
                            if let tag {
                                Tag(title: tag)
                                    .padding(8)
                            }
                        }
                        .style("background")
                }
                Text.title(self.title)
                if let subtitle {
                    Text.subtitle(subtitle)
                }
            }
        }
    }
}

#if DEBUG
struct Tile_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            Tile(image: .system(name: "heart"),
                 title: "Title",
                 subtitle: "Subtitle",
                 tag: "label")
            .frame(width: 220, height: 172)
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
