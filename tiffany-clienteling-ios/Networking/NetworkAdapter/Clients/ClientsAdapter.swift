// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit

extension NetworkAdapter: ClientsAdapter, ClientAddressBookAdapter {
    /// Gets a list of clients
    func searchClients(pageIndex: Int, searchText: String, clientListId: String? = nil) -> AnyPublisher<Result<[ClientSearchRowDisplayable], ErrorDisplayable>, Error> {
        return self.networking.clientsControllerFindAll(query: searchText,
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
        return 3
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
        var actions: [MenuAction] = [
            .outreachMenuAction(clientId: clientId)
        ]
        if client.unassigned == true {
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
}

extension ClientWithSubtitle: ClientRowDisplayableInitializable { }
extension ClientListMember: ClientRowDisplayableInitializable {}

final class PaginationManager {
    /// The current page to request for the product list
    private(set) var currentPageIndex = 0

    func incrementPageIndex() {
        self.currentPageIndex += 1
    }

    func resetPagination() {
        self.currentPageIndex = 0
    }
}
