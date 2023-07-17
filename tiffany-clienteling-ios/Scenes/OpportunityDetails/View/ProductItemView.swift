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
            .frame(width: 130, height: 130)
            .style("image/background")
            .unredacted()
    }
    
    @ViewBuilder
    private func buildProductInformationSection() -> some View {
        
        let productPrice = CurrencyConvertable(fractionalUnitAmount: Int(product.totalPrice),
                                         numberOfFractionalUnitsInMonetaryUnit: 0,
                                               currencyCode: product.currencyIsoCode)
        
        VStack(alignment: .leading, spacing: 10) {
            Text(verbatim: product.description ?? "Product").style("title")
                .lineLimit(2)
            
            if let category = product.category{
                Text(verbatim: category.uppercased()).style("subtitle")
            }
            
            StylableGroup("info-label") {
                HStack(alignment: .top) {
                    Text(verbatim: "SKU:")
                        .style("subtitle")
                    Text(verbatim: product.sku)
                        .style("title")
                }
                HStack(alignment: .top) {
                    Text(verbatim: "Quantity:")
                        .style("subtitle")
                    Text(verbatim: String(format: "%.0f", product.quantity))
                        .style("title")
                }
            }
            
            Tag(title: productPrice.toString(), padded: true, variant: .highlighted)
                .tagStyle(.primary)
        }
    }
}
