/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// Action to disable the field

struct FormFieldDisableAction: Codable, Equatable {

    /// Action to disable the field
    enum FormFieldDisableActionType: String, Codable, Equatable, CaseIterable {
        case disable = "disable"
    }

    let type: FormFieldDisableActionType

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    init(type: FormFieldDisableActionType) {
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormFieldDisableActionType.self, forKey: .type)
    }
}
