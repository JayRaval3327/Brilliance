// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import MaisonKitUI

extension NetworkAdapter: ClientListAdapter {
    
    func upsertClientList(listId: String?, listName: String, listMemberIds: [String]) -> MaisonKit.ClientListDisplayableResultPublisher {
        Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }
    
    func upsertClientList(listId: String?, sectionID: String?, context: ClientListCreationContext) -> ClientListDisplayableResultPublisher {
        let createListInterface = {
            let listLevel = sectionID.map { ListLevel(rawValue: $0)! } ?? .personal
            switch context {
            case .static(let listName, let listMembersIds):
                return CreateClientList(listlevel: listLevel,
                                        memberIds: listMembersIds,
                                        name: listName)
            case .dynamic(let data):
                let listName: String = data.listName
                var data = data.data
                data.removeValue(forKey: "listName")
                return CreateClientList(criteria: ResourceFieldChange.createChanges(from: data, removeIfEmpty: true),
                                        listlevel: listLevel,
                                        name: listName)
            }
        }()
        return self.upsertClientList(listId: listId, createListInterface: createListInterface)
    }
    
    func upsertClientList(listId: String?, createListInterface: CreateClientList) -> ClientListDisplayableResultPublisher {
        self.clientListStatusTask?.cancel()
        let isDynamicList = createListInterface.criteria != nil
        if let listId = listId {
            return self.networking.clientListsControllerPut(listId: listId, body: createListInterface)
                .flatMap { [networking] _ in
                    // Refresh the whole list
                    return networking.clientListsControllerFindOne(listId: listId,
                                                                   filters: nil,
                                                                   pageSize: nil,
                                                                   cursor: nil,
                                                                   sort: nil,
                                                                   viewType: nil,
                                                                   tabId: nil,
                                                                   pageIndex: nil)
                }
                .unwrapDefaultSuccessResponse()
                .handleEvents(receiveOutput: { [weak self] _ in
                    guard isDynamicList else { return }
                    self?.observeListStatus(listID: listId)
                })
                .mapToResultViewModel { list in
                    return ClientListDisplayable(list.data.result)
                }
            }

        return self.networking.clientListsControllerCreate(body: createListInterface)
            .unwrapDefaultSuccessResponse()
            .flatMap { [networking] list in
                return networking.clientListsControllerFindOne(listId: list.data.result.id,
                                                               filters: nil,
                                                               pageSize: nil,
                                                               cursor: nil,
                                                               sort: nil,
                                                               viewType: nil,
                                                               tabId: nil,
                                                               pageIndex: nil)
                .unwrapDefaultSuccessResponse()
            }
            .handleEvents(receiveOutput: { [weak self] response in
                guard isDynamicList else { return }
                let list = response.data.result.items
                self?.observeListStatus(listID: list.id)
            })
            .mapToResultViewModel { list in
                return ClientListDisplayable(list.data.result)
            }
    }

    func getClientListMembers(listID: String, tabID: String?, filters: MaisonKit.SelectedFilters?, sortBy: SelectedSortValue?, cursor: String?) -> ClientListDisplayableResultPublisher {
        self.clientListStatusTask?.cancel()
        let apiSort: SortKeyValue? = sortBy.map { return SortKeyValue(string: $0) }
        let apiFilters = filters?.first?.value.joined(separator: ",")
        let publisher = self.updateClientListMembers(listID: listID,
                                                     tabID: tabID,
                                                     filters: apiFilters,
                                                     apiSort: apiSort,
                                                     cursor: cursor)
        .tryMap { result in
            switch result {
            case .success(let success):
                return success
            case .failure(let failure):
                throw failure
            }
        }
        return publisher
            .handleEvents(receiveOutput: { [weak self] response in
                let list = response.data.result.items
                if let status = list.status, status != .generated {
                    self?.observeListStatus(listID: listID)
                }
            })
            .mapToResultViewModel { response in
                return ClientListDisplayable(response.data.result)
            }
    }

    func observeListStatus(listID: ListID) {
        self.clientListStatusTask?.cancel()
        self.clientListStatusTask = Task { [weak self] in
            let status = try? await self?.fetchListStatus(listID: listID)
            if let status, status != .generated {
                try? await Task.sleep(for: .seconds(3))
                if Task.isCancelled { return }
                self?.observeListStatus(listID: listID)
            } else {
                if Task.isCancelled { return }
                self?.updateClientListMembers(listID: listID)
            }
        }
    }

    func fetchListStatus(listID: ListID) async throws -> ListStatus {
        try await self.networking.clientListsControllerGetClientlistStatus(listId: listID)
            .unwrapDefaultSuccessResponse()
            .getAsync()
            .status
    }

    func getAllClientListMembers(listID: String) -> AnyPublisher<Result<[ClientMemberDisplayable], ErrorDisplayable>, Error> {
        // TODO: Create a better way to fetch all clients in a list
        return self.networking.clientListsControllerFindOne(listId: listID,
                                                            filters: nil,
                                                            pageSize: 500,
                                                            cursor: nil,
                                                            sort: nil,
                                                            viewType: nil,
                                                            tabId: nil,
                                                            pageIndex: nil)
        .unwrapDefaultSuccessResponse()
        .map(\.data.result.items.members)
        .mapToResultViewModel { members in
            return members?.map { ClientMemberDisplayable(from: $0) } ?? []
        }
    }

    func getClientLists() -> AnyPublisher<Result<ClientListSections, ErrorDisplayable>, Error> {
        self.networking.clientListsControllerFindAll()
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { client in
                return ClientListSections(from: client.data.result)
        }
    }

    func deleteClientList(listId: String) -> VoidResultPublisher {
        self.networking.clientListsControllerDelete(listId: listId)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { _ in }
    }

    func deleteClientListMember(memberId: String) -> VoidResultPublisher {
        self.networking.clientListsMembersControllerDelete(memberId: memberId)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { _ in }
    }
    
    func getDynamicClientListFormFields(listId: ListID?) -> AnyPublisher<Result<DynamicClientListFormDisplayable, ErrorDisplayable>, Error> {
        let request = {
            if let listId {
                return networking.clientListsControllerGetFormClientlist(clientlistId: listId)
                    .unwrapDefaultSuccessResponse()
                    .eraseToAnyPublisher()
            }

            return updateClientListFormSchema(for: MaisonKitUser.currentLoggedInUser?.id ?? "")
                .tryMap { result in
                    switch result {
                    case .success(let success):
                        return success
                    case .failure(let failure):
                        throw failure
                    }
                }
                .eraseToAnyPublisher()
                
        }()
        
        return request.mapToResultViewModel { DynamicClientListFormDisplayable(response: $0) }
    }
}

// MARK: - Client List
extension ClientMemberDisplayable {
    init(from iClientListMember: ClientListMember) {
        var actions: [MenuAction] = []
        if iClientListMember.contactable ?? true {
            actions.append(.outreachMenuAction(clientId: iClientListMember.clientId))
        }
        if iClientListMember.unassigned == .unassigned {
            actions.append(.addToAddressBook(clientID: iClientListMember.clientId))
        }
        let memberId = iClientListMember.clientListMemberId
        let clientId = iClientListMember.clientId
        let client = MemberRowDisplayable(id: clientId, from: iClientListMember)
        self.init(listMemberID: memberId ?? clientId, client: client, quickActions: actions)
    }
}

extension ClientListSections {
    init(from result: ClientListsResult) {
        let clientListSections = result.clientLists.filter { $0.listLevel != .personal}.map { section in
            let sectionID = section.listLevel.rawValue
            let clientListSection = ClientListSectionDisplayable(id: sectionID,
                                                                 title: MKLocalizedString(section.translationListLevel.rawValue, comment: ""),
                                                                 actions: section.isEditable ? [.createStaticAndDynamicListsMenuAction(sectionID: sectionID)] : [],
                                                                 listTypeIdentifier: sectionID,
                                                                 clientLists: section.clientLists.map {
                ClientListDisplayable($0)
            })
            return ClientListSectionPresentable(clientListSectionDisplayable: clientListSection,
                                                builder: section.listLevel == .hq ? .paged : .featured)
        }
        let personalLists = result.personal.map { ClientListDisplayable($0) }
        let personal = ClientListSectionDisplayable(title: Labels.personalClientListsSectionsTitle,
                                                    actions: [.createStaticAndDynamicListsMenuAction()],
                                                    listTypeIdentifier: "personal",
                                                    clientLists: personalLists)
        self.init(personal: personal, allSections: clientListSections)
    }
    
    private enum Labels {
        static let personalClientListsSectionsTitle = MKLocalizedString("client-lists.sections.personal.title",
                                                                        defaultValue: "My Lists",
                                                                        comment: "The title for the personal client lists section")
    }
}

extension ClientListsResult {
    var personal: [ClientList] {
        self.clientLists.first { $0.listLevel == .personal }?.clientLists ?? []
    }
}

extension ClientMemberDisplayable {
    init(listMemberID: String, client: MemberRowDisplayable, quickActions: [MenuAction] = []) {
       self.init(listMemberID: listMemberID,
                 clientID: client.id,
                 clientName: client.title,
                 quickActions: quickActions,
                 clientCell: { MemberRowView(client: client) })
   }
    init(id: String, clientName: String, client: MemberRowDisplayable, quickActions: [MenuAction] = []) {
        self.init(listMemberID: id, client: client, quickActions: quickActions)
    }
}
