/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ListStatusResponse: Codable, Equatable {

    let status: ListStatus?

    enum CodingKeys: String, CodingKey {
        case status = "status"
    }

    init(status: ListStatus? = nil) {
        self.status = status
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.mkDecodeIfPresent(ListStatus.self, forKey: .status)
    }
}
