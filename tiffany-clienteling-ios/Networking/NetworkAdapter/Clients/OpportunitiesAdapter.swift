//
//  OpportunitiesAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import Foundation
import MaisonKit
import Combine

extension NetworkAdapter: OpportunitiesAdapter {
    func getClientOpportunities(clientId: String) -> AnyPublisher<Result<ClientOpportunitiesDisplayable, ErrorDisplayable>, Error> {
        return Just(.success(ClientOpportunitiesDisplayable()))
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}
