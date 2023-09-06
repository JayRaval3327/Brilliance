// Copyright © 2020 LVMH. All rights reserved.

import Foundation

/// The displayable options for a product's detail screen.
public struct ProductDetailsDisplayable {

    /// Defines the context the product details scene will be in. In MaisonKit's case this is either a product master or a single product.
    public let context: ProductDetailsContext

    /// A closure that requests actions to be displayed in the details screen. The actions are shown in three different places:
    /// - The trailing navigation bar menu
    /// - A set of primary vertical actions displayed prominently in the view
    /// - A set of secondary horizontal actions displayed under the primary vertical actions
    /// The actions are refreshed when the user performs certain actions. For example setting the visibility of the product stock.
    public let actions: () -> ProductDetailsActions

    /// Creates a new `ProductDetailsDisplayable`
    /// - Parameters:
    ///   - context: the context the product details scene will be in.
    ///   - actions: a set of actions that will be displayed to the user when they attempt to perform an action in the details screen.
    public init(context: ProductDetailsContext,
                actions: @escaping () -> ProductDetailsActions = { ProductDetailsActions() }) {
        self.context = context
        self.actions = actions
    }
}
