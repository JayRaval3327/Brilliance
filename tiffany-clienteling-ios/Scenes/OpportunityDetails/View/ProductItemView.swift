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
    private let product: ProductOpportunityDisplayable
    
    private enum Labels {
        static let sku = MKLocalizedString("opportunities.product.sku", comment: "product details sku title")
        static let quantity = MKLocalizedString("opportunities.product.quantity", comment: "product details quantity title")
    }
    
    init(product: ProductOpportunityDisplayable) {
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
        MaisonKitImage(source: self.getImageSource())
            .aspectRatio(contentMode: .fit)
            .frame(width: 130, height: 130)
            .style("image/background")
            .unredacted()
    }
    
    @ViewBuilder
    private func buildProductInformationSection() -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(verbatim: product.description ?? "Product").style("title")
                .lineLimit(2)
            
            if let category = product.category {
                Text(verbatim: category.uppercased()).style("subtitle")
            }
            
            StylableGroup("info-label") {
                HStack(alignment: .top) {
                    Text(verbatim: "\(Labels.sku):")
                        .style("subtitle")
                    Text(verbatim: product.sku)
                        .style("title")
                }
                HStack(alignment: .top) {
                    Text(verbatim: "\(Labels.quantity):")
                        .style("subtitle")
                    Text(verbatim: "\(product.getQuantity())")
                        .style("title")
                }
            }
            
            Tag(title: product.priceWithCurrency.toString(), padded: true, variant: .highlighted)
                .tagStyle(.primary)
        }
    }
    
    private func getImageSource() -> ImageSource {
        guard let urlString = product.imageURL, let imageURL = URL(string: urlString) else {
            return .disk(name: "list-placeholder")
        }
        return .url(imageURL)
    }
}
