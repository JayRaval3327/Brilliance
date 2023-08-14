// 
//  OpportunitiyProductsViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import Combine
import Biodag
import MaisonKit

// TODO: batch saving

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
    
    @Published private(set) var opportunityProducts: ResultState<[ProductOpportunityDisplayable], ErrorDisplayable> = .waiting
    private var products: CurrentValueSubject<[ProductOpportunityDisplayable], Never>
    @Published private(set) var productsTitle = "Products"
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
        self.products = CurrentValueSubject(products)
        self.attachPublisher()
    }
    
    private func attachPublisher() {
        self.products.map { .found($0) }.assign(to: &self.$opportunityProducts)
    }
    
    func didTapClose() {
        self.onCancel()
    }
    
    func presentAddProductScreen() {
        self.opportunityProducts = .loading(self.products.value)
        self.router.presentAddProductScreen(opportunityId: self.opportunityID) { [weak self] in
            self?.onAppear()
        } onDone: { [weak self] product, update in
            if update, let product {
                self?.products.value.replaceOrAppend(element: product)
            }
        }
    }
    
    func didSelectProduct(product: ProductOpportunityDisplayable) {
        self.opportunityProducts = .loading(self.products.value)
        self.router.pushToProductDetails(productDisplayable: product, opportunityID: opportunityID, onDone: { [weak self] product, update in
            if update, let product {
                self?.products.value.replaceOrAppend(element: product)
            }
        })
    }
    
    func onAppear() {
        self.opportunityProducts = .found(self.products.value)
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
        self.products.value.removeElement(element: product)
    }
    
    @MainActor
    func upsertProducts() async {
        self.isSaving = true
        do {
            defer {
                self.isSaving = false
            }
            _ = try await self.adapter.upsertProductsToOpportunity(opportunityID: self.opportunityID,
                                                                   products: self.products.value.map {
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

extension Array where Element: Equatable {
    mutating func removeElement(element: Element) {
        if let index = self.firstIndex(of: element) {
            self.remove(at: index)
        }
    }
    
    mutating func replaceOrAppend(element: Element) {
        if let index = self.firstIndex(of: element) {
            self[index] = element
        } else {
            self.append(element)
        }
    }
}
