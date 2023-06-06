// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A set of actions that will be displayed to the user when they attempt to perform an action in the details page.
public struct ProductDetailsActions {
    /// The set of actions that will be displayed to the user when they attempt to perform an action from the menu in the details page navigation bar
    public let navigationActions: [MenuAction]
    /// The set of actions that will be displayed to the user in the primary actions page vertical layout
    public let pageVerticalActions: [ButtonAction]
    /// The set of actions that will be displayed to the user in the secondary actions page horizontal layout
    public let pageHorizontalActions: [ContextualAction]

    /// Creates a new `ProductDetailsActions`
    /// - Parameters:
    ///   - navigationActions: The set of actions that will be displayed to the user when they attempt to perform an action from the menu in the details page navigation bar
    ///   - pageVerticalActions: The set of actions that will be displayed to the user in the primary actions page vertical layout
    ///   - pageHorizontalActions: The set of actions that will be displayed to the user in the secondary actions page horizontal layout
    public init(navigationActions: [MenuAction] = [],
                pageVerticalActions: [ButtonAction] = [],
                pageHorizontalActions: [ContextualAction] = []) {
        self.navigationActions = navigationActions
        self.pageVerticalActions = pageVerticalActions
        self.pageHorizontalActions = pageHorizontalActions
    }
}
