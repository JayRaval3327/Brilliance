// 
//  OpportunitiesViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import Combine
import Biodag
import MaisonKit

final class OpportunitiesViewModel: ObservableObject {
    
    @Published private(set) var clientOpportunities: ResultState<ClientOpportunitiesDisplayable, ErrorDisplayable> = .waiting
    
    private let router: OpportunitiesRouter
    private let clientId: String
    @Inject private var adapter: OpportunitiesAdapter
    
    init(router: OpportunitiesRouter, clientId: String) {
        self.router = router
        self.clientId = clientId
    }
    
    func presentNewOpportunityForm() {
        self.router.presentCreateNewOpportunityScreen(opportunityId: clientId)
    }
    
    func getMockOpportunities(){
        self.adapter.getClientOpportunities()
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .map { .fromResult(result: $0) }
            .assign(to: &self.$clientOpportunities)
    }
    
    func didTapOpportunity(_ opportunity: Opportunity) {
        self.router.presentCreateEditOpportunityScreen(opportunityId : clientId , selectedOpportunity: opportunity)
    }
}
