// 
//  MyOpportunitiesScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-08-07.
//

import MaisonKit

struct MyOpportunitiesScene: Scene {

    init() {}

    func createViewController() -> MyOpportunitiesViewController {
        return MyOpportunitiesViewController()
    }

    func configure(controller: MyOpportunitiesViewController,
                   using factory: SceneFactory) {
        let router = DefaultMyOpportunitiesRouter(controller: controller, factory: factory)
        let viewModel = MyOpportunitiesViewModel(router: router)
        controller.viewModel = viewModel
    }
}
