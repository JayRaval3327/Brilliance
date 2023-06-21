//
//  AddOpportunityAdaptProtocol.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Foundation
import MaisonKit
import Combine

protocol OpportunityFormAdapter {
    func getOpprtunityForm(clientId: String) -> AnyPublisher<Result<DynamicOpportunityFormDisplayable, ErrorDisplayable>, Error>
    
    func getOpprtunityEditForm(clientId: String, opportunityId: String) -> AnyPublisher<Result<DynamicOpportunityFormDisplayable, ErrorDisplayable>, Error>
}

