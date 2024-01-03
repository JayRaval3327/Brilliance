//
//  OfflineInteractionAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 02/01/2024.
//

import Foundation
import MaisonKit
import Combine

protocol OfflineInteractionAdapter {
    func getAvailableAdvisors() -> AnyPublisher<Result<FieldOptions<SelectedAvatar>, ErrorDisplayable>, Error>
    func getAvailableReasons() -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error>
    func getChannels(clientID: String) -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error>
}

extension NetworkAdapter: OfflineInteractionAdapter {
    func getAvailableReasons() -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error> {
        return self.getReasons().mapToResultViewModel { result in
            let reasons = try result.get().reasons.dropFirst()
            return FieldOptions(options: Array(reasons))
        }
    }

    func getAvailableAdvisors() -> AnyPublisher<Result<FieldOptions<SelectedAvatar>, ErrorDisplayable>, Error> {
        self.networking.usersControllerFindAdvisors()
            .mapError { ErrorDisplayable($0) }
            .mapToResultViewModel { response in
                return FieldOptions(options: response.data.result.advisors.map { SelectedAvatar(id: $0.id, name: $0.name, imageURL: nil) })
            }
    }
    
    func getChannels(clientID: String) -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error> {
        return self.networking.clientsControllerFindOutreachOne(clientId: clientID, channels: [])
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { response in
                return .init(options: response.data.result.channels.map { .init(id: $0.type.rawValue, title: $0.type.rawValue )})
            }
    }
}
