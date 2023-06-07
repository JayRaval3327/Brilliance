/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// Tells whether or not the target value is empty.

struct FormFieldConditionTestEmpty: Codable, Equatable {

    /// The type of the condition.
    enum FormFieldConditionTestEmptyType: String, Codable, Equatable, CaseIterable {
        case empty = "empty"
    }

    /// The type of the condition.
    let type: FormFieldConditionTestEmptyType

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    init(type: FormFieldConditionTestEmptyType) {
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormFieldConditionTestEmptyType.self, forKey: .type)
    }
}
