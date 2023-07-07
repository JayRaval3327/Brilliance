// 
//  AddProductRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-13.
//
import MaisonKit

public protocol AddProductRouter : BarcodeScannerPresenterRouter {
    func presentScanBarcode(onDone: @escaping (MaisonKit.ProductReference) -> Void)
    func presentProductDetailsScreen(productDisplayable: OpportunityProductDisplayable)
}

final class DefaultAddProductRouter: Router<AddProductViewController>, AddProductRouter {
    
    func presentScanBarcode(onDone: @escaping (MaisonKit.ProductReference) -> Void) {
        let scene = self.factory.retrieveScene(with: BarcodeScannerRouteDescriptor(onCancel: { controller in
            controller.dismiss(animated: true)
        }, onDone: { controller, reference in
            controller.dismiss(animated: true, completion: {
                onDone(reference)
            })
        }))

        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, detents: [.medium(), .large()], animated: true, completion: nil)
    }
    
    func presentProductDetailsScreen(productDisplayable: OpportunityProductDisplayable){
        let scene = OpportunityProductDetailsScene(skuProduct: productDisplayable.product)
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }
}
