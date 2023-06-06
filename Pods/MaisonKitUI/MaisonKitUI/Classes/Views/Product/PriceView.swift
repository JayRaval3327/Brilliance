// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

public struct PriceView: View {

    private let price: String?
    private let salePrice: String?

    /// Creates a new `PriceView` component that handles showing a price and sale price.
    /// Both are optional, and depending on the combination of price and sale price the layout differs and the styles
    /// applied are usually also different.
    /// - Parameters:
    ///   - price: Optional. The usual price of a product.
    ///   - salePrice: Optional. The sale price of a product.
    public init(price: String?, salePrice: String?) {
        self.price = price
        self.salePrice = salePrice
    }

    public var body: some View {
        if price != nil || salePrice != nil {
            HStack(spacing: 5) {
                if let primaryPrice = self.getPrimaryPrice(price: price, salePrice: salePrice) {
                    Tag(title: primaryPrice, padded: true, variant: salePrice == nil ? nil : .highlighted)
                        .tagStyle(.primary)
                }
                if let secondaryPrice = self.getSecondaryPrice(price: price, salePrice: salePrice) {
                    Tag(title: secondaryPrice)
                        .tagStyle(.secondary)
                }
            }
        }
    }

    private func getPrimaryPrice(price: String?, salePrice: String?) -> String? {
        if let salePrice = salePrice {
            return salePrice
        }
        return price
    }

    private func getSecondaryPrice(price: String?, salePrice: String?) -> String? {
        if salePrice == nil {
            return nil
        }
        return price
    }
}

#if DEBUG
struct PriceView_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            PriceView(price: "PRICE", salePrice: "PRICE")
            PriceView(price: nil, salePrice: "PRICE")
            PriceView(price: "PRICE", salePrice: nil)
            PriceView(price: nil, salePrice: nil)
        }
        .frame(width: 300)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
