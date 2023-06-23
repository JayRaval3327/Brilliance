// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

extension EnvironmentValues {
    var blockStatsStyle: any BlockStatsStyle {
        get { self[BlockStatsStyleKey.self] }
        set { self[BlockStatsStyleKey.self] = newValue }
    }
}

struct BlockStatsStyleKey: EnvironmentKey {
    static var defaultValue: any BlockStatsStyle = OneColumnBlockStatsStyle()
}

public extension View {
    func blockStatsStyle<S: BlockStatsStyle>(_ style: S) -> some View {
        self.environment(\.blockStatsStyle, style)
    }
}
