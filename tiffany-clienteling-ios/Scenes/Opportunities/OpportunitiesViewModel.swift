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

    var opportunities : [opportunity] = []
    
    @Published private(set) var clientOpportunities: ResultState<ClientOpportunitiesDisplayable, ErrorDisplayable> = .waiting
    
    private let router: OpportunitiesRouter
    private let clientId: String
    @Inject private var adapter: OpportunitiesAdapter
    
    init(router: OpportunitiesRouter, clientId: String) {
        self.router = router
        self.clientId = clientId
    }
    
    func presentNewOpportunityForm() {
        
        self.router.presentNewOpportunityScreen(selectedOpportunity: nil) { _ in
        }
        
//        self.router.presentNewOpportunityScreen(onDone: { _ in
//        })
    }
    
    func getMockOpportunities(){
        self.adapter.getClientOpportunities()
            .mapErrorToResult({ error in
                return .failure(ErrorDisplayable(error))
            })
            .map({ [weak self] result in
                switch result{
                case .success(let response):
                    self?.opportunities = response.opportunities
                    return .found(response)
                case .failure(let error):
                    return .failed(error)
                }
        }).assign(to: &self.$clientOpportunities)
    }
    
    func didTapOpportunity(_ opportunity: opportunity) {
        self.router.presentNewOpportunityScreen(selectedOpportunity: opportunity) { _ in
        }
    }
}
