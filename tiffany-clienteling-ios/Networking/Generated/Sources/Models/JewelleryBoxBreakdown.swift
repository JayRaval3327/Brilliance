/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct JewelleryBoxBreakdown: Codable, Equatable {

    let spendingBreakdown: JewelleryBoxSpendingBreakdown?

    enum CodingKeys: String, CodingKey {
        case spendingBreakdown = "spendingBreakdown"
    }

    init(spendingBreakdown: JewelleryBoxSpendingBreakdown? = nil) {
        self.spendingBreakdown = spendingBreakdown
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.spendingBreakdown = try container.mkDecodeIfPresent(JewelleryBoxSpendingBreakdown.self, forKey: .spendingBreakdown)
    }
}
