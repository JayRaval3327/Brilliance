// 
//  OpportunityProductDetailsView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-22.
//

import SwiftUI
import MaisonKit
import StylableSwiftUI
import MaisonKitUI

struct OpportunityProductDetailsView: View {
    
    @ObservedObject private var viewModel: OpportunityProductDetailsViewModel
    
    init(viewModel: OpportunityProductDetailsViewModel) {
        self.viewModel = viewModel
    }
    
    private enum Labels {
        static let sku = MKLocalizedString("opportunity.product.details.sku.title", comment: "Title For SKU")
        static let lineDescription = MKLocalizedString("opportunity.product.details.line.description.title", comment: "Title For Line description")
        static let salesPrice = MKLocalizedString("opportunity.product.details.sales.price.title", comment: "Title For Sales Price")
        static let totalPrice = MKLocalizedString("opportunity.product.details.total.price.title", comment: "Title For Total Price")
        static let quantityLabel = MKLocalizedString("opportunities.product.quantity", comment: "quantity of items label")
    }
    
    var body: some View {
        VStack {
            self.buildProductImageView(source: self.viewModel.product.getImageSource())
            Group {
                buildProductInformationRow(title: Labels.sku, value: viewModel.product.sku)
                    .styleAsListRow(includeDivider: true)
                buildProductInformationRow(title: Labels.lineDescription, value: viewModel.product.description ?? "")
                    .styleAsListRow(includeDivider: true)
                buildProductInformationRow(title: Labels.salesPrice, value: viewModel.product.priceWithCurrency.toString())
                    .styleAsListRow(includeDivider: true)
                buildProductInformationRow(title: Labels.totalPrice, value: viewModel.totalPriceWithCurrency)
                    .styleAsListRow(includeDivider: true)
            }
            buildQuantityView()
                .padding()
                .clipped()
        }
    }
    
    @ViewBuilder
    private func buildProductImageView(source: ImageSource) -> some View {
        StylableGroup("box-purchase-thumbnail") {
            VStack(alignment: .leading) {
                MaisonKitImage(source: source)
                    .aspectRatio(contentMode: .fit)
                    .asImageBackground()
            }
        }
    }
    
    @ViewBuilder
    private func buildProductInformationRow(title: String, value: String) -> some View {
        StylableGroup("list-row") {
            VStack(alignment: .leading, spacing: 5.0) {
                Text(verbatim: title)
                    .multilineTextAlignment(.leading)
                    .style("body")
                    .minimumScaleFactor(0.8)
                Text(verbatim: value)
                    .multilineTextAlignment(.leading)
                    .style("body")
                    .minimumScaleFactor(0.8)
            }.frame(minHeight: 40)
                .padding(.bottom)
        }
    }
    
    @ViewBuilder
    private func buildQuantityView() -> some View {
        StylableGroup("product[quantity]") {
            HStack {
                MKStepper(value: self.$viewModel.quantity, range: 1...Int.max)
                Spacer()
                StylableGroup("info") {
                    Text.subtitle(Labels.quantityLabel)
                    Text(self.viewModel.quantity, format: .number)
                        .style("title")
                }
            }
            .frame(height: 30)
            .padding(10)
            .style("background")
        }
    }
    
    private func getImageSource() -> ImageSource {
        guard let urlString = viewModel.product.imageURL, let imageURL = URL(string: urlString) else {
            return .disk(name: "list-placeholder")
        }
        return .url(imageURL)
    }
}
