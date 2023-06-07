/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// Action to hide the field

struct FormFieldHideAction: Codable, Equatable {

    /// Action to hide the field
    enum FormFieldHideActionType: String, Codable, Equatable, CaseIterable {
        case hide = "hide"
    }

    let type: FormFieldHideActionType

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    init(type: FormFieldHideActionType) {
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormFieldHideActionType.self, forKey: .type)
    }
}
