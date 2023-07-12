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
            productList
                .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
        }
        .alert(alertContext: self.$viewModel.alertContext)
        .style("background")
    }
    
    var productList: some View {
        ResultStateViewBuilder(result: self.viewModel.opprtunityProducts)
            .setLoadingView { displayable in
                self.buildProductsList(displayable: displayable ?? .loading)
            }
            .buildContent(self.buildProductsList)
            .padding(.top)
    }
    
    @ViewBuilder
    private func buildProductsList(displayable: OpportunityProductsDisplayable) -> some View {
        MKList {
            StylableGroup("heading") {
                buildProductsListHeader()
                    .padding()
            }

            ForEach(Array(zip(displayable.products.indices, displayable.products)), id: \.1.id) { index, product in
                buildProductItems(product: product, index: index)
            }.onDelete(perform: viewModel.didTapDeleteProduct)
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
    private func buildProductItems(product: OpportunityProduct, index: Int) -> some View {
        ProductItemView(product: product)
            .contentShape(Rectangle())
            .frame(maxWidth: .infinity, alignment: .leading)
            .styleAsListRow(includeDivider: true)
            .addSwipeToDelete() {
                withAnimation {
                    viewModel.didTapDeleteProduct(at: IndexSet(integer: index))
                }
            }
    }
}
