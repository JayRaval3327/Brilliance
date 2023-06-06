//
//  AddOpportunityRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import MaisonKit

public protocol AddOpportunityRouter: GenericFormRouter {
    func presentAddOpportunityScreen()
}

final class DefaultAddOpportunityRouter: Router<AddOpportunityViewController>, AddOpportunityRouter {
    func presentActionScene(factory: @escaping (MaisonKit.OnDoneClosure) -> MaisonKit.RouteDescriptor, preferredPresentationStyle: MaisonKit.PresentationStyle?) {
        
    }
    
    func presentActionScene(factory: @escaping (MaisonKit.OnDoneClosure) -> MaisonKit.AnyScene, preferredPresentationStyle: MaisonKit.PresentationStyle?) {
    }
    
    
    func presentAddOpportunityScreen() {
        let scene = EmptyScene()
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
