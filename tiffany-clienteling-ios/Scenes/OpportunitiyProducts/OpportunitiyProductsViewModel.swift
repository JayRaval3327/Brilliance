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
    
    @Published private(set) var opprtunityProducts: ResultState<OpportunityProductsDisplayable, ErrorDisplayable> = .waiting {
        didSet {
            let productsCount = opprtunityProducts.value?.products.count ?? 0
            productsTitle = productsCount > 0 ? "Products (\(productsCount))" : "Products"
        }
    }
    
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
    private var productDeleteTask: Task<Void, Never>?
    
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
        self.router.presentAddProductScreen(opportunityId: opportunityID) { didSave in
            if didSave {
                ToastView.show(text: Labels.productAddSuccessText, style: .success)
                self.fetchOpprtunityProducts()
            }
        }
    }
    
    func didSelectProduct(at index: Int) {
        guard let product = self.opprtunityProducts.value?.products[index] else {
            return
        }
        let productDisplayable = ProductOpportunityDisplayable(id: product.id,
                                                               category: product.category,
                                                               department: product.department,
                                                               description: product.description,
                                                               imageURL: product.imageURL,
                                                               quantity: product.quantity,
                                                               sku: product.sku,
                                                               unitPrice: product.unitPrice)
        
        self.router.pushToProductDetails(productDisplayable: productDisplayable, opportunityID: opportunityID)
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
    
    func fetchOpprtunityProducts() {
        self.opprtunityProducts = .loading(self.opprtunityProducts.value)
        self.productTask = Task { @MainActor in
            let stream = self.adapter.fetchOpportunityProducts(opportunityID: self.opportunityID)
                .mapErrorToResult { .failure(ErrorDisplayable($0)) }
                .values
            for await result in stream {
                self.opprtunityProducts = .fromResult(result: result)
            }
            self.productTask = nil
        }
    }
    
    private func deleteProductItem(at index: Int) {
        guard let product = self.opprtunityProducts.value?.products[index] else {
            return
        }
        self.productDeleteTask = Task { @MainActor in
            do {
                defer {
                    ToastView.show(text: Labels.productDeleteFailText, style: .error)
                }
                try await self.adapter.deleteProduct(opportunityID: self.opportunityID,
                                                                        productID: product.id).value
                self.fetchOpprtunityProducts()
            } catch {
                print(error)
            }
            self.productDeleteTask = nil
        }
    }
    
    deinit {
        self.productTask?.cancel()
        self.productDeleteTask?.cancel()
    }
}
