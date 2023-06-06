// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The context options a product details scene supports
public enum ProductDetailsContext {
    /// The context for a "detailed" product. e.g. a product whose properties are all selected (size, color, material... etc)s
    case product(ProductDetailsData)
    /// The context for a "master" product. e.g. a product that has different properties that can be selected.
    case master(ProductMasterDetailsData)

    /// The identifier for this context. If the product is a regular product it will be its `productId` property and if it's a master product it will be it's `id` property.
    public var id: String {
        switch self {
        case .product(let data):
            return data.productId
        case .master(let data):
            return data.id
        }
    }

    var masterId: String? {
        switch self {
        case .product(let data):
            return data.productMasterId
        case .master(let data):
            return data.id
        }
    }

    var title: String {
        switch self {
        case .product(let data):
            return data.title
        case .master(let data):
            return data.title
        }
    }

    var subtitle: String {
        switch self {
        case .product(let data):
            return data.subtitle
        case .master(let data):
            return data.subtitle
        }
    }

    var price: String? {
        switch self {
        case .product(let data):
            return data.price
        case .master(let data):
            return data.price
        }
    }

    var salePrice: String? {
        switch self {
        case .product(let data):
            return data.salePrice
        case .master(let data):
            return data.salePrice
        }
    }

    var informationItems: [ProductInformationItem] {
        switch self {
        case .product(let data):
            return data.informationItems
        case .master(let data):
            return data.informationItems
        }
    }

    var mediaItems: HeroCarouselItems {
        switch self {
        case .product(let data):
            return data.mediaItems
        case .master(let data):
            return data.mediaItems
        }
    }

    var productCodeToCopy: String? {
        switch self {
        case .product(let data):
            return data.productCodeToCopy
        case .master(let masterData):
            return masterData.productCodeToCopy
        }
    }

    var stockInformationType: StockInformationType {
        switch self {
        case .product(let data):
            return data.stockInformationType
        case .master(let data):
            return data.stockInformationType
        }
    }

    var availability: ProductAvailability? {
        switch self {
        case .product(let data):
            return data.availability
        case .master: return nil
        }
    }

    var attributes: ProductAttributes? {
        switch self {
        case .product(let data):
            return data.attributes
        case .master(let data):
            return data.attributes
        }
    }

    /// Returns whether this context is of case `.product` or not.
    public var isProduct: Bool {
        switch self {
        case .product:
            return true
        case .master:
            return false
        }
    }
}
