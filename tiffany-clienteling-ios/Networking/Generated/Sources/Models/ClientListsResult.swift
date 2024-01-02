/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ClientListsResult: Codable, Equatable {

    struct ClientListsResultClientLists: Codable, Equatable {

        let clientLists: [ClientList]
        let isEditable: Bool
        let listLevel: ListLevel
        let translationListLevel: TranslationListLevel

        enum CodingKeys: String, CodingKey {
            case clientLists = "clientLists"
            case isEditable = "isEditable"
            case listLevel = "listLevel"
            case translationListLevel = "translationListLevel"
        }

        init(clientLists: [ClientList], isEditable: Bool, listLevel: ListLevel, translationListLevel: TranslationListLevel) {
            self.clientLists = clientLists
            self.isEditable = isEditable
            self.listLevel = listLevel
            self.translationListLevel = translationListLevel
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.clientLists = try container.mkDecode([ClientList].self, forKey: .clientLists)
            self.isEditable = try container.mkDecode(Bool.self, forKey: .isEditable)
            self.listLevel = try container.mkDecode(ListLevel.self, forKey: .listLevel)
            self.translationListLevel = try container.mkDecode(TranslationListLevel.self, forKey: .translationListLevel)
        }
    }

    let clientLists: [ClientListsResultClientLists]

    enum CodingKeys: String, CodingKey {
        case clientLists = "clientLists"
    }

    init(clientLists: [ClientListsResultClientLists]) {
        self.clientLists = clientLists
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.clientLists = try container.mkDecode([ClientListsResultClientLists].self, forKey: .clientLists)
    }
}
