//
//  OpportunitiesAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import Foundation
import MaisonKit
import Combine

protocol OpportunitiesAdapter {
    /// Requests the header information for a given client ID
    /// - Parameter clientId: the ID of the client for which the header information is requested
    /// - Returns: a publisher that, on success, will return a result containing either the a `Client360Displayable.Header` or an error.
    func getClientOpportunities(clientId: String) -> AnyPublisher<Result<ClientOpportunitiesDisplayable, ErrorDisplayable>, Error>
    
}
