// 
//  OpportunityDetailsRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-23.
//
import MaisonKit

public protocol OpportunityDetailsRouter: GenericFormRouter {

}

final class DefaultOpportunityDetailsRouter: Router<OpportunityDetailsViewController>, OpportunityDetailsRouter, DefaultGenericFormPresenterRouter {
    
}
