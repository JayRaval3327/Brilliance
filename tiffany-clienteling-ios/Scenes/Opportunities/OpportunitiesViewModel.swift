// 
//  OpportunitiesViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import Combine
import Biodag

final class OpportunitiesViewModel: ObservableObject {

    private let router: OpportunitiesRouter
    private let clientId: String
    @Inject private var adapter: OpportunitiesAdapter
    
    init(router: OpportunitiesRouter, clientId: String) {
        self.router = router
        self.clientId = clientId
    }
    
    func presentNewOpportunityForm() {
        self.router.presentNewOpportunityScreen(onDone: { _ in
        })
    }
}
