/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

/// Action to reload the complete form. The reload is triggered as any other action by a match condition.

struct FormFieldReloadAction: Codable, Equatable {

    /// Action to reload the complete form. The reload is triggered as any other action by a match condition.
    enum FormFieldReloadActionType: String, Codable, Equatable, CaseIterable {
        case reload = "reload"
    }

    let type: FormFieldReloadActionType

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    init(type: FormFieldReloadActionType) {
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormFieldReloadActionType.self, forKey: .type)
    }
}
