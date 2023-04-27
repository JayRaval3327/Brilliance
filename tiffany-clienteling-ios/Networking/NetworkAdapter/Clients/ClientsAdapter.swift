// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit

extension NetworkAdapter: ClientsAdapter {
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
}

// MARK: - Client Search
private extension ClientSearchRowDisplayable {
    init(from client: ClientWithSubtitle) {
        let clientId = client.clientId
        let client = MemberRowDisplayable(id: clientId, from: client)

        self.init(id: clientId, clientName: client.title, client: client, quickActions: [
            .outreachMenuAction(clientId: clientId),
            MenuAction(localizedTitle: "Present any Route", preferredPresentationStyle: .modal, routeDescriptorFactory: { _ in
                EmptyRouteDescriptor()
            }),
            MenuAction(localizedTitle: "Do any action", action: {
                ToastView.show(text: "Action performed!", style: .success)
            }),
            MenuAction(localizedTitle: "Present any Scene", sceneFactory: { _ in
                EmptyScene()
            })
        ])
    }
}

protocol ClientRowDisplayableInitializable {
    var clientName: String? { get }
    var advisorId: String? { get }
    var detailsFields: [TypedValue]? { get }
    var segments: [String] { get }
}

extension ClientWithSubtitle: ClientRowDisplayableInitializable { }
extension ClientListMember: ClientRowDisplayableInitializable { }
