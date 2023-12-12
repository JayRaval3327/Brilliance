// 
//  OpportunitiesScene.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//
import MaisonKit

struct OpportunitiesScene: Scene {
    
    private let clientId: String?
    
    init(clientId: String? = nil) {
        self.clientId = clientId
    }
    
    func createViewController() -> OpportunitiesViewController {
        return OpportunitiesViewController()
    }
    
    @MainActor
    func configure(controller: OpportunitiesViewController,
                   using factory: SceneFactory) {
        let router = DefaultOpportunitiesRouter(controller: controller, factory: factory)
        controller.viewModel = OpportunitiesViewModel(router: router, clientId: self.clientId)
        let opportunitiesSearchController = factory.createViewController(OpportunitySearchScene())
        let searchController = factory.createSearchController(searchResultsController: opportunitiesSearchController)
        searchController.searchResultsUpdater = opportunitiesSearchController
        controller.searchController = searchController
    }
}
