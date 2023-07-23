//
//  ClientListStore.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 23/07/2023.
//

import Foundation
import MaisonKit
import Combine
import Biodag

final class ClientListStore: ObservableObject {

    static let shared = ClientListStore()
    @Inject private var clientListAdapter: ClientListAdapter
    private let originalStore = MaisonKit.ClientListStore.shared
    private var cancellables = Set<AnyCancellable>()
    @Published private var clientLists: ClientListSections?

    init() {
        self.originalStore.clientListsPublisher
            .assign(to: &self.$clientLists)
    }
}

extension ClientListStore: ClientListStoring {

    func getDynamicClientListFormFields(listId: ListID?) -> AnyPublisher<Result<DynamicClientListFormDisplayable, ErrorDisplayable>, Error> {
        self.originalStore.getDynamicClientListFormFields(listId: listId)
    }

    var clientListsPublisher: AnyPublisher<ClientListSections?, Never> {
        self.$clientLists.eraseToAnyPublisher()
    }

    // Fetches  the latest client lists and, on success, updates the client lists in this store
    public func fetchClientLists() -> AnyPublisher<Result<ClientListSections, ErrorDisplayable>, Error> {
        return self.originalStore.fetchClientLists()
    }

    /// Optimistically deletes a client from a list.
    /// If the upstream deletion fails, the deletion is reverted.
    /// - Parameter listId: the ID of the client list to delete
    /// - Returns: a publisher whose output is a result type which on success will return nothing and errors with an `ErrorDisplayable`
    public func deleteClientList(listId: ListID) -> VoidResultPublisher {
        self.originalStore.deleteClientList(listId: listId)
    }

    // swiftlint:disable:next function_parameter_count
    public func fetchClientListMembers(clientListId: ListID,
                                       tabID: String?,
                                       sectionID: String?,
                                       selectedFilters: MKSelectedFilters?,
                                       sortBy: SelectedSortValue?,
                                       cursor: String?) -> ClientListDisplayableResultPublisher {
        let publisher = self.clientListAdapter.getClientListMembers(listID: clientListId, tabID: tabID, filters: selectedFilters, sortBy: sortBy, cursor: cursor)
            .share().eraseToAnyPublisher()
        publisher
            .catch { return Just(.failure(ErrorDisplayable($0))) }
            .sink { [weak self] result in
                guard let members = result.value else { return }
                // If we have a tab ID and not cursor we still want to merge, because we're reloading a list
                // So the logic is:
                // if there is a tab ID always merge
                // if there is no tab ID only merge if there is a cursor
                self?.clientLists?.updateList(clientList: members, sectionID: sectionID, tabID: tabID, merge: (tabID != nil || cursor != nil))
        }.store(in: &self.cancellables)
        return publisher
    }

    public func fetchAllClientListMembers(clientListId: ListID) -> AnyPublisher<Result<[ClientMemberDisplayable], ErrorDisplayable>, Error> {
        return self.clientListAdapter.getAllClientListMembers(listID: clientListId)
    }

    public func deleteClientListMember(listId: ListID, sectionID: String?, memberId: String) -> VoidResultPublisher {
        return self.originalStore.deleteClientListMember(listId: listId, sectionID: sectionID, memberId: memberId)
    }

    public func upsertClientList(listId: ListID?, sectionID: String?, context: ClientListCreationContext) -> ClientListDisplayableResultPublisher {
        return self.originalStore.upsertClientList(listId: listId, sectionID: sectionID, context: context)
    }
}


private extension ClientListSections {

    mutating func updateList(clientList: ClientListDisplayable, sectionID: String?, tabID: String?, merge: Bool) {
        // Updating the lists can mean one of two things:
        // 1. Update a featured list
        // 2. Update a personal client list
        // In both cases, we can either merge the clients to the current list or replace all clients in the list with the new clients.
        // Usually, if you are refreshing a page or loading for the first time you will replace the list completely.

        // If we find the client list in the sections
        let isInPersonalLists = self.personal.clientLists.contains(where: { $0.id == clientList.id })
        let isInAllSections = self.allSections.flatMap(\.clientListSectionDisplayable.clientLists).contains { $0.id == clientList.id }

        if !isInPersonalLists {
            guard isInAllSections else {
                if let sectionIndex = self.allSections.firstIndex(where: { $0.clientListSectionDisplayable.id == sectionID }) {
                    self.allSections[sectionIndex].clientListSectionDisplayable.clientLists.append(clientList)
                } else {
                    self.personal.clientLists.append(clientList)
                }
                return
            }
            var sections = self.allSections
            if let index = sections.firstIndex(where: { $0.clientListSectionDisplayable.id == sectionID }) {
                var section = sections[index]
                if let row = section.clientListSectionDisplayable.clientLists.firstIndex(where: { $0.id == clientList.id }) {
                    // If we are being asked to merge the current list with the given list
                    if merge {
                        // We just merge the members, so get the members from the list & possibly tab too
                        let members = clientList.mode.getAllMembers(tabID: tabID)
                        // Add the members to the list we found
                        section.clientListSectionDisplayable.clientLists[row].addMembersToList(members, tabID: tabID)
                    } else {
                        // If we are not merging, replace all members
                        let members = clientList.mode.getAllMembers(tabID: tabID)
                        section.clientListSectionDisplayable.clientLists[row].setListMembers(members, tabID: tabID)
                    }
                    // Update the cursor for whatever mode we are in
                    section.clientListSectionDisplayable.clientLists[row].updateCursorIfNecessary(clientList: clientList, tabID: tabID)
                    sections[index] = section
                }
            }
            self.allSections = sections
        } else if let row = self.personal.clientLists.firstIndex(where: {$0.id == clientList.id}) {
            // If the list wasn't found in the featured lists, it must be in the personal lists
            // If we are being asked to merge the current list with the given list (this is usually during pagination events)
            if merge {
                // We want to merge only the members, the rest of the list remains as-is.
                let members = clientList.mode.getAllMembers(tabID: tabID)
                // Add the members to the list we found
                self.personal.clientLists[row].addMembersToList(members, tabID: tabID)
            } else {
                // If we are not merging, replace all members
                let members = clientList.mode.getAllMembers(tabID: tabID)
                self.personal.clientLists[row].setListMembers(members, tabID: tabID)
            }
            // Update the cursor for whatever mode we are in
            self.personal.clientLists[row].updateCursorIfNecessary(clientList: clientList, tabID: tabID)
        }
    }
}

private extension ClientListDisplayable {

    mutating func addMembersToList(_ members: [ClientMemberDisplayable], tabID: String?) {
        self.mode = self.mode.appending(members: members, tabID: tabID)
    }

    mutating func setListMembers(_ members: [ClientMemberDisplayable], tabID: String?) {
        self.mode = self.mode.setting(members: members, tabID: tabID)
    }

    mutating func updateCursorIfNecessary(clientList: ClientListDisplayable, tabID: String?) {
        switch clientList.mode {
        case .classic(_, let cursor, _):
            switch self.mode {
            case .classic(let members, _, let numberOfClients):
                self.mode = .classic(members: members, currentListCursor: cursor, totalNumberOfClients: numberOfClients)
            case .tabbed:
                return
            }
        case .tabbed(let newClientListTabs):
            guard let tabID else { return }
            switch self.mode {
            case .classic: return
            case .tabbed(let tabs):
                guard var tabs else { return }
                guard let index = tabs.firstIndex(where: { $0.id == tabID }) else { return }
                guard var tab = tabs[safe: index] else { return }
                tab.currentTabCursor = newClientListTabs?.first(where: { $0.id == tabID })?.currentTabCursor
                tabs[index] = tab
                self.mode = .tabbed(tabs: tabs)
            }
        }
    }
}

private extension ClientListMode {
    func getAllMembers(tabID: String?) -> [ClientMemberDisplayable] {
        switch self {
        case .tabbed(let tabs):
            guard let tabID, let tabs else { return [] }
            return tabs.first(where: { $0.id == tabID })?.members ?? []
        case .classic(let members, _, _):
            return members ?? []
        }
    }

    func appending(members: [ClientMemberDisplayable], tabID: String?) -> ClientListMode {
        switch self {
        case .tabbed(let tabs):
            guard let tabID, var tabs else { return .tabbed(tabs: tabs) }
            guard let index = tabs.firstIndex(where: { $0.id == tabID }),
                  var tab = tabs[safe: index] else { return .tabbed(tabs: tabs) }
            tab.members.append(contentsOf: members)
            tabs[index] = tab
            return .tabbed(tabs: tabs)
        case .classic(var currentMembers, let currentListCursor, let numberOfClients):
            currentMembers?.append(contentsOf: members)
            return .classic(members: currentMembers, currentListCursor: currentListCursor, totalNumberOfClients: numberOfClients)
        }
    }
    func setting(members: [ClientMemberDisplayable], tabID: String?) -> ClientListMode {
        switch self {
        case .tabbed(let tabs):
            guard let tabID, var tabs else { return .tabbed(tabs: tabs) }
            guard let index = tabs.firstIndex(where: { $0.id == tabID }),
                  var tab = tabs[safe: index] else { return .tabbed(tabs: tabs) }
            tab.members = members
            tabs[index] = tab
            return .tabbed(tabs: tabs)
        case .classic(_, let currentListCursor, let numberOfClients):
            return .classic(members: members, currentListCursor: currentListCursor, totalNumberOfClients: numberOfClients)
        }
    }
}
