// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit
import SwiftUI

// Two ways to create cells for clients.
// The first one is with the in-built view
// The second one is with a custom view for the cell
extension ClientMemberDisplayable {
    static var defaultExample: ClientMemberDisplayable {
        return ClientMemberDisplayable(listMemberID: UUID().uuidString,
                                       client: MemberRowDisplayable(id: UUID().uuidString,
                                                                    title: "Jessy Pinkman",
                                                                    subtitles: [
                                                                        LabeledValue(label: "Last contacted date", value: "1 March 2022"),
                                                                        LabeledValue(label: "Last purchase", value: "1 August 2022"),
                                                                        LabeledValue(label: "Main Store", value: "Paris")
                                                                    ], segments: [
                                                                        "200k"
                                                                    ], isMyCustomer: true),
                                       quickActions: createMockQuickActions())
    }

    static var custom: ClientMemberDisplayable {
        return ClientMemberDisplayable(listMemberID: UUID().uuidString,
                                       clientID: UUID().uuidString,
                                       clientName: "Walter White",
                                       quickActions: createMockQuickActions(),
                                       clientCell: {
            HStack {
                MaisonKitImage(source: .styledImage(identifier: "icon-associate"))
                    .frame(width: 20, height: 20)
                Text("Walter White").style("title")
                Spacer()
            }.padding(.vertical)
        })
    }

    static func fromClientsJSONExample(isFeatured: Bool, cursor: String?, sortBy: SelectedSortValue?, fetchAll: Bool = false) -> ([ClientMemberDisplayable], String?) {
        let clients = ClientDTO.fromExampleJSON(isFeatured: isFeatured, cursor: cursor, sortBy: sortBy, fetchAll: fetchAll)
        let members = clients.map { ClientMemberDisplayable(listMemberID: $0.clientListMemberId,
                                                            client: MemberRowDisplayable(id: $0.clientId,
                                                                                         title: $0.clientName)) }
        let newCursor = clients.count == 20 ? clients.last?.clientListMemberId : nil
        return (members, newCursor)
    }
}
