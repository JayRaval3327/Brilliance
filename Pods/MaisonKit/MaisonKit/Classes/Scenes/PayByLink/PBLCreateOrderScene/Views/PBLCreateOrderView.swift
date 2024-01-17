// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct PBLCreateOrderView: View {

    private enum Labels {
        static let orderOptionsSectionTitle = MKLocalizedString("pay-by-link.create-order.order-options.title",
                                                                comment: "The title appears on the order options section on pay by link create order screen")
        static let createOrderButtonTitle = MKLocalizedString("pay-by-link.create-order.doneButton.title",
                                                              comment: "The done button title for creating an order on pay by link create order screen")
        static let createOrderLoadingButtonTitle = MKLocalizedString("pay-by-link.create-order.doneButton.loading.title",
                                                                     comment: "The done button title for creating an order (while loading) on pay by link create order screen")
        static let deliveryFieldTitle = MKLocalizedString("pay-by-link.create-order.delivery-field.title",
                                                          comment: "The title for choosing delivery method field on pay by link create order screen")
        static let deliveryFieldPlaceholder = MKLocalizedString("pay-by-link.create-order.delivery-field.placeholder",
                                                                comment: "The placeholder for choosing delivery method field on pay by link create order screen")
        static let clientFieldTitle = MKLocalizedString("pay-by-link.create-order.client-field.title",
                                                        comment: "The title for choosing a client field on pay by link create order screen")
        static let clientFieldPlaceholder = MKLocalizedString("pay-by-link.create-order.client-field.placeholder",
                                                              comment: "The placeholder for choosing a client field on pay by link create order screen")
    }

    @Environment(\.isModalPresentationStyle) private var isPresentedModally
    @ObservedObject private var viewModel: PBLCreateOrderViewModel

    init(viewModel: PBLCreateOrderViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                EditableOrderProductsView(productData: self.$viewModel.payByLinkData.products,
                                          didTapEditProduct: { product, index in
                    self.viewModel.didTapEditProductDetails(for: product, at: index)
                },
                                          didTapDeleteProduct: { index in
                    self.viewModel.didTapDeleteProduct(at: index)
                })
                self.buildOrderOptions()
            }
            .padding(.horizontal)
        }
        .withFloatingActionView(fabVariant: "single") {
            self.buildDoneButton()
                .padding(.horizontal)
        }
        .padding(.bottom, if: self.isPresentedModally)
        .edgesIgnoringSafeArea(.bottom, if: self.isPresentedModally)
    }

    @ViewBuilder
    private func buildOrderOptions() -> some View {
        FormGroup(title: Labels.orderOptionsSectionTitle) {
            FormField(title: Labels.deliveryFieldTitle,
                      showRequiredIndicator: true,
                      state: self.viewModel.selectedDeliveryMethod == nil ? .placeholder : nil) {
                FormTypePicklist(title: self.viewModel.selectedDeliveryMethod?.title ?? Labels.deliveryFieldPlaceholder,
                                 trailingIcon: .styledImage(identifier: "icon-right"))
                .padding(.horizontal, 10)
                .onPicklistTapped(self.viewModel.presentDeliveryMethods)
            }
            FormField(title: Labels.clientFieldTitle,
                      showRequiredIndicator: true,
                      state: self.viewModel.selectedClient == nil ? .placeholder : nil,
                      showDivider: false) {
                FormTypePicklist(title: self.viewModel.selectedClient?.name ?? Labels.clientFieldPlaceholder,
                                 trailingIcon: .styledImage(identifier: "icon-right"))
                .padding(.horizontal, 10)
                .onPicklistTapped(self.viewModel.presentClientSearch)
            }
        }
        .padding(.bottom)
    }

    @ViewBuilder
    private func buildDoneButton() -> some View {
        Button(title: self.viewModel.orderCreating ? Labels.createOrderLoadingButtonTitle : Labels.createOrderButtonTitle,
               isLoading: self.viewModel.orderCreating,
               expandHorizontally: true,
               action: self.viewModel.didTapCreateOrder)
        .buttonStyle(.primary)
    }
}
