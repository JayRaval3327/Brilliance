// 
//  OpportunitySearchScene.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/11/2023.
//
import MaisonKit

struct OpportunitySearchScene: Scene {

    init() {}

    func createViewController() -> OpportunitySearchViewController {
        return OpportunitySearchViewController()
    }

    func configure(controller: OpportunitySearchViewController,
                   using factory: SceneFactory) {
        let router = DefaultOpportunitySearchRouter(controller: controller, factory: factory)
        let viewModel = OpportunitySearchViewModel(router: router)
        controller.viewModel = viewModel
    }
}
