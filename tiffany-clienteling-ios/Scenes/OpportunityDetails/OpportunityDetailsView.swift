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
        static let emptyAttributeItemsTitle = MKLocalizedString("opportunity.product.attributes.selection.empty.title",
                                                                comment: "The title to show for empty attribute items in product details attribute selection screen")
        static let emptyAttributeItemsSubtitle = MKLocalizedString("opportunity.product.attributes.selection.empty.subtitle",
                                                                   comment: "The subtitle to show for empty attribute items in product details attribute selection screen")
    }
    
    init(viewModel: OpportunityDetailsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ScrollView{
            GenericForm.FormView(viewModel: viewModel)
            
            StylableGroup("heading") {
                buildProductsListHeader()
                    .padding()
            }
            
            productList
                .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
        }
        .alert(alertContext: self.$viewModel.alertContext)
        .style("background")
    }
    
    var productList: some View {
        ResultStateViewBuilder(result: self.viewModel.opprtunityProducts)
            .setEmptyView{
                AuxiliaryView(viewModel: self.getEmptyAttributeItemsViewModel())
            }
            .setLoadingView { displayable in
                self.buildProductsList(displayable: displayable ?? .loading)
            }
            .buildContent(self.buildProductsList)
            .padding(.top)
    }
    
    @ViewBuilder
    private func buildProductsList(displayable: OpportunityProductsDisplayable) -> some View {
        MKList {
            ForEach(Array(zip(displayable.products.indices, displayable.products)), id: \.1.id) { index, product in
                buildProductItems(product: product, index: index)
            }
        }
    }
    
    @ViewBuilder
    private func buildProductsListHeader() -> some View {
        SectionHeaderView(title: self.getProductsTitle(), utilityViews: {
            TertiaryButton(buttonData: ButtonData(label: Labels.addProductButtonTitle,
                                                  icon: "icon-add",
                                                  action: {
                self.viewModel.presentAddProductScreen()
            }))
        })
    }
    
    @ViewBuilder
    private func buildProductItems(product: OpportunityProduct, index: Int) -> some View {
        
//        Button(action: {
//            self.viewModel.didTapOpportunity(opportunityID: opportunity.id)
//        },
//               label: {
            ProductItemView(product: product)
                .contentShape(Rectangle())
                .frame(maxWidth: .infinity, alignment: .leading)
                .styleAsListRow(includeDivider: true)
                .addSwipeToDelete() {
                    withAnimation {
                        viewModel.didTapDeleteProduct(at: index)
                    }
                }
//        })
    }
    
    private func getEmptyAttributeItemsViewModel() -> AuxiliaryViewModel {
        return AuxiliaryViewModel(imageSource: .styledImage(identifier: "icon-lrg-cart-empty"),
                                  title: Labels.emptyAttributeItemsTitle,
                                  subtitle: Labels.emptyAttributeItemsSubtitle)
    }
    
    private func getProductsTitle() -> String{
        var title = Labels.productTitle
        if let productsCount = viewModel.opprtunityProducts.value?.products.count, productsCount > 0{
            title += "(\(productsCount))"
        }
        return title
    }
}
