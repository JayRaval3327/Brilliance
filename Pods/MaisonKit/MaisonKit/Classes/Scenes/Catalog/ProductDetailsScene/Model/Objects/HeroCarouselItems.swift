// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The data for the hero carousel images in the product details screen
public struct HeroCarouselItems {

    /// The hero image index; presented above the rest of the carousel.
    /// Usually this image will be the same as the first image in the `carouselItems`
    public let heroImageIndex: Int

    /// The array of images to display in the carousel.
    /// Usually the first image will be the same as the `heroImage`
    public let carouselItems: [MediaType]

    /// Creates a new `HeroCarouselItems` object.
    /// - Parameters:
    ///   - heroImageIndex: The index of the image to show above the carousel as default.
    ///   - carouselItems: The list of carousel images.
    public init(heroImageIndex: Int, carouselItems: [MediaType]) {
        self.heroImageIndex = heroImageIndex
        self.carouselItems = carouselItems
    }
}
