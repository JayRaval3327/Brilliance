// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import SwiftUI
import MaisonKitUI

extension NetworkAdapter: ClientsAdapter, ClientAddressBookAdapter {
    /// Gets a list of clients
    func searchClients(pageIndex: Int, searchText: String, clientListId: String? = nil) -> AnyPublisher<Result<[ClientSearchRowDisplayable], ErrorDisplayable>, Error> {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        if query.count < self.minimumNumberOfSearchCharacters() {
            return Just(.success([])).setFailureType(to: Error.self).eraseToAnyPublisher()
        }
        return self.networking.clientsControllerFindAll(query: query,
                                                        clientlistId: clientListId,
                                                        searchScope: .global,
                                                        pageIndex: pageIndex,
                                                        pageSize: nil,
                                                        cursor: nil)
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { searchResult in
            return searchResult.data.result.clients.map(ClientSearchRowDisplayable.init)
        }
    }

    func minimumNumberOfSearchCharacters() -> Int {
        return 2
    }
    
    func addToAddressBook(clientID: String) -> AnyPublisher<Void, ErrorDisplayable> {
        self.networking.usersControllerInsertToAddressBook(clientId: clientID)
            .unwrapDefaultSuccessResponse()
            .mapToViewModel { _ in }
    }
}

// MARK: - Client Search
private extension ClientSearchRowDisplayable {
    init(from client: ClientWithSubtitle) {
        let clientId = client.clientId
        var actions: [MenuAction] = []
        if client.contactable ?? true {
            actions.append(.outreachMenuAction(clientId: clientId))
        }
        if client.unassigned == .unassigned {
            actions.append(.addToAddressBook(clientID: clientId))
        }
        let client = MemberRowDisplayable(id: clientId, from: client)
        self.init(id: clientId,
                  clientName: client.title,
                  client: client,
                  quickActions: actions)
    }
}

protocol ClientRowDisplayableInitializable {
    var clientName: String? { get }
    var advisorId: String? { get }
    var detailsFields: [TypedValue]? { get }
    var labels: [ClientLabel] { get }
    var contactable: Bool? { get }
    var unassignedTag: TagFactory? { get }
}

extension ClientWithSubtitle: ClientRowDisplayableInitializable {
    var unassignedTag: MaisonKit.TagFactory? {
        return self.unassigned.map { tag in
            TagFactory { Tag.unassiged(tag: tag) }
        }
    }
}
extension ClientListMember: ClientRowDisplayableInitializable {
    var unassignedTag: MaisonKit.TagFactory? {
        return self.unassigned.map { tag in
            TagFactory { Tag.unassiged(tag: tag) }
        }
    }
}

extension ClientSearchRowDisplayable {
    /// Creates a new `ClientSearchRowDisplayable`.
    /// - Parameters:
    ///   - id: The ID of the client. This ID is used when a user taps on the cell and we want to load details for the client or
    ///   - clientName: the name of the client. This is used when showing confirmation alerts and other types of interaction that require the client's name
    ///   - client: a displayable row that will be used to build the view that will display the client
    ///   - quickActions: a list of possible QuickActions that can be performed on the client
    init(id: String, clientName: String, client: MemberRowDisplayable, quickActions: [MenuAction] = []) {
        self.init(cellProvider: ClientCellProvider(clientID: id, clientName: clientName, cellCreation: { MemberRowView(client: client) }, quickActions: quickActions))
    }
}
