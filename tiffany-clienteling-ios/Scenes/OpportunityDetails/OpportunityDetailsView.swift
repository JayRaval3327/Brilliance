// 
//  OpportunityDetailsView.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-23.
//

import SwiftUI
import MaisonKit
import StylableSwiftUI

struct OpportunityDetailsView: View {

    @ObservedObject private var viewModel: OpportunityDetailsViewModel
        
    init(viewModel: OpportunityDetailsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ScrollView {
            GenericForm.FormView(viewModel: viewModel)
            ProductList(
                opprtunityProducts: self.viewModel.opprtunityProducts,
                addButtonTitle: viewModel.addButtonTitle,
                onDelete: viewModel.didTapDeleteProduct(at:),
                onPresentAddScreen: viewModel.presentAddProductScreen
            )
                .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
        }
        .alert(alertContext: self.$viewModel.alertContext)
        .style("background")
    }
}
