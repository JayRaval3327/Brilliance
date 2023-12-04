// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit

/// An object that creates and stores publishers. Pass this object a publisher that will return a new value for the stored types and the store
/// will find the correct publisher and pass through the new value. The publishers stored do not end.
public final class IdentifiedAdapterStore<StoredType, ID: Hashable> {
    private var storedValue = [ID: PassthroughSubject<Result<StoredType, ErrorDisplayable>, Never>]()
    private var cancellables = Set<AnyCancellable>()

    /// Creates a new `IdentifiedAdapterStore`.
    public init() {
        NotificationCenter.default
            .publisher(for: UIApplication.didReceiveMemoryWarningNotification)
            .merge(with: NotificationCenter.default.publisher(for: .userDidLogoutNotificationName))
                .sink { [weak self] _ in
                    self?.clearAndCancel()
                }.store(in: &self.cancellables)
    }

    /// Takes a publisher to subscribe to and returns a publisher that will update when the new value is received
    /// - Parameters:
    ///   - objectID: the ID of the object. This is used for storing and retrieving the correct publisher.
    ///   - publisher: the publisher to subscribe to whose result will be forwarded onto the stored publisher.
    /// - Returns: A publisher that will return the result of the original publisher, but will not finish.
    public func update<P: Publisher>(objectID: ID, from publisher: P) -> AnyPublisher<Result<StoredType, ErrorDisplayable>, Never>
    where P.Output == StoredType, P.Failure == Error {
        // 1. Retrieve or create a publisher from the store
        let pub = self.retrieveOrCreatePublisher(objectID: objectID)

        // 2. Subscribe to the publisher we got to be able to listen to completion events
        publisher.sink { completion in
            switch completion {
            case .finished:
                break
            case .failure(let error):
                pub.send(.failure(ErrorDisplayable(error)))
            }
        } receiveValue: { value in
            pub.send(.success(value))
        }.store(in: &self.cancellables)

        return pub.eraseToAnyPublisher()
    }

    func retrieveOrCreatePublisher(objectID: ID) -> PassthroughSubject<Result<StoredType, ErrorDisplayable>, Never> {
        if let publisher = self.storedValue[objectID] {
            return publisher
        }
        let newPublisher = PassthroughSubject<Result<StoredType, ErrorDisplayable>, Never>()
        self.storedValue[objectID] = newPublisher
        return newPublisher
    }

    private func clearAndCancel() {
        self.storedValue = [:]
        self.cancellables.forEach { $0.cancel() }
        self.cancellables = []
    }
}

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
            .handleEvents(receiveOutput: { [weak self] header in
                self?.updateClientUnassigned(for: clientID, unassigned: header.unassigned)
            })
        return self.clientHeaderStore.update(objectID: clientID, from: publisher)
    }
    
    @discardableResult
    func updateClientUnassigned(for clientID: String, unassigned: Bool?) -> AnyPublisher<Result<Bool, ErrorDisplayable>, Never> {
        let publisher = Just(unassigned ?? false).setFailureType(to: Error.self)
        return self.clientIsUnassignedStore.update(objectID: clientID, from: publisher)
    }
    
    @discardableResult
    func updateClientListMembers(listID: String,
                                 tabID: String? = nil,
                                 filters: String? = nil,
                                 apiSort: SortKeyValue? = nil,
                                 cursor: String? = nil) -> AnyPublisher<Result<ClientListJSendSuccess, ErrorDisplayable>, Never> {
        let publisher = self.networking.clientListsControllerFindOne(listId: listID,
                                                            filters: filters,
                                                            pageSize: 200,
                                                            cursor: cursor,
                                                            sort: apiSort,
                                                            viewType: nil,
                                                            tabId: tabID,
                                                            pageIndex: nil)
            .unwrapDefaultSuccessResponse()
        return self.clientListStore.update(objectID: listID + (cursor ?? ""), from: publisher)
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
