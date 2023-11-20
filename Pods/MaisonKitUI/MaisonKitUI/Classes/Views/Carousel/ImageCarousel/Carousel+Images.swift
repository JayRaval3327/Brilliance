// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

public extension Carousel where Header == CarouselHeading, Content == ImageList {
    /// Creates a carousel with a title, accessory views and an array of images for content.
    /// - Parameters:
    ///   - title: The string to show inside a `Heading` component for the title in this view
    ///   - accessory: The view to show inside the `Heading` component as the accessory views
    ///   - content: An array of `CarouselImage` objects that will be used to create views for the carousel's entries.
    init<Accessory: View>(title: String, @ViewBuilder accessory: () -> Accessory, content: [CarouselImage]) {
        self.init(header: {
            CarouselHeading(title: title, accessory: accessory)
        }, content: {
            ImageList(images: content)
        })
    }

    /// Creates a carousel with a title and an array of images for content.
    /// - Parameters:
    ///   - title: The string to show inside a `Heading` component for the title in this view
    ///   - content: An array of `CarouselImage` objects that will be used to create views for the carousel's entries.
    init(title: String, content: [CarouselImage]) {
        self.init(header: {
            CarouselHeading(title: title)
        }, content: {
            ImageList(images: content)
        })
    }
}

public extension Carousel where Content == ImageList, Header == Never {
    /// Creates a carousel with an array of images for content.
    /// - Parameters:
    ///   - content: An array of `CarouselImage` objects that will be used to create views for the carousel's entries.
    init(content: [CarouselImage]) {
        self.init(content: {
            ImageList(images: content)
        })
    }
}
