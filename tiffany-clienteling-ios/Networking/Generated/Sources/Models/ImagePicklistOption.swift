/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

/// Represent an ImagePicklist value with a graphic representation and a label

struct ImagePicklistOption: Codable, Equatable {

    let label: String
    let representation: ImagePicklistValueRepresentation
    let value: String

    enum CodingKeys: String, CodingKey {
        case label = "label"
        case representation = "representation"
        case value = "value"
    }

    init(label: String, representation: ImagePicklistValueRepresentation, value: String) {
        self.label = label
        self.representation = representation
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.label = try container.mkDecode(String.self, forKey: .label)
        self.representation = try container.mkDecode(ImagePicklistValueRepresentation.self, forKey: .representation)
        self.value = try container.mkDecode(String.self, forKey: .value)
    }
}
