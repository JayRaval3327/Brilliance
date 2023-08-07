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
    
    private var opprtunityProducts: ResultState<[ProductOpportunityDisplayable], ErrorDisplayable>
    private let onDelete: (ProductOpportunityDisplayable) -> Void
    private let onSelectProduct: (_ product: ProductOpportunityDisplayable) -> Void
    private let onPresentAddScreen: () -> Void
    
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
    
    init(opprtunityProducts: ResultState<[ProductOpportunityDisplayable], ErrorDisplayable>,
         isEditable: Bool = false,
         onDelete: @escaping (ProductOpportunityDisplayable) -> Void,
         onSelectProduct: @escaping (_ product: ProductOpportunityDisplayable) -> Void = {_ in },
         onPresentAddScreen: @escaping () -> Void) {
        self.opprtunityProducts = opprtunityProducts
        self.isEditable = isEditable
        self.onDelete = onDelete
        self.onSelectProduct = onSelectProduct
        self.onPresentAddScreen = onPresentAddScreen
    }
    
    var body: some View {
        ScrollView {
            productList
        }
    }
    
    private var productList: some View {
        ResultStateViewBuilder(result: self.opprtunityProducts)
            .setEmptyView {
                self.buildProductsListHeader(title: Labels.emptyProductsTitle, addButtonTitle: Labels.addProductButtonTitle)
                AuxiliaryView(viewModel: self.getEmptyAttributeItemsViewModel())
            }
            .setLoadingView { products in
                self.buildProductsList(products: products ?? .loading)
            }
            .buildContent(self.buildProductsList)
    }

    @ViewBuilder
    private func buildProductsList(products: [ProductOpportunityDisplayable]) -> some View {
        self.buildProductsListHeader(title: String(format: Labels.productsQuantityTitle, products.count), addButtonTitle: isEditable ? Labels.addProductButtonTitle : Labels.editProductButtonTitle)
        MKList {
            ForEach(Array(zip(products.indices, products)), id: \.1.id) { index, product in
                buildProductItems(product: product, index: index)
            }
        }
    }
    
    @ViewBuilder
    private func buildProductsListHeader(title: String, addButtonTitle: String) -> some View {
        StylableGroup("heading") {
            SectionHeaderView(title: title, utilityViews: {
                TertiaryButton(buttonData: ButtonData(label: addButtonTitle,
                                                      icon: isEditable ? "icon-add" : "icon-edit",
                                                      action: {
                    self.onPresentAddScreen()
                }))
            })
            .padding(.horizontal)
        }
    }
    
    @ViewBuilder
    private func buildProductItems(product: ProductOpportunityDisplayable, index: Int) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "product[row]", variant: "swipe-left")) {
            Button(action: {
                self.onSelectProduct(product)
            },
                   label: {
                ProductItemView(product: product)
                    .style("background")
            })
            .buttonStyle(.plain)
            .contentShape(Rectangle())
            .frame(maxWidth: .infinity, alignment: .leading)
            .styleAsListRow(includeDivider: true)
            .addSwipeToDelete() {
                self.onDelete(product)
            }
        }
    }
    
    private func getEmptyAttributeItemsViewModel() -> AuxiliaryViewModel {
        return AuxiliaryViewModel(imageSource: .styledImage(identifier: "icon-lrg-cart-empty"),
                                  title: Labels.emptyAttributeItemsTitle,
                                  subtitle: Labels.emptyAttributeItemsSubtitle)
    }
}
