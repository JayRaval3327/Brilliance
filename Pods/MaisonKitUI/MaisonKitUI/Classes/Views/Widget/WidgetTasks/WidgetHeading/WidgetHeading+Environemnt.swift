// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

extension EnvironmentValues {
    var widgetHeadingStyle: any WidgetHeadingStyle {
        get { self[WidgetHeadingStyleKey.self] }
        set { self[WidgetHeadingStyleKey.self] = newValue }
    }
}

struct WidgetHeadingStyleKey: EnvironmentKey {
    static var defaultValue: any WidgetHeadingStyle = DefaultWidgetHeadingStyle()
}

public extension View {

    /// Sets the style for `WidgetHeading`s within this view to a styled view with a
    /// custom appearance and custom interaction behavior.
    ///
    /// Use this modifier to set a specific style for `WidgetHeading` instances within a view:
    ///
    ///     VStack {
    ///         ... `WidgetHeading` here
    ///     }
    ///     .widgetHeadingStyle(.default)
    ///
    /// - Parameter style: the style to apply to the `widgetHeading` in this view
    /// - Returns: this view, with the environment modified to include the given style
    func widgetHeadingStyle<S: WidgetHeadingStyle>(_ style: S) -> some View {
        self.environment(\.widgetHeadingStyle, style)
    }
}
