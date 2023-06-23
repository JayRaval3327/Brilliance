/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct FormFieldRule: Codable, Equatable {

    let action: FormFieldAction
    let condition: FormFieldOperationCondition

    enum CodingKeys: String, CodingKey {
        case action = "action"
        case condition = "condition"
    }

    init(action: FormFieldAction, condition: FormFieldOperationCondition) {
        self.action = action
        self.condition = condition
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.mkDecode(FormFieldAction.self, forKey: .action)
        self.condition = try container.mkDecode(FormFieldOperationCondition.self, forKey: .condition)
    }
}
