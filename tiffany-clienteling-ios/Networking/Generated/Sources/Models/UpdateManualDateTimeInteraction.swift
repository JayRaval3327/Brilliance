/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct UpdateManualDateTimeInteraction: Codable, Equatable {

    enum UpdateManualDateTimeInteractionAction: String, Codable, Equatable, CaseIterable {
        case updateManualDateTimeInteraction = "updateManualDateTimeInteraction"
    }

    let action: UpdateManualDateTimeInteractionAction
    let datetime: ISO8601DateTime?
    /// A custom note left by the CA to explain this postal interaction
    let note: String?

    enum CodingKeys: String, CodingKey {
        case action = "action"
        case datetime = "datetime"
        case note = "note"
    }

    init(action: UpdateManualDateTimeInteractionAction, datetime: ISO8601DateTime? = nil, note: String? = nil) {
        self.action = action
        self.datetime = datetime
        self.note = note
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.mkDecode(UpdateManualDateTimeInteractionAction.self, forKey: .action)
        self.datetime = try container.mkDecodeIfPresent(ISO8601DateTime.self, forKey: .datetime)
        self.note = try container.mkDecodeIfPresent(String.self, forKey: .note)
    }
}
