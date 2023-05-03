// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

struct ClientDTO: Decodable {
    let clientListMemberId: String
    let clientId: String
    let segments: [String]
    let clientName: String
    let advisorId: String
}

extension SortID {
    static let alphabeticAsc = "alphabeticAsc"
    static let alphabeticDesc = "alphabeticDesc"
}

extension Array where Element == SortItem {
    static var alphabetic: [SortItem] {
        return [SortItem(id: .alphabeticAsc, title: "Alphabetic (asc)"),
                SortItem(id: .alphabeticDesc, title: "Alphabetic (desc)")]
    }
}

extension ClientDTO {
    static func fromExampleJSON(isFeatured: Bool, cursor: String?, sortBy: SelectedSortValue?, fetchAll: Bool = false) -> [ClientDTO] {
        let decoder = JSONDecoder()
        guard let path = Bundle.main.path(forResource: "clients", ofType: "json") else { fatalError("Should have JSON file") }
        guard let data = try? Data(contentsOf: URL(fileURLWithPath: path), options: .mappedIfSafe) else { fatalError("Should be able to convert array") }
        guard var clients = try? decoder.decode([ClientDTO].self, from: data) else { fatalError("Should be able to parse JSON") }

        if let sortBy {
            if sortBy == .alphabeticAsc {
                clients.sort(by: { $0.clientName < $1.clientName })
            } else {
                clients.sort(by: { $0.clientName > $1.clientName })
            }
        }

        if fetchAll { return clients }

        if let cursor, let index = clients.firstIndex(where: { $0.clientListMemberId == cursor }) {
            clients = Array(Array(clients
                .suffix(from: index + 1))
                .prefix(20))
        } else {
            clients = Array(clients.prefix(20))
        }
        return clients
    }
}
