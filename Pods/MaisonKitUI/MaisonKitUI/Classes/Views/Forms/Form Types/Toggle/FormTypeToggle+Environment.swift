// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI

extension EnvironmentValues {
    var toggleStyle: any FormTypeToggleStyle {
        get { self[FormTypeToggleStyleKey.self] }
        set { self[FormTypeToggleStyleKey.self] = newValue }
    }
}

struct FormTypeToggleStyleKey: EnvironmentKey {
    static var defaultValue: any FormTypeToggleStyle = DefaultFormTypeToggleStyle()
}

public extension View {

    /// Sets the style for `FormTypeToggle`s within this view to a toggle style with a
    /// custom appearance and custom interaction behavior.
    ///
    /// Use this modifier to set a specific style for toggle instances
    /// within a view:
    ///
    ///     HStack {
    ///         ... toggles here
    ///     }
    ///     .formTypeToggleStyle(.default)
    ///
    /// - Parameter style: the style to apply to the toggles in this view
    /// - Returns: this view, with the environment modified to include the given style
    func formTypeToggleStyle<S: FormTypeToggleStyle>(_ style: S) -> some View {
        self.environment(\.toggleStyle, style)
    }
}
