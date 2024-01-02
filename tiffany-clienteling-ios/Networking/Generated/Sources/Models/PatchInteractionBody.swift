/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct PatchInteractionBody: Codable, Equatable {

    enum PatchInteractionBodyStatus: String, Codable, Equatable, CaseIterable {
        case validated = "validated"
    }

    let status: PatchInteractionBodyStatus

    enum CodingKeys: String, CodingKey {
        case status = "status"
    }

    init(status: PatchInteractionBodyStatus) {
        self.status = status
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.mkDecode(PatchInteractionBodyStatus.self, forKey: .status)
    }
}
