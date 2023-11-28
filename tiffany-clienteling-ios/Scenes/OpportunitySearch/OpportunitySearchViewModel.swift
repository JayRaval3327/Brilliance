// 
//  OpportunitySearchViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/11/2023.
//

import Combine

final class OpportunitySearchViewModel: ObservableObject {

    private let router: OpportunitySearchRouter
    @Published var searchText: String?
    
    init(router: OpportunitySearchRouter) {
        self.router = router
    }
}
