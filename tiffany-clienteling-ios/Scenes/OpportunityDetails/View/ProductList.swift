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
    
    private var opprtunityProducts: ResultState<OpportunityProductsDisplayable, ErrorDisplayable>
    private var productsTitle : String
    private var addButtonTitle : String
    private let onDelete: (Int) -> Void
    private let onSelectProduct: (_ index: Int) -> Void
    private let onPresentAddScreen: () -> Void
    
    private var isEditable: Bool {
        return self.addButtonTitle == "Add"
    }
    
    private enum Labels {
        static let alertDeleteButtonTitle = MKLocalizedString("opprtunity.edit.button.delete", comment: "Title of the delete list button")
        static let productTitle = MKLocalizedString("opprtunity-details.product.title", comment: "")
        static let addProductButtonTitle = MKLocalizedString("opprtunity-details.add.product.button.title", comment: "Title of the add product button")
        static let emptyAttributeItemsTitle = MKLocalizedString("opportunity.product.attributes.selection.empty.title",
                                                                comment: "The title to show for empty attribute items in product details attribute selection screen")
        static let emptyAttributeItemsSubtitle = MKLocalizedString("opportunity.product.attributes.selection.empty.subtitle",
                                                                   comment: "The subtitle to show for empty attribute items in product details attribute selection screen")
    }
    
    init(opprtunityProducts: ResultState<OpportunityProductsDisplayable, ErrorDisplayable>,
         productsTitle : String,
         addButtonTitle : String = "Add",
         onDelete: @escaping (Int) -> Void,
         onSelectProduct: @escaping (_ index: Int) -> Void = {index in },
         onPresentAddScreen: @escaping () -> Void){
        self.opprtunityProducts = opprtunityProducts
        self.productsTitle = productsTitle
        self.onDelete = onDelete
        self.onSelectProduct = onSelectProduct
        self.onPresentAddScreen = onPresentAddScreen
        self.addButtonTitle = addButtonTitle
    }
    
    var body: some View {
        ScrollView{
            StylableGroup("heading") {
                buildProductsListHeader()
                    .padding()
            }
            productList
        }
    }
    
    private var productList: some View {
        ResultStateViewBuilder(result: self.opprtunityProducts)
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
        StylableGroup("heading") {
            SectionHeaderView(title: self.productsTitle, utilityViews: {
                TertiaryButton(buttonData: ButtonData(label: self.addButtonTitle,
                                                      icon: "icon-add",
                                                      action: {
                    self.onPresentAddScreen()
                }))
            })
        }
    }
    
    @ViewBuilder
    private func buildProductItems(product: OpportunityProduct, index: Int) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "client-row", variant: self.isEditable ? "swipe-left" : nil)) {
            Button(action: {
                self.onSelectProduct(index)
            },
                   label: {
                ProductItemView(product: product)
            })
            .buttonStyle(.plain)
            .contentShape(Rectangle())
            .frame(maxWidth: .infinity, alignment: .leading)
            .styleAsListRow(includeDivider: true)
            .addSwipeToDelete(if: self.isEditable) {
                self.onDelete(index)
            }
            .allowsHitTesting(self.isEditable)
        }
    }
    
    private func getEmptyAttributeItemsViewModel() -> AuxiliaryViewModel {
        return AuxiliaryViewModel(imageSource: .styledImage(identifier: "icon-lrg-cart-empty"),
                                  title: Labels.emptyAttributeItemsTitle,
                                  subtitle: Labels.emptyAttributeItemsSubtitle)
    }
}

