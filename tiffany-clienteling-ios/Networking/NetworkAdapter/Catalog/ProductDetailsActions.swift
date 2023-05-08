// Copyright © 2021 LVMH. All rights reserved.

import MaisonKit

extension ProductDetailsDisplayable {
    static func getVerticalItems(productDetails: ProductsDetailsResult.ProductsDetailsResultProducts, context: ProductDetailsContext) -> [ButtonAction] {
        let addToCuratorAction = getAddToCuratorPrimaryAction(productDetails: productDetails)
        let checkStockDetailsAction = getCheckStockDetailsPrimaryAction(productDetails: productDetails)

        return [checkStockDetailsAction, addToCuratorAction].compactMap { $0 }
    }

    static func getHorizontalItems(productDetails: ProductsDetailsResult.ProductsDetailsResultProducts, context: ProductDetailsContext) -> [ContextualAction] {
        let productShareAction = getProductShareSecondaryAction(productDetails: productDetails)
        let similarProductsAction = getSimilarProductsAction(productDetails: productDetails)

        return [productShareAction, similarProductsAction].compactMap { $0 }
    }

    static func getNavigationActions(productDetails: ProductsDetailsResult.ProductsDetailsResultProducts, context: ProductDetailsContext) -> [MenuAction] {
        let productShareAction = getProductShareMenuAction(productDetails: productDetails)
        let payByLinkAction = getPayByLinkAction(productDetails: productDetails)
        let addToCuratorAction = getAddToCuratorMenuAction(productDetails: productDetails)
        let checkStockDetailsAction = getCheckStockDetailsMenuAction(productDetails: productDetails)
        let similarProductsAction = getSimilarProductsMenuAction(productDetails: productDetails)
        let stockAction = getStockDetailsPrivacyModeAction(context: context)

        return [checkStockDetailsAction,
                addToCuratorAction,
                payByLinkAction,
                stockAction,
                productShareAction,
                similarProductsAction].compactMap { $0 }
    }
}

private func getStockDetailsPrivacyModeAction(context: ProductDetailsContext) -> MenuAction? {
    guard case .product = context else { return nil }

    return .stockDetailsPrivacyModeAction()
}

private func getProductShareMenuAction(productDetails: ProductsDetailsResult.ProductsDetailsResultProducts) -> MenuAction? {
    let imagesToShare: [URL] = productDetails.images.compactMap { URL(string: $0) }
    return .productShareMenuAction(productShareData: ProductShareData(productId: productDetails.reference,
                                                                  productImageURLs: imagesToShare))
}

private func getProductShareSecondaryAction(productDetails: ProductsDetailsResult.ProductsDetailsResultProducts) -> ContextualAction? {
    let imagesToShare: [URL] = productDetails.images.compactMap { URL(string: $0) }
    return .secondaryProductShareAction(productShareData: ProductShareData(productId: productDetails.reference,
                                                                           productImageURLs: imagesToShare))
}

private func getPayByLinkAction(productDetails: ProductsDetailsResult.ProductsDetailsResultProducts) -> MenuAction? {
    guard Features.manager.isEnabled(.payByLink, defaultValue: true) else {
        return nil
    }
    return .payByLinkMenuAction(payByLinkData: PayByLinkData(from: productDetails))
}

private func getAddToCuratorMenuAction(productDetails: ProductsDetailsResult.ProductsDetailsResultProducts) -> MenuAction? {
    guard Features.manager.isEnabled(.productCurator) else {
        return nil
    }
    let url = productDetails.images.map { URL(string: $0) }.first ?? nil
    let product = CuratorActionProduct(productReference: productDetails.reference,
                                       productName: productDetails.productName,
                                       imageSource: url.map { .url($0) })
    return .addToCuratorMenuAction(product)
}

private func getAddToCuratorPrimaryAction(productDetails: ProductsDetailsResult.ProductsDetailsResultProducts) -> ButtonAction? {
    guard Features.manager.isEnabled(.productCurator) else {
        return nil
    }

    let url = productDetails.images.map { URL(string: $0) }.first ?? nil

    let product = CuratorActionProduct(productReference: productDetails.reference,
                                       productName: productDetails.productName,
                                       imageSource: url.map { .url($0) })
    return .primaryAddToCuratorAction(product)
}

private func getCheckStockDetailsMenuAction(productDetails: ProductsDetailsResult.ProductsDetailsResultProducts) -> MenuAction {
    return .checkStockDetailsMenuAction(isProduct: productDetails.isProduct)
}

private func getCheckStockDetailsPrimaryAction(productDetails: ProductsDetailsResult.ProductsDetailsResultProducts) -> ButtonAction {
    return .primaryStockDetailsAction(isProduct: productDetails.isProduct)
}

private func getSimilarProductsMenuAction(productDetails: ProductsDetailsResult.ProductsDetailsResultProducts) -> MenuAction? {
    switch productDetails {
    case .productDetails(let product) where product.hasSimilarProducts == true:
        return .findSimilarProductsMenuAction(productId: product.id)
    case .masterDetails(let master) where master.hasSimilarProducts == true:
        return .findSimilarProductsMenuAction(productId: master.id)
    default:
        return nil
    }
}

private func getSimilarProductsAction(productDetails: ProductsDetailsResult.ProductsDetailsResultProducts) -> ContextualAction? {
    switch productDetails {
    case .productDetails(let product) where product.hasSimilarProducts == true:
        return .secondaryFindSimilarProductsAction(productId: product.id)
    case .masterDetails(let master) where master.hasSimilarProducts == true:
        return .secondaryFindSimilarProductsAction(productId: master.id)
    default:
        return nil
    }
}

extension ProductsDetailsResult.ProductsDetailsResultProducts {
    var isProduct: Bool {
        switch self {
        case .masterDetails:
            return false
        case .productDetails:
            return true
        }
    }
}
