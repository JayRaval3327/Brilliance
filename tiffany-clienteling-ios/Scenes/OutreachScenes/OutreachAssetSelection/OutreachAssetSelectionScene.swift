// 
//  OutreachAssetSelectionScene.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 22/05/2023.
//
import MaisonKit

struct OutreachAssetSelectionScene: Scene {

    let onDone: ([AssetsItem]) -> Void
    
    func createViewController() -> OutreachAssetSelectionViewController {
        return OutreachAssetSelectionViewController()
    }

    func configure(controller: OutreachAssetSelectionViewController,
                   using factory: SceneFactory) {
        let viewModel = OutreachAssetSelectionViewModel(onDone: self.onDone)
        controller.viewModel = viewModel
    }
}
