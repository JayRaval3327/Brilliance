//
//  LoadableClientListStoring.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 19/06/2023.
//

import Foundation
import MaisonKit
import Combine

final class LoadableClientListStore: LoadableClientListStoring {

    private let store: ClientListStoring
    private let loadableStore: MaisonKit.LoadableClientListStore
    init(store: ClientListStoring = ClientListStore.shared) {
        self.store = store
        self.loadableStore = MaisonKit.LoadableClientListStore(store: store)
    }
    
    func getDynamicClientListFormFields(listId: ListID?) -> AnyPublisher<ResultState<DynamicClientListFormDisplayable, ErrorDisplayable>, Never> {
        self.loadableStore.getDynamicClientListFormFields(listId: listId)
    }

    func fetchClientLists() -> AnyPublisher<ResultState<ClientListSections, ErrorDisplayable>, Never> {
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

        return Just(.loading(.loadingStateDisplayable))
            .merge(with: request, storeValue)
            .eraseToAnyPublisher()
    }

    func deleteClientList(listId: ListID) -> AnyPublisher<Result<Void, ErrorDisplayable>, Never> {
        self.loadableStore.deleteClientList(listId: listId)
    }

    func fetchClientListMembers(
        clientListId: ListID,
        tabID: String?,
        sectionID: String?,
        selectedFilters: MaisonKit.SelectedFilters?,
        sortBy: SelectedSortValue?,
        cursor: String?
    ) -> AnyPublisher<ResultState<ClientListMemberState, ErrorDisplayable>, Never> {
        self.loadableStore.fetchClientListMembers(
            clientListId: clientListId,
            tabID: tabID,
            sectionID: sectionID,
            selectedFilters: selectedFilters,
            sortBy: sortBy,
            cursor: cursor
        )
    }

    func fetchAllClientListMembers(clientListId: ListID) -> AnyPublisher<ResultState<[ClientMemberDisplayable], ErrorDisplayable>, Never> {
        self.loadableStore.fetchAllClientListMembers(clientListId: clientListId)
    }

    func deleteClientListMember(listId: ListID, sectionID: String?, memberId: String) -> AnyPublisher<Result<Void, ErrorDisplayable>, Never> {
        return self.loadableStore.deleteClientListMember(listId: listId, sectionID: sectionID, memberId: memberId)
    }

    func upsertClientList(listId: ListID?, sectionID: String?, context: ClientListCreationContext) -> ClientListDisplayableResultPublisher {
        return self.store.upsertClientList(listId: listId, sectionID: sectionID, context: context)
    }
}

extension ClientListDisplayable {
    static var featuredListLoadingStateDisplayable: ClientListDisplayable {
        return ClientListDisplayable(id: UUID().uuidString,
                                     listInfo: ClientListDisplayable.ListInfo(title: "Some list title",
                                                                              subtitle: nil,
                                                                              backgroundImage: .url(URL(string: "https://www.example.com")!),
                                                                              variant: nil),
                                     members: nil,
                                     totalNumberOfClients: 300)
    }

    static var personalListLoadingStateDisplayable: ClientListDisplayable {
        return ClientListDisplayable(id: UUID().uuidString,
                                     listInfo: ClientListDisplayable.ListInfo(title: "Some list title",
                                                                              subtitle: nil,
                                                                              backgroundImage: nil,
                                                                              variant: nil),
                                     members: nil,
                                     totalNumberOfClients: 300)
    }
}
