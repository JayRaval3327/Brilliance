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

    private let router: OpportunitiyProductsRouter
    private var opportunityID: String
    private let onCancel: () -> Void
    
    @Published private(set) var opportunityProducts: ResultState<[ProductOpportunityDisplayable], ErrorDisplayable> = .waiting // {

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
    }
    
    @Inject private var adapter: OpportunitiesAdapter
    
    @Published private(set) var productsTitle = "Products"
    
    private var productTask: Task<Void, Never>?
    
    @Published var alertContext: AlertContext?
    
    init(router: OpportunitiyProductsRouter,
         opportunityID: String,
         onCancel: @escaping () -> Void) {
        self.router = router
        self.opportunityID = opportunityID
        self.onCancel = onCancel
    }
    
    func didTapClose() {
        self.onCancel()
    }
    
    func presentAddProductScreen() {
        self.router.presentAddProductScreen(opportunityId: opportunityID) { product, update in
            if update {
                ToastView.show(text: Labels.productAddSuccessText, style: .success)
                self.fetchOpportunityProducts()
            }
        }
    }
    
    func didSelectProduct(at index: Int) {
        guard let product = self.opportunityProducts.value?[index] else {
            return
        }
        self.router.pushToProductDetails(productDisplayable: product, opportunityID: opportunityID, onDone: { [weak self] product, update in
            if update{
                if case .found(var array) = self?.opportunityProducts {
                    if array.indices.contains(index) {
                        array[index] = product!
                        self?.opportunityProducts = .found(array)
                    }
                }
            }
        })
    }
    
    func didTapDeleteProduct(at index: Int) {
        let confirmButton = AlertContext.Button(title: Labels.alertProductConfirmationDeleteButtonTitle,
                                                style: .destructive(action: { [weak self] in
            self?.deleteProductItem(at: index)
        }))
        self.alertContext = AlertContext(title: Labels.alertProductConfirmationDeleteTitle,
                                         message: Labels.alertProductConfirmationDeleteMessage,
                                         primaryButton: .cancel(),
                                         secondaryButton: confirmButton)
    }
    
    func fetchOpportunityProducts() {
        self.opportunityProducts = .loading(self.opportunityProducts.value)
        self.productTask = Task { @MainActor in
            let stream = self.adapter.fetchOpportunityProducts(opportunityID: self.opportunityID)
                .mapErrorToResult { .failure(ErrorDisplayable($0)) }
                .values
            for await result in stream {
                self.opportunityProducts = .fromResult(result: result)
            }
            self.productTask = nil
        }
    }
    
    private func deleteProductItem(at index: Int) {
        guard let product = self.opportunityProducts.value?[index] else {
            return
        }
        if case .found(let array) = self.opportunityProducts {
            self.opportunityProducts = .found(array.filter { $0.id != product.id })
        }
    }
    
    deinit {
        self.productTask?.cancel()
    }
}
