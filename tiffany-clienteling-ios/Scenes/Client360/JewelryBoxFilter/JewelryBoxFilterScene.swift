// 
//  JewelryBoxFilterScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-09-22.
//

import MaisonKit

struct JewelryBoxFilterScene: Scene {

    init() {}

    func createViewController() -> JewelryBoxFilterViewController {
        return JewelryBoxFilterViewController()
    }

    func configure(controller: JewelryBoxFilterViewController,
                   using factory: SceneFactory) {
        let router = DefaultJewelryBoxFilterRouter(controller: controller, factory: factory)
        let viewModel = JewelryBoxFilterViewModel(router: router, startDate: nil, endDate: nil)
        controller.viewModel = viewModel
    }
}
