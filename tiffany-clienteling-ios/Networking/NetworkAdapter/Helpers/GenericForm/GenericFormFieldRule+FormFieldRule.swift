// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension GenericForm.Field.Rule where Object == AnyFormData {
     init?(rule: FormFieldRule) {
         switch rule.action {
         case .formFieldDisableAction:
             self = .disable(if: { current, previous  in
                 return Self.createCondition(from: rule.condition)(current, previous)
             })
         case .formFieldHideAction:
             self = .hide(if: { current, previous  in
                 return Self.createCondition(from: rule.condition)(current, previous)
             })
         case .formFieldReloadAction:
             return nil
         }
     }

     private static func createCondition(from condition: FormFieldOperationCondition) -> (Object, Object?) -> Bool {
         switch condition {
         case .formFieldAndOperator(let andOperator):
             return { current, previous in
                 return createCondition(from: andOperator.operandA)(current, previous) && createCondition(from: andOperator.operandB)(current, previous)
             }
         case .formFieldNotOperator(let notOperator):
             return { current, previous in
                 return !createCondition(from: notOperator.operand)(current, previous)
             }
         case .formFieldOrOperator(let orOperator):
             return { current, previous in
                 return createCondition(from: orOperator.operandA)(current, previous) || createCondition(from: orOperator.operandB)(current, previous)
             }
         case .formFieldTestOperator(let test):
             return { object, previous in
                 switch test.test {
                 case .formFieldConditionTestEmpty:
                     let asEmptyState = object[dynamicMember: test.target] as EmptyStateRepresentable?
                     guard let asEmptyState else { return false }
                     return asEmptyState.isEmpty
                 case .formFieldConditionTestMatchBooleanValue(let boolean):
                     let asBoolean = object[dynamicMember: test.target] as Bool
                     return asBoolean == boolean.valueToMatch
                 case .formFieldConditionTestMatchStringValues(let value):
                     let asString = {
                         if let id = (object[dynamicMember: test.target] as SelectionListItem?)?.id {
                             return id
                         }
                         return object[dynamicMember: test.target] as String
                     }()
                     return value.valuesToMatch.contains(asString)
                 case .formFieldConditionTestHasChanged:
                     guard let previous else { return false }
                     let currentValue = object[dynamicMember: test.target] as String
                     let previousValue = previous[dynamicMember: test.target] as String
                     return currentValue != previousValue
                 }
             }
         }
     }
 }

 extension AnyFormData {
     subscript(dynamicMember member: String) -> EmptyStateRepresentable? {
         // If there is no member in the data with that key, then we assume it is empty
         guard let emptyState = self.data[member] else {
             return EmptyState()
         }
         return emptyState as? EmptyStateRepresentable
     }
 }

private struct EmptyState: EmptyStateRepresentable {
    var isEmpty: Bool { return true }
}

extension Optional: EmptyStateRepresentable {
    public var isEmpty: Bool { return self == nil }
}
