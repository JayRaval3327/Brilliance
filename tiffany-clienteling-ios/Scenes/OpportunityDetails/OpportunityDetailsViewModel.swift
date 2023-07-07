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
     
    @Published var alertContext: AlertContext?
    
    private var clientId : String
    private var opportunityId : String
    
    @Inject private var adapter: OpportunitiesAdapter
    
    private var task: Task<Void, Never>?
    
    private enum Labels {
        static let opportunityUpdateSuccessText = MKLocalizedString("opprtunity.update.success", comment: "Text to show when the opportunity was updated successfully")
        static let productAddSuccessText = MKLocalizedString("opprtunity.add.product.success", comment: "Text to show when the product was added successfully")
        
    }
    
    init(clientId: String,
         opportunityId: String,
         router: OpportunityDetailsRouter) {
        self.router = router
        self.opportunityId = opportunityId
        self.clientId = clientId
        
        super.init(page: GenericForm.Page(id: "", sections: []), data: CurrentValueSubject(AnyFormData.init(data: [:])),isReadOnly: true ,router: router)
    }
    
    func presentEditOpportunityForm() {
        self.router.presentEditOpportunityScreen(clientId: self.clientId, opportunityId: self.opportunityId){ [weak self] didSave, opportunityID in
            if didSave{
                ToastView.show(text: Labels.opportunityUpdateSuccessText, style: .success)
                self?.opportunityId = opportunityID
                self?.fetchForm()
            }
        }
    }
    
    func fetchForm(){
        self.task = Task {
            await self.fetchDynamicForm()
            task = nil
        }
    }
    
    func presentAddProductScreen() {
        self.router.presentAddProductScreen(opportunityId: opportunityId ){ didSave in
            if didSave{
                ToastView.show(text: Labels.productAddSuccessText, style: .success)
                self.fetchForm()
            }
        }
    }
    
    func didTapDelete() {
//        let secondaryButton = AlertContext.Button(
//            title: La bels.alertConfirmationDeleteButtonTitle,
//            style: .destructive { [weak self] in self?.deleteClientPreference() }
//        )
//        self.alertContext = AlertContext(
//            title: Labels.alertConfirmationDeleteTitle,
//            message: Labels.alertConfirmationDeleteMessage,
//            secondaryButton: secondaryButton
//        )
    }
    
    @MainActor
    private func fetchDynamicForm() async {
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
    }
}
