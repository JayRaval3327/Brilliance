//
//  OpportunityFormRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import MaisonKit

public protocol OpportunityFormRouter: GenericFormRouter {
}

final class DefaultOpportunityFormRouter: Router<OpportunityFormViewController>, OpportunityFormRouter, DefaultGenericFormPresenterRouter {
}
