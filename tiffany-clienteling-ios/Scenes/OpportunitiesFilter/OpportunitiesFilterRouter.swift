// 
//  OpportunitiesFilterRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-12-06.
//
import MaisonKit

public protocol OpportunitiesFilterRouter: GenericFormRouter {

}

final class DefaultOpportunitiesFilterRouter: Router<OpportunitiesFilterViewController>, OpportunitiesFilterRouter, DefaultGenericFormPresenterRouter {

}
