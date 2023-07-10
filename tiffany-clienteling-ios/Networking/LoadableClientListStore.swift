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
        return Just(.loading(.loadingStateDisplayable))
            .merge(with: self.loadableStore.fetchClientLists().dropFirst())
            .eraseToAnyPublisher()
    }

    func deleteClientList(listId: ListID) -> AnyPublisher<Result<Void, ErrorDisplayable>, Never> {
        self.loadableStore.deleteClientList(listId: listId)
    }

    // swiftlint:disable:next function_parameter_count
    func fetchClientListMembers(
        clientListId: ListID,
        tabID: String?,
        sectionID: String?,
        selectedFilters: MaisonKit.SelectedFilters?,
        sortBy: SelectedSortValue?,
        cursor: String?
    ) -> AnyPublisher<ResultState<ClientListMemberState, ErrorDisplayable>, Never> {
        self.loadableStore.fetchClientListMembers(clientListId: clientListId,
                                                  tabID: tabID,
                                                  sectionID: sectionID,
                                                  selectedFilters: selectedFilters,
                                                  sortBy: sortBy,
                                                  cursor: cursor)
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
