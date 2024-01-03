/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct AEMAssetsV1: Codable, Equatable {

    let assets: [AEMAsset]

    enum CodingKeys: String, CodingKey {
        case assets = "assets"
    }

    init(assets: [AEMAsset]) {
        self.assets = assets
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.assets = try container.mkDecode([AEMAsset].self, forKey: .assets)
    }
}
