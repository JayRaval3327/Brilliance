//
//  ProductItemView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-05.
//

import SwiftUI
import StylableSwiftUI
import MaisonKit
import MaisonKitUI

struct ProductItemView: View {
    private let product: OpportunityProduct
    
    init(product: OpportunityProduct) {
        self.product = product
    }
    
    var body: some View {
        StylableGroup("product[row]") {
            HStack(alignment: .top, spacing: 15) {
                buildImageAndStockSection()
                buildProductInformationSection()
            }.padding([.bottom, .top])
        }
    }
    
    @ViewBuilder
    private func buildImageAndStockSection() -> some View {
        MaisonKitImage(source: .url(URL(string: product.imageURL ?? "https://i.postimg.cc/50DTqdPC/Rectangle-20.png")!))
            .aspectRatio(contentMode: .fit)
            .frame(width: 110, height: 110)
            .style("image/background")
            .unredacted()
    }
    
    @ViewBuilder
    private func buildProductInformationSection() -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(verbatim: product.description ?? "Product").style("title")
                .lineLimit(1)

            Text(verbatim: "NECKLACES").style("subtitle")
            
            HStack(alignment: .top) {
                Text(verbatim: "SKU:")
                    .style("subtitle")
                Text(verbatim: product.sku)
                    .style("title")
            }
            
            buildPricingSection(price: "", salePrice: "\(product.totalPrice)")
        }
    }
    
    @ViewBuilder
    func buildPricingSection(price: String?, salePrice: String?) -> some View {
        if price == nil, salePrice == nil {
            EmptyView()
        } else {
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
