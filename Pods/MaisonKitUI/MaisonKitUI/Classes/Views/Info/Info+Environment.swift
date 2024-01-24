// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

extension EnvironmentValues {
    var infoStyle: any InfoStyle {
        get { self[InfoStyleKey.self] }
        set { self[InfoStyleKey.self] = newValue }
    }
}

struct InfoStyleKey: EnvironmentKey {
    static var defaultValue: any InfoStyle = DefaultInfoStyle()
}

public extension View {

    /// Sets the style for `Info`s within this view to a info style with a
    /// custom appearance and custom interaction behavior.
    ///
    /// Use this modifier to set a specific style for info instances
    /// within a view:
    ///
    ///     HStack {
    ///         ... info here
    ///     }
    ///     .InfoStyle(.default)
    ///
    /// - Parameter style: the style to apply to the info in this view
    /// - Returns: this view, with the environment modified to include the given style
    func infoStyle<S: InfoStyle>(_ style: S) -> some View {
        self.environment(\.infoStyle, style)
    }
}
