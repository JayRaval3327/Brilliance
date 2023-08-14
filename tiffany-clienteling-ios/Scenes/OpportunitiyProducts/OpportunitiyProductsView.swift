// 
//  OpportunitiyProductsView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import SwiftUI
import MaisonKit
import StylableSwiftUI

struct OpportunitiyProductsView: View {

    @ObservedObject private var viewModel: OpportunitiyProductsViewModel

    init(viewModel: OpportunitiyProductsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ProductList(
            opportunityProducts: self.viewModel.opportunityProducts,
            isEditable: true,
            addButtonIconIdentifier: "icon-add",
            onDelete: viewModel.didTapDeleteProduct(product:),
            onSelectProduct: viewModel.didSelectProduct(product:),
            onPresentAddScreen: viewModel.presentAddProductScreen
        )
        .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
        .alert(alertContext: self.$viewModel.alertContext)
        .style("background")
        .onAppear(perform: self.viewModel.onAppear)
    }
}
