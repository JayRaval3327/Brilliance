// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension CGSize {
    /// The size of a large tile. If a carousel uses this size it will be wrapped in the subgroup `large`
    /// i.e. `carousel/large`.
    static let largeTileSize: CGSize = CGSize(width: 320, height: 172)
    /// The size of a default tile
    static let defaultTileSize: CGSize = CGSize(width: 130, height: 172)
}
