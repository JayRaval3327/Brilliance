// 
//  JewelryBoxScene.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/05/2023.
//
import MaisonKit
struct JewelryBoxScene: Scene {

    let clientId: String

    func createViewController() -> JewelryBoxViewController {
        return JewelryBoxViewController()
    }

    func configure(controller: JewelryBoxViewController,
                   using factory: SceneFactory) {
        let viewModel = JewelryBoxViewModel()
        controller.viewModel = viewModel
    }
}
