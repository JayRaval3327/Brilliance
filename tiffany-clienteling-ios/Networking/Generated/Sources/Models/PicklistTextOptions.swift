/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct PicklistTextOptions: Codable, Equatable {

    enum PicklistTextOptionsType: String, Codable, Equatable, CaseIterable {
        case text = "text"
    }

    let options: [PicklistOption]
    let type: PicklistTextOptionsType

    enum CodingKeys: String, CodingKey {
        case options = "options"
        case type = "type"
    }

    init(options: [PicklistOption], type: PicklistTextOptionsType) {
        self.options = options
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.options = try container.mkDecode([PicklistOption].self, forKey: .options)
        self.type = try container.mkDecode(PicklistTextOptionsType.self, forKey: .type)
    }
}
