//
//  OpportunityFormViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Combine
import Biodag
import MaisonKit

final class OpportunityFormViewModel: GenericForm.ViewModel<AnyFormData> {

    private let router: OpportunityFormRouter
    private var clientId : String
    private var opportunityId : String?
    private let onCancel: () -> Void
    
    @Inject private var adapter: OpportunitiesAdapter
    
    private enum Labels {
        static let productSuccessText = MKLocalizedString("Product Added to opportunity", comment: "Text to show when the opportunity was created successfully")
    }
    
    init(router: OpportunityFormRouter,
         onCancel: @escaping () -> Void,
         clientId: String,
         opportunityId: String? = nil) {
        self.router = router
        self.opportunityId = opportunityId
        self.clientId = clientId
        self.onCancel = onCancel
        
        super.init(page: GenericForm.Page(id: "", sections: []), data: CurrentValueSubject(AnyFormData.init(data: [:])), router: router)
        
    }
    
    func didTapClose() {
        self.onCancel()
    }
    
    func presentAddProductScreen() {
        self.router.presentAddProductScreen(opportunityId: opportunityId ?? ""){ didSave in
            if didSave{
                ToastView.show(text: Labels.productSuccessText, style: .success)
            }
        }
    }
    
    func prepareForm(){
        
        adapter.getOpprtunityForm(clientId: self.clientId, opportunityId: opportunityId)
            .mapErrorToResult({ error in
                return .failure(ErrorDisplayable(error))
            })
            .map({ [weak self] result in
                switch result{
                case .success(let response):
                    self?.data.value = response.data
                    self?.rules = response.rules
                    return .found(response.page)
                case .failure(let error):
                    return .failed(error)
                }
            
        }).assign(to: &self.$page)
    }
}
