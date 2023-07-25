// 
//  OpportunityDetailsViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-23.
//

import Combine
import Biodag
import MaisonKit

final class OpportunityDetailsViewModel: GenericForm.ViewModel<AnyFormData> {
    
    private let router: OpportunityDetailsRouter
    @Published private(set) var opprtunityProducts: ResultState<OpportunityProductsDisplayable, ErrorDisplayable> = .waiting {
        didSet {
            let productsCount = opprtunityProducts.value?.products.count ?? 0
            productsTitle = productsCount > 0 ? "Products (\(productsCount))" : "Products"
            addButtonTitle = productsCount > 0 ? "Edit" : "Add"
        }
    }
    
    @Published var alertContext: AlertContext?
    
    private var clientId: String
    private var opportunityId: String
    private let onDelete: (DeleteResult) -> Void
    
    @Inject private var adapter: OpportunitiesAdapter
    
    private var task: Task<Void, Never>?
    private var productTask: Task<Void, Never>?
    private var productDeleteTask: Task<Void, Never>?
    
    enum DeleteResult {
        case delete(success: Bool)
    }
    
    @Published private(set) var productsTitle = ""
    @Published private(set) var addButtonTitle = "Add"
    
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
    
    init(clientId: String,
         opportunityId: String,
         router: OpportunityDetailsRouter,
         onDelete: @escaping (_ result: DeleteResult) -> Void = { _ in }) {
        self.router = router
        self.opportunityId = opportunityId
        self.clientId = clientId
        self.onDelete = onDelete
        
        super.init(page: GenericForm.Page(id: "", sections: []), data: CurrentValueSubject(AnyFormData.init(data: [:])), isReadOnly: true, router: router)
    }
    
    func presentEditOpportunityForm() {
        self.router.presentEditOpportunityScreen(clientId: self.clientId, opportunityId: self.opportunityId) { [weak self] didSave, opportunityID in
            if didSave {
                ToastView.show(text: Labels.opportunityUpdateSuccessText, style: .success)
                self?.opportunityId = opportunityID
                self?.fetchForm()
            }
        } onDelete: { [weak self] in
            self?.onDelete(.delete(success: true))
        }
    }
    
    func fetchForm() {
        self.fetchDynamicForm()
    }
    
    func fetchProducts() {
        self.fetchOpprtunityProducts()
    }
    
    func presentAddProductScreen() {
        if let productCount = opprtunityProducts.value?.products.count, productCount > 0 {
            self.router.presentOpportunityProducts(opportunityID: opportunityId) {
                self.fetchProducts()
            }
        } else {
            self.router.presentAddProductScreen(opportunityId: opportunityId ) { didSave in
                if didSave {
                    ToastView.show(text: Labels.productAddSuccessText, style: .success)
                    self.fetchProducts()
                }
            }
        }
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
    
    private func fetchDynamicForm() {
        self.task = Task { @MainActor in
            let stream = self.adapter.getOpprtunityForm(clientId: self.clientId, opportunityId: self.opportunityId)
                .mapErrorToResult { .failure(ErrorDisplayable($0)) }
                .values
            self.page = .loading(nil)
            for await result in stream {
                switch result {
                case .success(let displayable):
                    if let page = displayable.structure.pages.first {
                        self.page = .found(.init(id: page.id, sections: page.sections))
                    }
                    self.data.value = displayable.data
                    self.rules = displayable.structure.rules
                case .failure(let error):
                    self.page = .failed(error)
                }
            }
            self.task = nil
        }
    }
    
    private func fetchOpprtunityProducts() {
        self.opprtunityProducts = .loading(self.opprtunityProducts.value)
        self.productTask = Task { @MainActor in
            let stream = self.adapter.fetchOpportunityProducts(opportunityID: self.opportunityId)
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
                try await self.adapter.deleteProduct(opportunityID: self.opportunityId,
                                                                        productID: product.id).value
                self.fetchProducts()
            } catch {
                print(error)
            }
            self.productDeleteTask = nil
        }
    }
    
    deinit {
        self.productTask?.cancel()
        self.task?.cancel()
        self.productDeleteTask?.cancel()
    }
}
