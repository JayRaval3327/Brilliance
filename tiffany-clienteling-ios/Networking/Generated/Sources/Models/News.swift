/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct News: Codable, Equatable {

    let content: String
    let id: String
    let isActive: Bool
    let pictureUrl: String?
    let title: String

    enum CodingKeys: String, CodingKey {
        case content = "content"
        case id = "id"
        case isActive = "isActive"
        case pictureUrl = "pictureUrl"
        case title = "title"
    }

    init(content: String, id: String, isActive: Bool, pictureUrl: String? = nil, title: String) {
        self.content = content
        self.id = id
        self.isActive = isActive
        self.pictureUrl = pictureUrl
        self.title = title
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.content = try container.mkDecode(String.self, forKey: .content)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.isActive = try container.mkDecode(Bool.self, forKey: .isActive)
        self.pictureUrl = try container.mkDecodeIfPresent(String.self, forKey: .pictureUrl)
        self.title = try container.mkDecode(String.self, forKey: .title)
    }
}
