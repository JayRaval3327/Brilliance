// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension ProductDetailsDisplayable {
    init(from productDetails: ProductsDetailsResult.ProductsDetailsResultProducts) {
        let context: ProductDetailsContext
        switch productDetails {
        case .productDetails(let product):
            context = .product(.init(from: product))
        case .masterDetails(let master):
            context = .master(.init(from: master))
        }
        let actions: () -> ProductDetailsActions = {
            let navigationActions = ProductDetailsDisplayable.getNavigationActions(productDetails: productDetails, context: context)
            let verticalActions = ProductDetailsDisplayable.getVerticalItems(productDetails: productDetails, context: context)
            let horizontalActions = ProductDetailsDisplayable.getHorizontalItems(productDetails: productDetails, context: context)
            return ProductDetailsActions(
                navigationActions: navigationActions,
                pageVerticalActions: verticalActions,
                pageHorizontalActions: horizontalActions)
        }
        self.init(context: context, actions: actions)
    }
}
