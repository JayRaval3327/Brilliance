//
//  ProductList.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import SwiftUI
import MaisonKit
import StylableSwiftUI

struct ProductList: View {
    
    private var products: ResultState<[ProductOpportunityDisplayable], ErrorDisplayable>
    private let onDelete: (ProductOpportunityDisplayable) -> Void
    private let onSelectProduct: (_ product: ProductOpportunityDisplayable) -> Void
    private let onPresentAddScreen: () -> Void
    private let addButtonIconIdentifier: StylistIdentifier
    private var isEditable: Bool
    
    private enum Labels {
        static let alertDeleteButtonTitle = MKLocalizedString("opprtunity.edit.button.delete", comment: "Title of the delete list button")
        static let productTitle = MKLocalizedString("opprtunity-details.product.title", comment: "")
        static let addProductButtonTitle = MKLocalizedString("opprtunity-details.add.product.button.title", comment: "Title of the add product button")
        static let editProductButtonTitle = MKLocalizedString("opprtunity-details.edit.product.button.title", comment: "Title of the edit product button")
        static let emptyAttributeItemsTitle = MKLocalizedString("opportunity.product.attributes.selection.empty.title",
                                                                comment: "The title to show for empty attribute items in product details screen")
        static let emptyAttributeItemsSubtitle = MKLocalizedString("opportunity.product.attributes.selection.empty.subtitle",
                                                                   comment: "The subtitle to show for empty attribute items in product details screen")
        static let productsQuantityTitle = MKLocalizedString("opportunity.products.title.quantity", comment: "the quantity of products title")
        static let emptyProductsTitle = MKLocalizedString("opportunity.products.title.empty", comment: "the title to show for empty products")
    }
    
    init(opportunityProducts: ResultState<[ProductOpportunityDisplayable], ErrorDisplayable>,
         isEditable: Bool = false,
         addButtonIconIdentifier: StylistIdentifier = "icon-add",
         onDelete: @escaping (ProductOpportunityDisplayable) -> Void = {_ in },
         onSelectProduct: @escaping (_ product: ProductOpportunityDisplayable) -> Void = {_ in },
         onPresentAddScreen: @escaping () -> Void) {
        self.products = opportunityProducts
        self.isEditable = isEditable
        self.onDelete = onDelete
        self.onSelectProduct = onSelectProduct
        self.onPresentAddScreen = onPresentAddScreen
        self.addButtonIconIdentifier = addButtonIconIdentifier
    }
    
    var body: some View {
        ResultStateViewBuilder(result: self.products)
            .setEmptyView(self.buildEmptyProductsView)
            .setLoadingView { products in
                self.buildProductsList(products: products ?? .loading)
            }
            .buildContent(self.buildProductsList)
    }

    @ViewBuilder
    private func buildEmptyProductsView() -> some View {
        self.buildProductsListHeader(title: Labels.emptyProductsTitle,
                                     addButtonTitle: Labels.addProductButtonTitle)
        AuxiliaryView(viewModel: self.getEmptyAttributeItemsViewModel())
    }
    
    private func buildProductsList(products: [ProductOpportunityDisplayable]) -> some View {
        VStack {
            self.buildProductsListHeader(
                title: String(format: Labels.productsQuantityTitle, products.count),
                addButtonTitle: isEditable ? Labels.addProductButtonTitle : Labels.editProductButtonTitle
            )
            ProductsView(products: products,
                         onDelete: self.onDelete,
                         onSelect: self.onSelectProduct,
                         isEditable: self.isEditable)
        }
    }
    
    @ViewBuilder
    private func buildProductsListHeader(title: String, addButtonTitle: String) -> some View {
        StylableGroup("heading") {
            SectionHeaderView(title: title, utilityViews: {
                TertiaryButton(buttonData: ButtonData(label: addButtonTitle,
                                                      icon: self.addButtonIconIdentifier,
                                                      action: {
                    self.onPresentAddScreen()
                }))
            })
            .padding(.horizontal)
        }
    }
    
    private func getEmptyAttributeItemsViewModel() -> AuxiliaryViewModel {
        return AuxiliaryViewModel.emptyDataModel(title: Labels.emptyAttributeItemsTitle,
                                                 subtitle: Labels.emptyAttributeItemsSubtitle)
    }
}

struct ProductsView: View {

    private let products: [ProductOpportunityDisplayable]
    private let onDelete: ((ProductOpportunityDisplayable) -> Void)
    private let onSelect: (ProductOpportunityDisplayable) -> Void
    private let isEditable: Bool
    
    init(products: [ProductOpportunityDisplayable],
         onDelete: @escaping (ProductOpportunityDisplayable) -> Void,
         onSelect: @escaping (ProductOpportunityDisplayable) -> Void,
         isEditable: Bool) {
        self.products = products
        self.onDelete = onDelete
        self.onSelect = onSelect
        self.isEditable = isEditable
    }
    
    var body: some View {
        MKList {
            ForEach(self.products) { product in
                self.buildProductItem(product: product)
            }
        }
    }
    
    @ViewBuilder
    private func buildProductItem(product: ProductOpportunityDisplayable) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "product", variant: "row")) {
            ProductItemView(product: product)
                .onTapGesture {
                    self.onSelect(product)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .style("background")
                .contentShape(Rectangle())
                .addSwipeToDelete(if: self.isEditable) {
                    self.onDelete(product)
                }
                .allowsHitTesting(self.isEditable)
                .padding(5)

        }
    }
}

struct ProductsView_Preview: PreviewProvider {
    static var previews: some View {
        ProductsView(products: .loading,
                     onDelete: { _ in },
                     onSelect: { _ in },
                     isEditable: false)
        .environmentObject(Stylist.create())
    }
}
