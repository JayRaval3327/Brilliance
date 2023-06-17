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
    func getClientOpportunities() -> AnyPublisher<Result<ClientOpportunitiesDisplayable, ErrorDisplayable>, Error>
}
