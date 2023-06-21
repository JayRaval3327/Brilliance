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

        /// The action to perform on the field's view
        public let action: RoleAction
        /// A closure that takes the current form data and returns whether or not this rule's action should be applied
        public let condition: (Object) -> Bool

        /// Creates a new `Rule`
        /// - Parameters:
        ///   - action: The action to perform on the field's view
        ///   - condition: A closure that takes the current form data and returns whether or not this rule's action should be applied
        public init(action: @escaping RoleAction, condition: @escaping (Object) -> Bool) {
            self.action = action
            self.condition = condition
        }
    }
}

public extension GenericForm.Field.Rule {

    /// Hides a form field if the condition is true
    /// - Parameter condition: the condition to evaluate to decide if the form field should be hidden
    /// - Returns: a new `Rule`, that will hide the field's view if the condition is satisfied
    static func hide(if condition: @escaping (Object) -> Bool) -> GenericForm.Field<Object>.Rule {
        return GenericForm.Field.Rule(action: { view in
            return view.frame(height: 0).clipped()
        }, condition: condition)
    }

    /// Disables a form field if the condition is true
    /// - Parameter condition: the condition to evaluate to decide if the form field should be disabled
    /// - Returns: a new `Rule`, that will disable the field's view if the condition is satisfied
    static func disable(if condition: @escaping (Object) -> Bool) -> GenericForm.Field<Object>.Rule {
        return GenericForm.Field.Rule(action: { view in
            return view.disabled(true)
        }, condition: condition)
    }
}
