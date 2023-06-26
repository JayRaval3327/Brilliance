// 
//  JewelryBoxScene.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/05/2023.
//
import MaisonKit
struct JewelryBoxScene: Scene {

    let clientID: String

    func createViewController() -> JewelryBoxViewController {
        return JewelryBoxViewController()
    }

    func configure(controller: JewelryBoxViewController,
                   using factory: SceneFactory) {
        let router = DefaultJewelryBoxRouter(controller: controller, factory: factory)
        let viewModel = JewelryBoxViewModel(clientID: self.clientID, router: router)
        controller.viewModel = viewModel
    }
}
