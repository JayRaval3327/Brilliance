/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct UpdateManualDateInteraction: Codable, Equatable {

    enum UpdateManualDateInteractionAction: String, Codable, Equatable, CaseIterable {
        case updateManualDateInteraction = "updateManualDateInteraction"
    }

    let action: UpdateManualDateInteractionAction
    let date: UTCDate?
    /// A custom note left by the CA to explain this postal interaction
    let note: String?

    enum CodingKeys: String, CodingKey {
        case action = "action"
        case date = "date"
        case note = "note"
    }

    init(action: UpdateManualDateInteractionAction, date: UTCDate? = nil, note: String? = nil) {
        self.action = action
        self.date = date
        self.note = note
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.mkDecode(UpdateManualDateInteractionAction.self, forKey: .action)
        self.date = try container.mkDecodeIfPresent(UTCDate.self, forKey: .date)
        self.note = try container.mkDecodeIfPresent(String.self, forKey: .note)
    }
}
