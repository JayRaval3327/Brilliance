// 
//  AddProductScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-13.
//
import MaisonKit

struct AddProductScene: Scene {

    init() {}

    func createViewController() -> AddProductViewController {
        return AddProductViewController()
    }

    func configure(controller: AddProductViewController,
                   using factory: SceneFactory) {
        
        let router = DefaultAddProductRouter(controller: controller, factory: factory)
        let viewModel = AddProductViewModel(router: router)
        controller.viewModel = viewModel
        
        controller.searchController = factory.createSearchController(searchResultsController: nil)
    }
}
