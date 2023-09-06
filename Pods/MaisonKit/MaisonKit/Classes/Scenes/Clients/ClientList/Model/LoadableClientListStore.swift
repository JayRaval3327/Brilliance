// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine

/// A protocol to conform to that handles errors from upstream publishers
/// Allows the implementer to model the status of requests using `ResultState` instead of a basic `Result` type.
public protocol LoadableClientListStoring {

    /// Fetches the client lists, and masks any `Error` in the publisher into the `ResultState`'s `ErrorDisplayable`
    /// - Returns: A publisher that, when resolved, will return a `ResultState` of either `ClientListSection` or an `ErrorDisplayable`.
    /// This return value allows the implementer to control when a loading state is shown for the view
    /// This publisher cannot fail; failures should be mapped to the `ErrorDisplayable` state of the `Result`
    func fetchClientLists() -> AnyPublisher<ResultState<ClientListSections, ErrorDisplayable>, Never>

    /// Delete a client list with the given list ID
    /// - Parameter listId: the list ID to delete.
    /// - Returns: A publisher that, when resolved, will return a `Result` of either `Void` or an `ErrorDisplayable`.
    /// This publisher cannot fail; failures should be mapped to the `ErrorDisplayable` state of the `Result`
    func deleteClientList(listId: ListID) -> AnyPublisher<Result<Void, ErrorDisplayable>, Never>

    // swiftlint:disable function_parameter_count
    /// Fetches the members of a given client list ordered by a given sort order, if available.
    /// - Parameters:
    ///   - clientListId: the ID of the list to fetch members from
    ///   - tabID: the ID of the tab for which we want to load new members. Initially, this may be `nil` as we don't know if there
    ///   will be tabs or not when we request the data. However, after the first load, the tab ID may exist if we are loading the next page in a tab.
    ///   - sectionID: Optional, A section identifier of the list.
    ///   - selectedFilters: selectedFilters description
    ///   - sortBy: an optional order to order the members of the list by
    ///   - cursor: the cursor to use to aid in pagination. When a cursor is passed to the receiver, it should be used to fetch the page starting at that cursor.
    /// - Returns: A publisher that, when resolved, will return a `ResultState` of either `ClientListMemberState` or an `ErrorDisplayable`.
    /// This return value allows the implementer to control when a loading state is shown for the view
    /// This publisher cannot fail; failures should be mapped to the `ErrorDisplayable` state of the `Result`
    @discardableResult
    func fetchClientListMembers(clientListId: ListID,
                                tabID: String?,
                                sectionID: String?,
                                selectedFilters: SelectedFilters?,
                                sortBy: SelectedSortValue?,
                                cursor: String?) -> AnyPublisher<ResultState<ClientListMemberState, ErrorDisplayable>, Never>
    // swiftlint:enable function_parameter_count

    /// Fetches all the members of a given client list ordered by a given sort order, if available.
    /// - Parameters:
    ///   - clientListId: the ID of the list to fetch members from
    /// - Returns: A publisher that, when resolved, will return a `ResultState` of either `ClientListMemberState` or an `ErrorDisplayable`.
    func fetchAllClientListMembers(clientListId: ListID) -> AnyPublisher<ResultState<[ClientMemberDisplayable], ErrorDisplayable>, Never>

    /// Delete a member from a client list.
    /// Note: This operation should only remove the client from the list and not delete the client itself.
    /// - Parameters:
    ///   - listId: The ID of the list we want to delete the member from
    ///   - sectionID: The ID of the section, will exist if it's a non-personal list
    ///   - memberId: the ID of the client. This is not necessarily the "user ID" but most likely a unique identifier for the client in the given list.
    /// - Returns: A publisher that, when resolved, will return a `Result` of either `Void` or an `ErrorDisplayable`.
    /// This publisher cannot fail; failures should be mapped to the `ErrorDisplayable` state of the `Result`
    func deleteClientListMember(listId: ListID, sectionID: String?, memberId: String) -> AnyPublisher<Result<Void, ErrorDisplayable>, Never>

    /// Update or create a client list with the given context. If the listId is also given, the list should be updated.
    /// - Parameters:
    ///   - listId: optional. the list ID to update.
    ///   - sectionID: Optional, A section identifier of the upserted list
    ///   - context: The client list creation/edit context (static or otherwise)
    /// - Returns: a publisher whose output is a `Result` which contains the state of the client list after the upsert, or an error.
    func upsertClientList(listId: ListID?, sectionID: String?, context: ClientListCreationContext) -> ClientListDisplayableResultPublisher

    /// Get the  cration form for a client list. If the listId is also given, the data should be filled as well.
    /// - Parameters:
    ///   - listId: optional. the list ID to get the form from.
    /// - Returns: a publisher whose output is a `Result` which contains a `ClientListFormDisplayable`, or an error.
    func getDynamicClientListFormFields(listId: ListID?) -> AnyPublisher<ResultState<DynamicClientListFormDisplayable, ErrorDisplayable>, Never>
}

public final class LoadableClientListStore: LoadableClientListStoring {

    private let store: ClientListStoring

    public init(store: ClientListStoring = ClientListStore.shared) {
        self.store = store
    }

    public func getDynamicClientListFormFields(listId: ListID?) -> AnyPublisher<ResultState<DynamicClientListFormDisplayable, ErrorDisplayable>, Never> {
        self.store.getDynamicClientListFormFields(listId: listId)
            .catch { Just(.failure(ErrorDisplayable($0))) }
            .map(ResultState.fromResult)
            .eraseToAnyPublisher()
    }

    public func fetchClientLists() -> AnyPublisher<ResultState<ClientListSections, ErrorDisplayable>, Never> {
        // We don't need success, because we're going to
        // listen to the store's values.
        let request = self.store.fetchClientLists()
            .filter { !$0.isSuccess }
            .map { result -> ResultState<ClientListSections, ErrorDisplayable> in
                switch result {
                case .failure(let error):
                    return .failed(error)
                case .success(let section):
                    return .found(section)
                }
            }.catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }

        let storeValue = self.store.clientListsPublisher
            .compactMap { $0 }
            .map { items -> ResultState<ClientListSections, ErrorDisplayable> in
                return .found(items)
            }

        return Just(.loading(nil))
            .merge(with: request, storeValue)
            .eraseToAnyPublisher()
    }

    public func deleteClientList(listId: ListID) -> AnyPublisher<Result<Void, ErrorDisplayable>, Never> {
        return self.store.deleteClientList(listId: listId)
            .catch { error in
                return Just(.failure(ErrorDisplayable(error)))
        }.eraseToAnyPublisher()
    }

    // swiftlint:disable:next function_parameter_count
    public func fetchClientListMembers(clientListId: ListID,
                                       tabID: String?,
                                       sectionID: String?,
                                       selectedFilters: SelectedFilters?,
                                       sortBy: SelectedSortValue?,
                                       cursor: String?) -> AnyPublisher<ResultState<ClientListMemberState, ErrorDisplayable>, Never> {
        let storedValue = self.store.clientListsPublisher
            .compactMap { $0?.getList(id: clientListId) }
            .map { clientList -> ClientListMemberState in
                switch clientList.mode {
                case .classic(let members, _, _):
                    return members == nil ? .partial(clientList.listInfo) : .total(clientList)
                case .tabbed(let tabs):
                    return tabs == nil ? .partial(clientList.listInfo) : .total(clientList)
                }
            }

        let request = self.store.fetchClientListMembers(clientListId: clientListId,
                                                        tabID: tabID,
                                                        sectionID: sectionID,
                                                        selectedFilters: selectedFilters,
                                                        sortBy: sortBy,
                                                        cursor: cursor)
            // We should be able to filter here by `isSuccess` but at the moment
            // when we create an empty list and then retrieve it, it doesn't return a
            // key for "members".
            // .filter { !$0.isSuccess }
            .tryMap { result -> ClientListMemberState in
                switch result {
                case .failure(let error):
                    throw error
                case .success(let clientList):
                    return .total(clientList)
                }
            }.catch { [store] error in
                return store.clientListsPublisher
                    .compactMap { $0?.getList(id: clientListId) }
                    .map { ClientListMemberState.error($0.listInfo, error) }
            }

        let requests = request.merge(with: storedValue)
            .map { state -> ResultState<ClientListMemberState, ErrorDisplayable> in
                return .found(state)
        }

        return Just(.loading(nil))
            .merge(with: requests)
            .eraseToAnyPublisher()
    }

    public func fetchAllClientListMembers(clientListId: ListID) -> AnyPublisher<ResultState<[ClientMemberDisplayable], ErrorDisplayable>, Never> {
        let underlying = self.store.fetchAllClientListMembers(clientListId: clientListId)
            .map { return ResultState.fromResult(result: $0) }
            .catch { error in
                return Just(.failed(ErrorDisplayable(error)))
            }
        return Just(.loading(nil))
            .merge(with: underlying)
            .eraseToAnyPublisher()
    }

    public func deleteClientListMember(listId: ListID, sectionID: String?, memberId: String) -> AnyPublisher<Result<Void, ErrorDisplayable>, Never> {
        return self.store
            .deleteClientListMember(listId: listId, sectionID: sectionID, memberId: memberId)
            .catch { error in
                return Just(.failure(ErrorDisplayable(error)))
        }.eraseToAnyPublisher()
    }

    public func upsertClientList(listId: ListID?, sectionID: String?, context: ClientListCreationContext) -> ClientListDisplayableResultPublisher {
        return self.store.upsertClientList(listId: listId, sectionID: sectionID, context: context)
    }
}

private extension ClientListSections {
    func getList(id: ListID) -> ClientListDisplayable? {
        return (self.allSections.flatMap(\.clientListSectionDisplayable.clientLists) + self.personal.clientLists).first(where: { $0.id == id })
    }
}
