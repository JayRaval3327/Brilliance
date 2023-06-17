//
//  AddOpportunityViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Combine
import Biodag
import MaisonKit

final class AddOpportunityViewModel: GenericForm.ViewModel<AnyFormData> {

    private let router: AddOpportunityRouter
    private var opportunityId : String?
    private var opportunity : opportunity?
    private let onDone: (_ didSave: Bool) -> Void
    
    @Inject private var adapter: AddOpportunityAdapter
    
    init(router: AddOpportunityRouter,
         onDone: @escaping (_ didSave: Bool) -> Void,
         opportunityId: String?,
         opportunity : opportunity?) {
        self.router = router
        self.opportunityId = opportunityId
        self.opportunity = opportunity
        self.onDone = onDone
        
        super.init(page: GenericForm.Page(id: "", sections: []), data: CurrentValueSubject(AnyFormData.init(data: [:])), router: router)
        
    }
    
    func didTapClose() {
        self.onDone(false)
    }
    
    func presentAddProductScreen(){
        self.router.presentAddProductScreen()
    }
    
    func prepareForm(){
        
        adapter.getOpprtunityForm(opportunityId: opportunityId, opportunity: self.opportunity)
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
