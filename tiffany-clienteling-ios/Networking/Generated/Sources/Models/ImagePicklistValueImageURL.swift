/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

/// Graphical representation using an image URL

struct ImagePicklistValueImageURL: Codable, Equatable {

    /// Graphical representation using an image URL
    enum ImagePicklistValueImageURLType: String, Codable, Equatable, CaseIterable {
        case imageURL = "imageURL"
    }

    let type: ImagePicklistValueImageURLType
    let value: URL

    enum CodingKeys: String, CodingKey {
        case type = "type"
        case value = "value"
    }

    init(type: ImagePicklistValueImageURLType, value: URL) {
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(ImagePicklistValueImageURLType.self, forKey: .type)
        self.value = try container.mkDecode(URL.self, forKey: .value)
    }
}
