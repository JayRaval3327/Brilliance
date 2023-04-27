// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI

extension EnvironmentValues {
    var picklistStyle: any FormTypePicklistStyle {
        get { self[FormTypePicklistStyleKey.self] }
        set { self[FormTypePicklistStyleKey.self] = newValue }
    }
}

struct FormTypePicklistStyleKey: EnvironmentKey {
    static var defaultValue: any FormTypePicklistStyle = DefaultFormTypePicklistStyle()
}

extension EnvironmentValues {
    var onPicklistTappedHandler: (() -> Void)? {
        get { self[FormTypePicklistNestedStyleKey.self] }
        set { self[FormTypePicklistNestedStyleKey.self] = newValue }
    }
}

struct FormTypePicklistNestedStyleKey: EnvironmentKey {
    static var defaultValue: (() -> Void)?
}

public extension View {

    /// Sets the style for `FormTypePicklist`s within this view to a picklist style with a
    /// custom appearance and custom interaction behavior.
    ///
    /// Use this modifier to set a specific style for picklist instances
    /// within a view:
    ///
    ///     HStack {
    ///         ... picklists here
    ///     }
    ///     .formTypePicklistStyle(.default)
    ///
    /// - Parameter style: the style to apply to the picklists in this view
    /// - Returns: this view, with the environment modified to include the given style
    func formTypePicklistStyle<S: FormTypePicklistStyle>(_ style: S) -> some View {
        self.environment(\.picklistStyle, style)
    }

    /// Sets the tap handler for a picklist.
    /// By default, this environment variable is `nil` which causes the picklist to show a menu-like handler.
    /// If you want to handle the tapping behaviour yourself, use this handler to be notified of when the picklist is tapped.
    /// - Parameter handler: a closure to invoke when the picklist is tapped
    /// - Returns: this view, with the environment modified to include the given tap handler.
    func onPicklistTapped(_ handler: (() -> Void)? ) -> some View {
        self.environment(\.onPicklistTappedHandler, handler)
    }
}
