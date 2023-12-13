// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A multi-purpose layout with an image and accessory text below it.
public struct Tile: View {

    /// The data used to create a `Tile` view.
    public struct Data: Identifiable {
        public let id: String
        /// The source of the image to display on the `Tile` view
        public let image: ImageSource
        /// The title shown below the image
        public let title: String
        /// Optional. A subtitle to display below the title
        public let subtitle: String?
        /// Optional. A tag to display on the top leading corner of the image.
        public let tag: String?

        public init(id: String = UUID().uuidString, image: ImageSource, title: String, subtitle: String?, tag: String?) {
            self.id = id
            self.image = image
            self.title = title
            self.subtitle = subtitle
            self.tag = tag
        }
    }

    private let data: Tile.Data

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
        self.data = Tile.Data(id: UUID().uuidString, image: image, title: title, subtitle: subtitle, tag: tag)
    }

    /// Creates a new `Tile` compoenent with the given tile data.
    /// - Parameter data: The data to use to populate the `Tile` view
    public init(data: Tile.Data) {
        self.data = data
    }

    public var body: some View {
        StylableGroup("tile") {
            VStack(alignment: .leading, spacing: 0) {
                StylableGroup("image") {
                    MaisonKitImage(source: self.data.image)
                        .overlay(alignment: .topLeading) {
                            if let tag = self.data.tag {
                                Tag(title: tag)
                                    .padding(8)
                            }
                        }
                        .style("background")
                }
                Text.title(self.data.title)
                if let subtitle = self.data.subtitle {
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
