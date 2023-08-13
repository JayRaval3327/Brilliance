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
    
    private enum Labels {
        static let alertDeleteButtonTitle = MKLocalizedString("opprtunity.edit.button.delete", comment: "Title of the delete list button")
        static let productTitle = MKLocalizedString("opprtunity-details.product.title", comment: "")
        static let addProductButtonTitle = MKLocalizedString("opprtunity-details.add.product.button.title", comment: "Title of the add product button")
        static let emptyAttributeItemsTitle = MKLocalizedString("opportunity.product.attributes.selection.empty.title",
                                                                comment: "The title to show for empty attribute items in product details attribute selection screen")
        static let emptyAttributeItemsSubtitle = MKLocalizedString("opportunity.product.attributes.selection.empty.subtitle",
                                                                   comment: "The subtitle to show for empty attribute items in product details attribute selection screen")
    }
    
    var body: some View {
        ProductList(
            opprtunityProducts: .found(self.viewModel.opportunityProducts),
            isEditable: true,
            addButtonIconIdentifier: "icon-add",
            onDelete: viewModel.didTapDeleteProduct(product:),
            onSelectProduct: viewModel.didSelectProduct(product:),
            onPresentAddScreen: viewModel.presentAddProductScreen
        )
        .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
        .alert(alertContext: self.$viewModel.alertContext)
        .style("background")
    }
}
