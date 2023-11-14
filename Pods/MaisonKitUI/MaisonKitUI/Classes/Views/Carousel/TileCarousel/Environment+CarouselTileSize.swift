// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

extension EnvironmentValues {
    var carouselTileSize: CGSize {
        get { self[CarouselTileSizeKey.self] }
        set { self[CarouselTileSizeKey.self] = newValue }
    }
}

struct CarouselTileSizeKey: EnvironmentKey {
    static var defaultValue: CGSize = CGSize.defaultTileSize
}

public extension Carousel where Content == TileList {
    /// Sets the size of a carousel tile in the environment.
    /// Use this modifier to customise the size of each of the tiles in the carousel.
    /// - Parameter size: The size to make each of the tiles in the carousel.
    /// - Returns: A `Carousel` view modified to include the image size given for all tiles inside of it.
    func carouselTileSize(_ size: CGSize) -> some View {
        self.environment(\.carouselTileSize, size)
    }
}
