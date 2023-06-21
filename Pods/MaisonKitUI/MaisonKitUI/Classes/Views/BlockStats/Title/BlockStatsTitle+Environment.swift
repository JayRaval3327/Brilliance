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

public extension View {
    /// Set the display of the Title in block stat component.
    /// - Parameter style: the style to apply to the blocks stats Title in this view
    /// - Returns: This view, with the environment modified to include the given style
    func blockStatsTitleStyle<S: BlockStatsTitleStyle>(_ style: S) -> some View {
        self.environment(\.blockStatsTitleStyle, style)
    }
}
