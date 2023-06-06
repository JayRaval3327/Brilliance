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
    /// Requests the header information for a given client ID
    /// - Parameter clientId: the ID of the client for which the header information is requested
    /// - Returns: a publisher that, on success, will return a result containing either the a `Client360Displayable.Header` or an error.
    func addClientOpportunities(clientId: String) -> AnyPublisher<Result<FormOpportunityDisplayable, ErrorDisplayable>, Error>
    
}
