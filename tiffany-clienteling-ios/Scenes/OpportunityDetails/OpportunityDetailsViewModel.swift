// 
//  OpportunityDetailsViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-23.
//

import Combine
import Biodag
import MaisonKit

enum OpportunityFieldID {
    static let clientID = "accountId"
    static let clientName = "accountNameId"
}

final class OpportunityDetailsViewModel: GenericForm.ViewModel<AnyFormData> {
    
    @Published private(set) var opportunityProducts: ResultState<[ProductOpportunityDisplayable], ErrorDisplayable> = .waiting
    
    private let router: OpportunityDetailsRouter
    private var clientId: String?
    private var opportunityId: String
    private let onDelete: (_ success: Bool) -> Void
    private var task: Task<Void, Never>?
    private var productTask: Task<Void, Never>?
    private var productDeleteTask: Task<Void, Never>?
    
    @Inject private var adapter: OpportunitiesAdapter
    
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
    
    init(clientId: String?,
         opportunityId: String,
         router: OpportunityDetailsRouter,
         onDelete: @escaping (_ result: Bool) -> Void = { _ in }) {
        self.router = router
        self.opportunityId = opportunityId
        self.clientId = clientId
        self.onDelete = onDelete
        
        super.init(page: GenericForm.Page(id: "", sections: []), data: CurrentValueSubject(AnyFormData.init(data: [:])), isReadOnly: true, router: router)
    }
    
    func presentEditOpportunityForm() {
        let data = self.page.value.map { page in
            return GenericFormData(page: page, data: self.data.value, rules: self.rules)
        }
        self.router.presentEditOpportunityScreen(clientId: self.clientId,
                                                 opportunityId: self.opportunityId,
                                                 data: data) { [weak self] opportunityID in
            guard let self else { return}
            if let opportunityID {
                ToastView.show(text: Labels.opportunityUpdateSuccessText, style: .success)
                self.opportunityId = opportunityID
                self.fetchForm()
                self.adapter.updateOpportunities(for: self.clientId)
            }
        } onDelete: { [weak self] in
            self?.onDelete(true)
        }
    }
    
    func logViewAnalytics() {
        Analytics.log(OpportunitiyDetailsViewedEvent())
    }
    
    func fetchForm() {
        self.fetchDynamicForm()
    }
    
    func fetchProducts() {
        self.fetchOpprtunityProducts()
    }
    
    func presentAddProductScreen() {
        if let products = opportunityProducts.value, !products.isEmpty {
            self.router.presentOpportunityProducts(opportunityID: self.opportunityId,
                                                   products: products) { [weak self] success in
                guard let self else { return }
                if success {
                    self.reloadAllData()
                }
            }
        } else {
            self.router.presentAddProductScreen(opportunityId: opportunityId ) { [weak self] product in
                guard let self else { return }
                if product != nil {
                    ToastView.show(text: Labels.productAddSuccessText, style: .success)
                    self.reloadAllData()
                }
            }
        }
    }
    
    private func reloadAllData() {
        self.fetchProducts()
        self.fetchForm()
        self.adapter.updateOpportunities(for: self.clientId)
    }
    
    private func fetchDynamicForm() {
        self.task = Task { @MainActor in
            let stream = self.adapter.getOpportunityDetailsForm(opportunityID: self.opportunityId)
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
                    if self.clientId == nil {
                        self.clientId = displayable.data.getData(forKey: OpportunityFieldID.clientID)
                    }
                case .failure(let error):
                    self.page = .failed(error)
                }
            }
            self.task = nil
        }
    }
    
    private func fetchOpprtunityProducts() {
        self.opportunityProducts = .loading(self.opportunityProducts.value)
        self.productTask = Task { @MainActor in
            let stream = self.adapter.fetchOpportunityProducts(for: self.opportunityId)
                .mapErrorToResult { .failure(ErrorDisplayable($0)) }
                .values
            for await result in stream {
                self.opportunityProducts = .fromResult(result: result)
            }
            self.productTask = nil
        }
    }
    
    func viewWillDisappear() {
        self.productTask?.cancel()
        self.task?.cancel()
        self.productDeleteTask?.cancel()
    }
}
