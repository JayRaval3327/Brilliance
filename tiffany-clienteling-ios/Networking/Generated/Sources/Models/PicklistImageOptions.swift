/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct PicklistImageOptions: Codable, Equatable {

    enum PicklistImageOptionsType: String, Codable, Equatable, CaseIterable {
        case image = "image"
    }

    let options: [ImagePicklistOption]
    let type: PicklistImageOptionsType

    enum CodingKeys: String, CodingKey {
        case options = "options"
        case type = "type"
    }

    init(options: [ImagePicklistOption], type: PicklistImageOptionsType) {
        self.options = options
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.options = try container.mkDecode([ImagePicklistOption].self, forKey: .options)
        self.type = try container.mkDecode(PicklistImageOptionsType.self, forKey: .type)
    }
}
