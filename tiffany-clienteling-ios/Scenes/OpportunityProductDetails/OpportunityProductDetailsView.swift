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

    var body: some View {
        VStack{
            self.buildProductImageView(source: .url(URL(string: "https://i.postimg.cc/50DTqdPC/Rectangle-20.png")!))
            Group {
                buildProductInformationRow(title: "SKU", value: viewModel.skuProduct.sku)
                    .styleAsListRow(includeDivider: true)
                buildProductInformationRow(title: "Line Description", value: viewModel.skuProduct.description)
                    .styleAsListRow(includeDivider: true)
                buildProductInformationRow(title: "Sales Price", value: "$ 11,700.00")
                    .styleAsListRow(includeDivider: true)
                buildProductInformationRow(title: "Total Price", value: "\(viewModel.skuProduct.price)")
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
                MKStepper(value: $viewModel.quantity, range: 1...Int.max)
                Spacer()
                StylableGroup("info") {
                    Text("Quantity").style("subtitle")
                    Text("\(viewModel.quantity)").style("title")
                }
            }
            .frame(height: 30)
            .padding(10)
            .style("background")
        }
    }
}
