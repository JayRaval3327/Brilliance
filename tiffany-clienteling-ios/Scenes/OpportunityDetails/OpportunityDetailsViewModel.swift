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
    
    @Inject private var adapter: OpportunitiesAdapter
    
    init(router: OpportunityDetailsRouter) {
        self.router = router
        
        super.init(page: GenericForm.Page(id: "", sections: []), data: CurrentValueSubject(AnyFormData.init(data: [:])), router: router)
    }
}
