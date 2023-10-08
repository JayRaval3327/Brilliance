// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI

/// An enum of a navigation bar button that can be either an action or a menu with actions
public enum NavigationBarAction {
    /// a single action with an icon/text and an optional badge
    /// - Parameter title: The navigation button can be either text, an image, or a loading spinner
    /// - Parameter action: an `ActionType` to be executed
    /// - Parameter isEnabled: a boolean to indicate whether or not the action should be enabled. Defaults to `true`.
    /// - Parameter badge: a string to display in a badge on the top right of the navigation button. Defaults to `nil`.
    case single(title: NavigationButton.Title, action: ActionType, isEnabled: Bool = true, badge: String? = nil)

    /// A navigation bar action that will present a UIMenu when tapped
    /// - Parameter icon: The icon to use for the menu
    /// - Parameter actions: All the actions of the menu
    case menu(icon: NavigationButton.Title, actions: [MenuAction])
}
