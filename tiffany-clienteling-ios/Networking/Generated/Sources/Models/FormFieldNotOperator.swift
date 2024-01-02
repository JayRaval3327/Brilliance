/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct FormFieldNotOperator: Codable, Equatable {

    enum FormFieldNotOperatorOperator: String, Codable, Equatable, CaseIterable {
        case not = "not"
    }

    let operand: FormFieldOperationCondition
    let _operator: FormFieldNotOperatorOperator

    enum CodingKeys: String, CodingKey {
        case operand = "operand"
        case _operator = "operator"
    }

    init(operand: FormFieldOperationCondition, _operator: FormFieldNotOperatorOperator) {
        self.operand = operand
        self._operator = _operator
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.operand = try container.mkDecode(FormFieldOperationCondition.self, forKey: .operand)
        self._operator = try container.mkDecode(FormFieldNotOperatorOperator.self, forKey: ._operator)
    }
}
