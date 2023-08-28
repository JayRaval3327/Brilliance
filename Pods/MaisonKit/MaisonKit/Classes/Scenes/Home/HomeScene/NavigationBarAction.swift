// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI

/// An enum of a navigation bar button that can be either an action or a menu with actions
public enum NavigationBarAction {
    /// a single action with an icon/text and an optional badge
    /// - Parameter title: The navigation button can be either text, an image, or a loading spinner
    /// - Parameter action: a `MenuAction` to be used.
    /// - Parameter badge: a string to display in a badge on the top right of the navigation button. Defaults to `nil`.
    case single(title: NavigationButton.Title, action: MenuAction, badge: String?)
    /// A menu of MenuActions.
    /// - Parameter icon: The icon identifier of the button
    /// - Parameter actions: All the actions of the menu
    case menu(icon: StylistIdentifier, actions: [MenuAction])
}
