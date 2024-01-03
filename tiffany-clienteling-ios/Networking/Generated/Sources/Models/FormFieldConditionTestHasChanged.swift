/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

/// Test if the field value has changed.

struct FormFieldConditionTestHasChanged: Codable, Equatable {

    /// The type of the condition.
    enum FormFieldConditionTestHasChangedType: String, Codable, Equatable, CaseIterable {
        case hasChanged = "hasChanged"
    }

    /// The type of the condition.
    let type: FormFieldConditionTestHasChangedType

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    init(type: FormFieldConditionTestHasChangedType) {
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormFieldConditionTestHasChangedType.self, forKey: .type)
    }
}
