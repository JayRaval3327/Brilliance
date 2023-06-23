// 
//  OpportunityDetailsViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-23.
//

import Combine

final class OpportunityDetailsViewModel: ObservableObject {

    private let router: OpportunityDetailsRouter

    init(router: OpportunityDetailsRouter) {
        self.router = router
    }
}