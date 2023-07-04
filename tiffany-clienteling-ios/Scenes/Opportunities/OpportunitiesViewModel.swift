// 
//  OpportunitiesViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import Combine
import Biodag
import MaisonKit

@MainActor
final class OpportunitiesViewModel: ObservableObject {
    
    @Published private(set) var clientOpportunities: ResultState<ClientOpportunitiesDisplayable, ErrorDisplayable> = .waiting
    
    private let router: OpportunitiesRouter
    private let clientId: String
    @Inject private var adapter: OpportunitiesAdapter
    
    init(router: OpportunitiesRouter,
         clientId: String) {
        self.router = router
        self.clientId = clientId
    }
    
    func presentNewOpportunityForm() {
        self.router.presentCreateNewOpportunityScreen(clientId: clientId){ didSave, opportunityID in
            if didSave{
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
                    self?.router.presentOpportunityDetailsScreen(clientId: self!.clientId, opportunityId: opportunityID)
                }
            }
        }
    }
    
    func fetchOpportunities() async {
        self.clientOpportunities = .loading(self.clientOpportunities.value)
        let stream = self.adapter.fetchClientOpportunities(for: self.clientId)
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .values
        for await result in stream {
            self.clientOpportunities = .fromResult(result: result)
        }
    }
    
    func didTapOpportunity(opportunityId: String) {
        self.router.presentOpportunityDetailsScreen(clientId: clientId, opportunityId: opportunityId)
    }
}
