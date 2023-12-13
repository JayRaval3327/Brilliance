// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

public extension Carousel where Content == TileList, Header == CarouselHeading {
    /// Creates a carousel with a title, accessory views and an array of tiles for content.
    /// - Parameters:
    ///   - title: The string to show inside a `Heading` component for the title in this view
    ///   - accessory: The view to show inside the `Heading` component as the accessory views
    ///   - content: An array of `CarouselTile` objects that will be used to create views for the carousel's entries.
    init<Accessory: View>(title: String, @ViewBuilder accessory: () -> Accessory, content: [CarouselTile]) {
        self.init(header: {
            CarouselHeading(title: title, accessory: accessory)
        }, content: {
            TileList(tiles: content)
        })
    }

    /// Creates a carousel with an optional title and an array of tiles for content.
    /// - Parameters:
    ///   - title: Optional. The string to show inside a `Heading` component for the title in this view.
    ///   If this value is not provided, no `Heading` will be displayed on the carousel.
    ///   - content: An array of `CarouselTile` objects that will be used to create views for the carousel's entries.
    init(title: String, content: [CarouselTile]) {
        self.init(header: {
            CarouselHeading(title: title)
        }, content: {
            TileList(tiles: content)
        })
    }
}

public extension Carousel where Content == TileList, Header == Never {
    /// Creates a carousel with an optional title and an array of tiles for content.
    /// - Parameters:
    ///   - content: An array of `CarouselTile` objects that will be used to create views for the carousel's entries.
    init(content: [CarouselTile]) {
        self.init(content: {
            TileList(tiles: content)
        })
    }
}
