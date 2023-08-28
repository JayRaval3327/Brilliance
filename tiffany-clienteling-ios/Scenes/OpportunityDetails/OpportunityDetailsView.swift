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
                opportunityProducts: self.viewModel.opportunityProducts,
                addButtonIconIdentifier: self.getIconIdentifier(),
                onPresentAddScreen: viewModel.presentAddProductScreen
            )
                .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
        }
        .style("background")
    }
    
    private func getIconIdentifier() -> StylistIdentifier {
        if self.viewModel.opportunityProducts.value?.isEmpty == true {
            return "icon-add"
        }
        return "icon-edit"
    }
}
