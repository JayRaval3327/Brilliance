// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

extension EnvironmentValues {
    var blockStatsTitleStyle: any BlockStatsTitleStyle {
        get { self[BlockStatsTitleStyleKey.self] }
        set { self[BlockStatsTitleStyleKey.self] = newValue }
    }
}

struct BlockStatsTitleStyleKey: EnvironmentKey {
    static var defaultValue: any BlockStatsTitleStyle = HorizontalBlockStatsTitleStyle()
}

extension View {
    func blockStatsTitleStyle<S: BlockStatsTitleStyle>(_ style: S) -> some View {
        self.environment(\.blockStatsTitleStyle, style)
    }
}
