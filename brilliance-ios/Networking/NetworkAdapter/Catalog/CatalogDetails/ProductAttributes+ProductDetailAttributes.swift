// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import MaisonKit
import MaisonKitUI

extension ProductAttributes {

    private enum Constants {
        static let numberOfCharactersToMakeNestedList = 8
    }

    init(from productMaster: MasterDetails) {
        if let attributeValues = productMaster.attributeValues {
            self.init(from: attributeValues)
        } else {
            self.init(attributes: [])
        }
    }

    init(from attributeValues: AttributeValues) {
        let selectedAttributes: SelectedProductAttributes = attributeValues.reduce(SelectedProductAttributes()) { partialResult, attributeValue in
            var res = partialResult
            res[attributeValue.name] = ProductAttributes.AttributeValue(from: attributeValue)
            return res
        }

        // The logic for our example is:
        // *CORE implementation*
        //   - Size: in-line
        //   - Colour (hex-code): in-line
        //   - Colour (name): nested
        //   - Other attributes: nested
        //  Additional rules
        //   - Default (for unknown attributes) should be nested
        //   - If number of attribute options are over a configurable threshold, the attribute should be shown as nested
        let attributes = attributeValues.map { value in
            let row: ProductAttributeRow = {
                if value.name == "size" && value.allOptionTitlesAreShorter(than: Constants.numberOfCharactersToMakeNestedList) {
                    return .carousel(items: value.items.map { ProductAttributeCarouselItem($0) }, isShownInCollapsedMode: value.shouldDisplayInStockView)
                }
                if value.name == "color" && value.isFirstItemHexCode && value.allOptionTitlesAreShorter(than: Constants.numberOfCharactersToMakeNestedList) {
                    return .carousel(items: value.items.map { ProductAttributeCarouselItem($0) }, isShownInCollapsedMode: value.shouldDisplayInStockView)
                } else {
                    return .nestedList(items: value.items.map {
                        ProductAttributeItem(id: $0.identifier, title: $0.title, availability: ProductAvailability($0.availability))
                    }, isShownInCollapsedMode: value.shouldDisplayInStockView)
                }
            }()

            return ProductAttributes.Attribute(id: value.name,
                                               title: MKLocalizedString(value.translationKey, comment: "The attribute display value"),
                                               row: row)
        }
        self.init(attributes: attributes,
                  selectedAttributes: selectedAttributes)
    }
}

extension AttributeValue {
    func allOptionTitlesAreShorter(than numberOfCharacters: Int) -> Bool {
        return self.items.allSatisfy { item in
            item.title.count < numberOfCharacters
        }
    }
}

extension AttributeValue {
    var isFirstItemHexCode: Bool {
        switch self.items.first {
        case .attributeValueItemHexColor:
            return true
        default:
            return false
        }
    }
}

extension ProductAttributes.AttributeValue {
    init?(from attributeValue: AttributeValue) {
        let vals = attributeValue.items.compactMap { valueItem -> ProductAttributes.AttributeValue? in
            guard valueItem.isSelected else { return nil }
            switch valueItem {
            case .attributeValueItemHexColor(let hex):
                return ProductAttributes.AttributeValue(id: hex.name, title: hex.name)
            case .attributeValueItemImageUrl(let image):
                return ProductAttributes.AttributeValue(id: image.name, title: image.name)
            case .attributeValueItemStringValue(let value):
                return ProductAttributes.AttributeValue(id: value.name, title: value.value)
            }
        }
        guard let first = vals.first else { return nil }
        self = first
    }
}

private extension AttributeValueItem {
    var isSelected: Bool {
        switch self {
        case .attributeValueItemHexColor(let attributeValueItemHexColor):
            return attributeValueItemHexColor.isSelected
        case .attributeValueItemImageUrl(let attributeValueItemImageUrl):
            return attributeValueItemImageUrl.isSelected
        case .attributeValueItemStringValue(let attributeValueItemStringValue):
            return attributeValueItemStringValue.isSelected
        }
    }

    var identifier: String {
        switch self {
        case .attributeValueItemHexColor(let attributeValueItemHexColor):
            return attributeValueItemHexColor.name
        case .attributeValueItemImageUrl(let attributeValueItemImageUrl):
            return attributeValueItemImageUrl.name
        case .attributeValueItemStringValue(let attributeValueItemStringValue):
            return attributeValueItemStringValue.name
        }
    }

    var title: String {
        switch self {
        case .attributeValueItemHexColor(let attributeValueItemHexColor):
            return attributeValueItemHexColor.name
        case .attributeValueItemImageUrl(let attributeValueItemImageUrl):
            return attributeValueItemImageUrl.name
        case .attributeValueItemStringValue(let attributeValueItemStringValue):
            return attributeValueItemStringValue.value
        }
    }

    var availability: ProductAvailabilityTag {
        switch self {
        case .attributeValueItemHexColor(let attributeValueItemHexColor):
            return attributeValueItemHexColor.availability
        case .attributeValueItemImageUrl(let attributeValueItemImageUrl):
            return attributeValueItemImageUrl.availability
        case .attributeValueItemStringValue(let attributeValueItemStringValue):
            return attributeValueItemStringValue.availability
        }
    }
}

extension ProductAttributeCarouselItem {
    init(_ attributeValueItem: AttributeValueItem) {
        switch attributeValueItem {
        case .attributeValueItemStringValue(let string):
            self = ProductAttributeCarouselItem(id: string.name,
                                                title: string.value,
                                                availabilityIndicatorContent: .color(Color(hex: string.availability.colorHexValue)))
        case .attributeValueItemImageUrl(let imageURL):
            self = ProductAttributeCarouselItem(id: imageURL.name,
                                                image: .url(imageURL.value),
                                                title: imageURL.value.absoluteString,
                                                availabilityIndicatorContent: .color(Color(hex: imageURL.availability.colorHexValue)))
        case .attributeValueItemHexColor(let hex):
            self = ProductAttributeCarouselItem(id: hex.name,
                                                color: Color(hex: hex.value),
                                                title: hex.value,
                                                availabilityIndicatorContent: .color(Color(hex: hex.availability.colorHexValue)))
        }
    }
}
