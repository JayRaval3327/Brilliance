// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import SwiftUI
import StylableSwiftUI

struct MockClientsAdapter: ClientsAdapter {

    func searchClients(pageIndex: Int, searchText: String, clientListId: String? = nil) -> AnyPublisher<Result<[ClientSearchRowDisplayable], ErrorDisplayable>, Error> {
        return Just(.success(
            [
                // Two ways to create cells for clients.
                // The first one is with the in-built view
                ClientSearchRowDisplayable(id: UUID().uuidString,
                                           clientName: "Mrs. Sarah Matarazzo",
                                           client: MemberRowDisplayable(id: UUID().uuidString,
                                                                        title: "Sarah Matarazzo",
                                                                        subtitles: [
                                                                           LabeledValue(label: "Last contacted date", value: "1 March 2022"),
                                                                           LabeledValue(label: "Last purchase", value: "1 August 2022"),
                                                                           LabeledValue(label: "Main Store", value: "Paris")
                                                                        ], segments: [
                                                                           "200k"
                                                                        ], isMyCustomer: true),
                                          quickActions: createMockQuickActions()),
                // The second one is with a custom view for the cell
                ClientSearchRowDisplayable(cellProvider: ClientCellProvider(clientID: UUID().uuidString,
                                                                            clientName: "Leonetta Lloyd",
                                                                            cellCreation: {
                                                                                HStack {
                                                                                    MaisonKitImage(source: .styledImage(identifier: "icon-associate"))
                                                                                        .frame(width: 20, height: 20)
                                                                                    Text("Walter White").style("title")
                                                                                    Spacer()
                                                                                }.padding(.vertical)
                                                                            },
                                                                            quickActions: createMockQuickActions()))
            ]))
        .setFailureType(to: Error.self)
            .delay(for: 0.2, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
}

func createMockQuickActions() -> [MenuAction] {
    return [
        .outreachMenuAction(clientId: UUID().uuidString),
        MenuAction(localizedTitle: "Present any Route", preferredPresentationStyle: .modal, routeDescriptorFactory: { _ in
            EmptyRouteDescriptor()
        }),
        MenuAction(localizedTitle: "Do any action", action: {
            ToastView.show(text: "Action performed!", style: .success)
        }),
        MenuAction(localizedTitle: "Present any Scene", sceneFactory: { _ in
            EmptyScene()
        })
    ]
}
