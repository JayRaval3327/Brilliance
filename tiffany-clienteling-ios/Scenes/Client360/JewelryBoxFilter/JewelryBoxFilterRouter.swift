// 
//  JewelryBoxFilterRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-09-22.
//

import MaisonKit

public protocol JewelryBoxFilterRouter: GenericFormRouter {

}

final class DefaultJewelryBoxFilterRouter: Router<JewelryBoxFilterViewController>, JewelryBoxFilterRouter, DefaultGenericFormPresenterRouter {

}
