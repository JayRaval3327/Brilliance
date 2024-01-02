/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ClientListsFormsJSendSuccess: Codable, Equatable {

    let result: [FormSchemaSection]

    enum CodingKeys: String, CodingKey {
        case result = "result"
    }

    init(result: [FormSchemaSection]) {
        self.result = result
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.result = try container.mkDecode([FormSchemaSection].self, forKey: .result)
    }
}
