/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

/// Graphical representation using a hexadecimal code

struct ImagePicklistValueHexCode: Codable, Equatable {

    /// Graphical representation using a hexadecimal code
    enum ImagePicklistValueHexCodeType: String, Codable, Equatable, CaseIterable {
        case hexCode = "hexCode"
    }

    let type: ImagePicklistValueHexCodeType
    let value: String

    enum CodingKeys: String, CodingKey {
        case type = "type"
        case value = "value"
    }

    init(type: ImagePicklistValueHexCodeType, value: String) {
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(ImagePicklistValueHexCodeType.self, forKey: .type)
        self.value = try container.mkDecode(String.self, forKey: .value)
    }
}
