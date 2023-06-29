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
    
    private var clientId : String
    private var opportunityId : String
    
    @Inject private var adapter: OpportunitiesAdapter
    
    init(clientId: String,
         opportunityId: String,
         router: OpportunityDetailsRouter) {
        self.router = router
        self.opportunityId = opportunityId
        self.clientId = clientId
        
        super.init(page: GenericForm.Page(id: "", sections: []), data: CurrentValueSubject(AnyFormData.init(data: [:])),isReadOnly: true ,router: router)
    }
    
    func presentEditOpportunityForm() {
        self.router.presentEditOpportunityScreen(clientId: self.clientId, opportunityId: self.opportunityId, onDone: { _ in })
    }
    
//    func prepareForm(){
//        
//        adapter.getOpprtunityDetailsForm(clientId: self.clientId, opportunityId: opportunityId)
//            .mapErrorToResult({ error in
//                return .failure(ErrorDisplayable(error))
//            })
//            .map({ [weak self] result in
//                switch result{
//                case .success(let response):
//                    self?.data.value = response.data
//                    self?.rules = response.rules
//                    return .found(response.page)
//                case .failure(let error):
//                    return .failed(error)
//                }
//            
//        }).assign(to: &self.$page)
//    }
}
