// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

extension GenericForm.Field {

    /// A closure that takes a view and returns that view, but modified
    public typealias RoleAction = (any View) -> any View

    /// A rule is an action that conditionally applies to a field's view.
    /// Usually, you will use rules to show or hide fields depending on the values of other fields,
    /// or to enable a field based on whether or not another field has been checked.
    public struct Rule {

        /// A boolean that indicates if the rule bypassed validation.
        public let bypassesValidation: Bool
        /// The action to perform on the field's view
        public let action: RoleAction
        /// A closure that takes the current and previous form data and returns whether or not this rule's action should be applied
        public let condition: (Object, Object?) -> Bool

        /// Creates a new `Rule`
        /// - Parameters:
        ///   - action: The action to perform on the field's view
        ///   - condition: A closure that takes the current and previous form data and returns whether or not this rule's action should be applied
        ///   - bypassesValidation: A boolean that indicates if the the field should bypass validation when the rule is applied.
        public init(action: @escaping RoleAction, condition: @escaping (Object, Object?) -> Bool, bypassesValidation: Bool) {
            self.bypassesValidation = bypassesValidation
            self.action = action
            self.condition = condition
        }
    }
}

public extension GenericForm.Field.Rule {

    /// Hides a form field if the condition is true
    /// - Parameter condition: the condition to evaluate to decide if the form field should be hidden
    /// - Returns: a new `Rule`, that will hide the field's view if the condition is satisfied
    static func hide(if condition: @escaping (Object, Object?) -> Bool) -> GenericForm.Field<Object>.Rule {
        return GenericForm.Field.Rule(
            action: { view in
                return view.frame(height: 0).hidden().clipped()
            },
            condition: condition,
            bypassesValidation: true)
    }

    /// Disables a form field if the condition is true
    /// - Parameter condition: the condition to evaluate to decide if the form field should be disabled
    /// - Returns: a new `Rule`, that will disable the field's view if the condition is satisfied
    static func disable(if condition: @escaping (Object, Object?) -> Bool) -> GenericForm.Field<Object>.Rule {
        return GenericForm.Field.Rule(
            action: { view in
                return view.disabled(true)
            },
            condition: condition,
            bypassesValidation: true)
    }

    /// Tells MaisonKit that a field should be reloaded when the condition is met
    /// - Parameters:
    ///   - fieldID: the field ID to reload
    ///   - condition: the condition to evaluate to decide whether or not the field should be reloaded
    /// - Returns: a new `Rule`, that will reload the field view if the condition is satisfied
    static func reload(fieldID: FieldID, if condition: @escaping (_ current: Object, _ previous: Object?) -> Bool) -> GenericForm.Field<Object>.Rule {
        return GenericForm.Field.Rule(action: { view in
            return view.preference(key: ReloadPreferenceKey.self, value: [fieldID])
        }, condition: condition, bypassesValidation: false)
    }
}
