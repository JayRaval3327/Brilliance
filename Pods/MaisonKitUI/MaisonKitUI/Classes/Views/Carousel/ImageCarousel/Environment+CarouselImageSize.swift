// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

extension EnvironmentValues {
    var carouselImageSize: CGSize {
        get { self[CarouselImageSizeKey.self] }
        set { self[CarouselImageSizeKey.self] = newValue }
    }
}

struct CarouselImageSizeKey: EnvironmentKey {
    static var defaultValue: CGSize = CGSize.defaultCarouselImageSize
}

public extension Carousel where Content == ImageList {
    /// Sets the size of a carousel image in the environment.
    /// Use this modifier to customise the size of each of the images in the carousel.
    /// - Parameter size: The size to make each of the images in the craousel.
    /// - Returns: A `Carousel` view modified to include the image size given for all images inside of it.
    func carouselImageSize(_ size: CGSize) -> some View {
        self.environment(\.carouselImageSize, size)
    }
}
