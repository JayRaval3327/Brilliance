/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct TimelineBirthday: Codable, Equatable {

    enum TimelineBirthdayType: String, Codable, Equatable, CaseIterable {
        case birthday = "birthday"
    }

    let date: ISO8601DateTimeString
    /// The ID for this newsletter in case more details are required
    let id: String
    let subject: String
    let type: TimelineBirthdayType

    enum CodingKeys: String, CodingKey {
        case date = "date"
        case id = "id"
        case subject = "subject"
        case type = "type"
    }

    init(date: ISO8601DateTimeString, id: String, subject: String, type: TimelineBirthdayType) {
        self.date = date
        self.id = id
        self.subject = subject
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.date = try container.mkDecode(ISO8601DateTimeString.self, forKey: .date)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.subject = try container.mkDecode(String.self, forKey: .subject)
        self.type = try container.mkDecode(TimelineBirthdayType.self, forKey: .type)
    }
}
