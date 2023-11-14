// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A utility view that presents tappable tiles in a horizontal stack.
public struct TileList: View {

    private let tiles: [CarouselTile]
    @Environment(\.carouselTileSize) private var tileSize

    // Initialiser left internal on purpose, this is a utility view that
    // does not need to be initialised outside of MaisonKitUI.
    internal init(tiles: [CarouselTile]) {
        self.tiles = tiles
    }

    public var body: some View {
        HStack(spacing: 8) {
            ForEach(self.tiles) { tileData in
                if let onTap = tileData.onTap {
                    Button(action: onTap) {
                        self.buildTile(data: tileData.tile)
                    }
                }
                self.buildTile(data: tileData.tile)
            }
        }.padding(.horizontal)
    }

    @ViewBuilder
    private func buildTile(data: Tile.Data) -> some View {
        Tile(data: data)
            .frame(width: self.tileSize.width, height: self.tileSize.height)
    }
}
