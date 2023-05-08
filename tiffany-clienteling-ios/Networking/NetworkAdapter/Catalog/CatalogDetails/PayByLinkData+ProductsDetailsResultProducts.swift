// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension PayByLinkData {
    private enum Labels {
        static let deliveryStandard = MKLocalizedString("pay-by-link.delivery-method.options.standard",
                                                        comment: "The title for standard delivery in pay by link")
        static let deliveryExpress = MKLocalizedString("pay-by-link.delivery-method.options.express",
                                                       comment: "The title for express delivery in pay by link")
        static let deliveryPickup = MKLocalizedString("pay-by-link.delivery-method.options.pickup",
                                                      comment: "The title for pick up delivery in pay by link")
    }

    init(from product: ProductsDetailsResult.ProductsDetailsResultProducts) {
        self.init(from: [product])
    }

    init(from products: [ProductsDetailsResult.ProductsDetailsResultProducts]) {
        let pblProducts: [PayByLinkData.ProductDetails] = products.map { product in
            switch product {
            case .productDetails(let productDetails):
                return PayByLinkData.ProductDetails(
                    id: productDetails.id,
                    productMasterId: productDetails.masterId,
                    name: productDetails.name,
                    image: productDetails.images.first.flatMap { URL(string: $0) }.map { .url($0) } ?? .styledImage(identifier: "logo"),
                    category: productDetails.category.name,
                    attributes: productDetails.attributeValues.map { ProductAttributes(from: $0) } ?? ProductAttributes(attributes: []),
                    quantity: 1,
                    price: nil
                )
            case .masterDetails(let masterDetails):
                return PayByLinkData.ProductDetails(
                    id: masterDetails.id,
                    productMasterId: masterDetails.id,
                    name: masterDetails.name,
                    image: masterDetails.images.first.flatMap { URL(string: $0) }.map { .url($0) } ?? .styledImage(identifier: "logo"),
                    category: masterDetails.category.name,
                    attributes: masterDetails.attributeValues.map { ProductAttributes(from: $0) } ?? ProductAttributes(attributes: []),
                    quantity: 1,
                    price: nil
                )
            }
        }
        let deliveryMethods = DeliveryMethods(
            availableMethods: [
                SelectionListItem(id: DeliveryType.standard.rawValue, title: Labels.deliveryStandard),
                SelectionListItem(id: DeliveryType.express.rawValue, title: Labels.deliveryExpress),
                SelectionListItem(id: DeliveryType.pickup.rawValue, title: Labels.deliveryPickup)
            ],
            selectedMethod: SelectionListItem(id: "standard", title: Labels.deliveryStandard))
        self.init(products: pblProducts, deliveryMethods: deliveryMethods)
    }
}
