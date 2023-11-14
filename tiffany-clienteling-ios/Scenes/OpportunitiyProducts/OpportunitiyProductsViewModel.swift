// 
//  OpportunitiyProductsViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import Combine
import Biodag
import MaisonKit

final class OpportunitiyProductsViewModel: ObservableObject {
    private enum Labels {
        static let opportunityUpdateSuccessText = MKLocalizedString("opprtunity.update.success", comment: "Text to show when the opportunity was updated successfully")
        static let productAddSuccessText = MKLocalizedString("opprtunity.add.product.success", comment: "Text to show when the product was added successfully")
        
        static let alertProductConfirmationDeleteButtonTitle = MKLocalizedString("opprtunity-details.product.alert.delete-confirmation.title",
                                                                                 comment: "Title for button when deleting a preference")
        static let alertProductConfirmationDeleteTitle = MKLocalizedString("opprtunity-details.product.alert.delete-confirmation.title",
                                                                           comment: "Title for the alert when deleting a preference")
        static let alertProductConfirmationDeleteMessage = MKLocalizedString("opprtunity-details.product.alert.delete-confirmation.message",
                                                                             comment: "Message for the alert when deleting a preference")
        static let productDeleteFailText = MKLocalizedString("opprtunity.delete.product.fail", comment: "Text to show when the product deletion fails")
        static let productAddFail = MKLocalizedString("opprtunity.product.fail", comment: "Text to show when the product failed to add in the opportunity")
    }

    private let router: OpportunitiyProductsRouter
    private var opportunityID: String
    private let onDone: (Bool) -> Void
    private let onCancel: () -> Void
    
    @Published private(set) var products: [ProductOpportunityDisplayable]
    @Published var isSaving = false
    @Published var alertContext: AlertContext?
    
    @Inject private var adapter: OpportunitiesAdapter

    init(router: OpportunitiyProductsRouter,
         opportunityID: String,
         products: [ProductOpportunityDisplayable],
         onDone: @escaping (Bool) -> Void,
         onCancel: @escaping () -> Void) {
        self.router = router
        self.opportunityID = opportunityID
        self.onCancel = onCancel
        self.onDone = onDone
        self.products = products
    }
    
    func didTapClose() {
        self.onCancel()
    }
    
    func logViewAnalytics() {
        Analytics.log(OpportunitiyProductViewedEvent())
    }
    
    func presentAddProductScreen() {
        self.router.presentAddProductScreen(opportunityId: self.opportunityID) { [weak self] product in
            if let product {
                self?.products.replaceOrAppend(element: product, compare: \.sku)
            }
        }
    }
    
    func didSelectProduct(product: ProductOpportunityDisplayable) {
        self.router.pushToProductDetails(productDisplayable: product,
                                         opportunityID: self.opportunityID,
                                         onDone: { [weak self] product in
            if let product {
                self?.products.replaceOrAppend(element: product, compare: \.sku)
            }
        })
    }

    func didTapDeleteProduct(product: ProductOpportunityDisplayable) {
        let confirmButton = AlertContext.Button(title: Labels.alertProductConfirmationDeleteButtonTitle,
                                                style: .destructive(action: { [weak self] in
            self?.deleteProductItem(item: product)
        }))
        self.alertContext = AlertContext(title: Labels.alertProductConfirmationDeleteTitle,
                                         message: Labels.alertProductConfirmationDeleteMessage,
                                         primaryButton: .cancel(),
                                         secondaryButton: confirmButton)
    }

    private func deleteProductItem(item product: ProductOpportunityDisplayable) {
        self.products.removeElement(element: product, compare: \.sku)
    }
    
    @MainActor
    func upsertProducts() async {
        self.isSaving = true
        do {
            defer {
                self.isSaving = false
            }
            _ = try await self.adapter.upsertProductsToOpportunity(opportunityID: self.opportunityID,
                                                                   products: self.products.map {
                ProductAddDisplayable(sku: $0.sku,
                                      quantity: $0.getQuantity())
                
            }).value
            onDone(true)
        } catch {
            self.isSaving = false
            ToastView.show(text: Labels.productAddFail, style: .error)
        }
    }
}

extension Array {
    mutating func removeElement<T: Equatable>(element: Element, compare keyPath: KeyPath<Element, T>) {
        if let index = self.firstIndex(where: { $0[keyPath: keyPath] == element[keyPath: keyPath] }) {
            self.remove(at: index)
        }
    }
    
    mutating func replaceOrAppend<T: Equatable>(element: Element, compare keyPath: KeyPath<Element, T>) {
        if let index = self.firstIndex(where: { $0[keyPath: keyPath] == element[keyPath: keyPath] }) {
            self[index] = element
        } else {
            self.append(element)
        }
    }
}
