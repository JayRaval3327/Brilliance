/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct AEMAsset: Codable, Equatable {

    let assetType: String?
    let folderPath: String?
    let originalHeight: String?
    let originalWidth: String?
    let size: String?
    let url: String?

    enum CodingKeys: String, CodingKey {
        case assetType = "assetType"
        case folderPath = "folderPath"
        case originalHeight = "originalHeight"
        case originalWidth = "originalWidth"
        case size = "size"
        case url = "url"
    }

    init(assetType: String? = nil, folderPath: String? = nil, originalHeight: String? = nil, originalWidth: String? = nil, size: String? = nil, url: String? = nil) {
        self.assetType = assetType
        self.folderPath = folderPath
        self.originalHeight = originalHeight
        self.originalWidth = originalWidth
        self.size = size
        self.url = url
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.assetType = try container.mkDecodeIfPresent(String.self, forKey: .assetType)
        self.folderPath = try container.mkDecodeIfPresent(String.self, forKey: .folderPath)
        self.originalHeight = try container.mkDecodeIfPresent(String.self, forKey: .originalHeight)
        self.originalWidth = try container.mkDecodeIfPresent(String.self, forKey: .originalWidth)
        self.size = try container.mkDecodeIfPresent(String.self, forKey: .size)
        self.url = try container.mkDecodeIfPresent(String.self, forKey: .url)
    }
}
