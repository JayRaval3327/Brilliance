// 
//  OpportunityDetailsScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-23.
//
import MaisonKit

struct OpportunityDetailsScene: Scene {

    init() {}

    func createViewController() -> OpportunityDetailsViewController {
        return OpportunityDetailsViewController()
    }

    func configure(controller: OpportunityDetailsViewController,
                   using factory: SceneFactory) {
        let router = DefaultOpportunityDetailsRouter(controller: controller, factory: factory)
        let viewModel = OpportunityDetailsViewModel(router: router)
        controller.viewModel = viewModel
    }
}
