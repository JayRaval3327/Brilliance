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

    private let router: OpportunitiyProductsRouter
    private var opportunityID: String
    private let onDone: (Bool) -> Void
    private let onCancel: () -> Void
    
    @Published var isSaving = false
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
        static let productAddFail = MKLocalizedString("opprtunity.product.fail", comment: "Text to show when the product failed to add in the opportunity")
    }
    
    @Inject private var adapter: OpportunitiesAdapter
    
    @Published private(set) var productsTitle = "Products"
    
    private var productTask: Task<Void, Never>?
    
    @Published var alertContext: AlertContext?
    
    init(router: OpportunitiyProductsRouter,
         opportunityID: String,
         onDone: @escaping (Bool) -> Void,
         onCancel: @escaping () -> Void) {
        self.router = router
        self.opportunityID = opportunityID
        self.onCancel = onCancel
        self.onDone = onDone
    }
    
    func didTapClose() {
        self.onCancel()
    }
    
    func presentAddProductScreen() {
        self.router.presentAddProductScreen(opportunityId: opportunityID) { [weak self] product, update in
            if update {
                if case .found(var array) = self?.opportunityProducts {
                    array.replaceOrAppend(element: product!)
                    self?.opportunityProducts = .found(array)
                }
            }
        }
    }
    
    func didSelectProduct(product: ProductOpportunityDisplayable) {
        self.router.pushToProductDetails(productDisplayable: product, opportunityID: opportunityID, onDone: { [weak self] product, update in
            if update, case .found(let list) = self?.opportunityProducts {
                var list = list
                list.replaceOrAppend(element: product!)
                self?.opportunityProducts = .loading(list)
                // TODO: find a better way!
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.01) {
                    self?.opportunityProducts = .found(list)
                }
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
    
    private func deleteProductItem(item product: ProductOpportunityDisplayable) {
        if case .found(var array) = self.opportunityProducts {
            array.removeElement(element: product)
            self.opportunityProducts = .found(array)
        }
    }
    
    @MainActor
    func upsertProducts() async {
        guard let products = self.opportunityProducts.value else {
            return
        }
        
        self.isSaving = true
        do {
            defer {
                self.isSaving = false
            }
            _ = try await self.adapter.upsertProductsToOpportunity(opportunityID: self.opportunityID,
                                                                   products: products.map({
                ProductAddDisplayable(id: $0.id,
                                      sku: $0.sku,
                                      quantity: $0.getQuantity())
                
            })).value
            onDone(true)
        } catch {
            self.isSaving = false
            ToastView.show(text: Labels.productAddFail, style: .error)
        }
    }
    
    deinit {
        self.productTask?.cancel()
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
