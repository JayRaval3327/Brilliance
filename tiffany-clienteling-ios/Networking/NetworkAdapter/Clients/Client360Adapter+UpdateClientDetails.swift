// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit

extension NetworkAdapter {
    @discardableResult
    func updateClientDetails(for clientID: String) -> AnyPublisher<Result<ClientDetails, ErrorDisplayable>, Never> {
        let publisher = self.networking
            .clientsControllerFindDetailsOne(clientId: clientID)
            .unwrapDefaultSuccessResponse()
            .map { $0.data.result }

        return self.clientDetailsStore.update(objectID: clientID, from: publisher)
    }

    @discardableResult
    func updateClientHeader(for clientID: String) -> AnyPublisher<Result<ClientHeader, ErrorDisplayable>, Never> {
        let publisher = self.networking
            .clientsControllerFindHeaderOne(clientId: clientID)
            .unwrapDefaultSuccessResponse()
            .map { $0.data.result }

        return self.clientHeaderStore.update(objectID: clientID, from: publisher)
    }

    @discardableResult
    func updateClientNotesAndPreferences(for clientID: String) -> AnyPublisher<Result<ClientPreferences, ErrorDisplayable>, Never> {
        let publisher = self.networking
            .preferencesControllerFindPreferencesOne(clientId: clientID)
            .unwrapDefaultSuccessResponse()
            .map { $0.data.result }

        return self.clientNotesAndPreferencesStore.update(objectID: clientID, from: publisher)
    }

    @discardableResult
    func updateClientTimeline(for clientID: String) -> AnyPublisher<Result<ClientTimelineV3, ErrorDisplayable>, Never> {
        let publisher = self.networking
            .clientsControllerFindTimelineOneV3(clientId: clientID)
            .unwrapDefaultSuccessResponse()

        return self.clientTimelineStore.update(objectID: clientID, from: publisher)
    }
    
    @discardableResult
    func updateClientListFormSchema(for userId: String) -> AnyPublisher<Result<ClientListsFormsJSendSuccess, ErrorDisplayable>, Never> {
        let publisher = self.networking
            .clientListsControllerGetIOSForms()
            .unwrapDefaultSuccessResponse()
    
        return self.clientListFormschemeStore.update(objectID: userId, from: publisher)
    }
}
