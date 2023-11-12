// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A tappable `Tile` to be displayed in a stacked horizontal list inside a `Carousel` view.
public struct CarouselTile: Identifiable {
    /// The identifier for this tile. Returns the ID of the tile it represents.
    public var id: String { return self.tile.id }
    /// The data for the tile to be displayed. This data is used to create a `Tile` view to display on the `Carousel`.
    public let tile: Tile.Data
    /// Optional. A closure to invoke when the user taps on the tile. Defaults to `nil`,
    public let onTap: (() -> Void)?

    /// Creates a new `CarouselTile` with the given data for a tile and an optional closure.
    /// - Parameters:
    ///   - tile: The data for the tile to be displayed. This data is used to create a `Tile` view to display on the `Carousel`.
    ///   - onTap: Optional. A closure to invoke when the user taps on the tile. Defaults to `nil`,
    public init(tile: Tile.Data, onTap: (() -> Void)? = nil) {
        self.tile = tile
        self.onTap = onTap
    }
}
