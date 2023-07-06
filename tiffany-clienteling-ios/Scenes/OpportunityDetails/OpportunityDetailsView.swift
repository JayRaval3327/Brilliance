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
    
    private enum Labels {
        static let alertDeleteButtonTitle = MKLocalizedString("opprtunity.edit.button.delete", comment: "Title of the delete list button")
        static let productTitle = MKLocalizedString("opprtunity-details.product.title", comment: "")
        static let addProductButtonTitle = MKLocalizedString("opprtunity-details.add.product.button.title", comment: "Title of the add product button")
    }
    
    init(viewModel: OpportunityDetailsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ScrollView{
            GenericForm.FormView(viewModel: viewModel)
            buildProductsList()
                .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
                .padding()
        }
    }
    
    @ViewBuilder
    private func buildProductsList() -> some View {
        MKList{
            StylableGroup("heading") {
                buildProductsListHeader()
            }
            ProductItemView()
        }
    }
    
    @ViewBuilder
    private func buildProductsListHeader() -> some View {
        SectionHeaderView(title: Labels.productTitle, utilityViews: {
            TertiaryButton(buttonData: ButtonData(label: Labels.addProductButtonTitle,
                                                  icon: "icon-add",
                                                  action: {
                self.viewModel.presentAddProductScreen()
            }))
        })
    }
    
    @ViewBuilder
    private func buildDeleteButton() -> some View {
        AlertButton(buttonData: ButtonData(label: Labels.alertDeleteButtonTitle,
                                           action: self.viewModel.didTapDelete))
        .padding(.horizontal)
        .padding(.vertical, 20)
    }
}
