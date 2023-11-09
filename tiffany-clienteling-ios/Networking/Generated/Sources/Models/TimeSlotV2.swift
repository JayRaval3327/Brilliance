/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct TimeSlotV2: Codable, Equatable {

    let endTime: DateTimeString
    /// Whether the timeSlot is available or not
    let isAvailable: Bool?
    let startTime: DateTimeString

    enum CodingKeys: String, CodingKey {
        case endTime = "endTime"
        case isAvailable = "isAvailable"
        case startTime = "startTime"
    }

    init(endTime: DateTimeString, isAvailable: Bool? = nil, startTime: DateTimeString) {
        self.endTime = endTime
        self.isAvailable = isAvailable
        self.startTime = startTime
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.endTime = try container.mkDecode(DateTimeString.self, forKey: .endTime)
        self.isAvailable = try container.mkDecodeIfPresent(Bool.self, forKey: .isAvailable)
        self.startTime = try container.mkDecode(DateTimeString.self, forKey: .startTime)
    }
}
