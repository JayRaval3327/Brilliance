//
//  AddOpportunityAdaptProtocol.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Foundation
import MaisonKit
import Combine

protocol AddOpportunityAdapter {
    func getOpprtunityForm(opportunityId : String?, opportunity : opportunity?) -> AnyPublisher<Result<DynamicOpportunityFormDisplayable, ErrorDisplayable>, Error>
}
