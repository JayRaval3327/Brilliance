//
//  SceneFactory+CreateSearchController.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-19.
//

import Foundation
import StylableSwiftUI
import MaisonKit


extension SceneFactory {
    
    private var sceneDelegate: SceneDelegate? {
        UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate
    }
    
    func createSearchController(searchResultsController: UIViewController?) -> MKSearchController {
        let createdStylist = sceneDelegate?.getCreatedStylist()
        
        return MKSearchController(searchResultsController: searchResultsController,
                                  stylist: createdStylist ?? Stylist(),
                                  styleContainer: UIKitStyleContainer.create(with: createdStylist ?? Stylist()))
    }
    
}

