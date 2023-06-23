/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct FormFieldAndOperator: Codable, Equatable {

    enum FormFieldAndOperatorOperator: String, Codable, Equatable, CaseIterable {
        case and = "and"
    }

    let operandA: FormFieldOperationCondition
    let operandB: FormFieldOperationCondition
    let _operator: FormFieldAndOperatorOperator

    enum CodingKeys: String, CodingKey {
        case operandA = "operandA"
        case operandB = "operandB"
        case _operator = "operator"
    }

    init(operandA: FormFieldOperationCondition, operandB: FormFieldOperationCondition, _operator: FormFieldAndOperatorOperator) {
        self.operandA = operandA
        self.operandB = operandB
        self._operator = _operator
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.operandA = try container.mkDecode(FormFieldOperationCondition.self, forKey: .operandA)
        self.operandB = try container.mkDecode(FormFieldOperationCondition.self, forKey: .operandB)
        self._operator = try container.mkDecode(FormFieldAndOperatorOperator.self, forKey: ._operator)
    }
}
