// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// An object to hold the data for the dynamic form to create a new client list
public struct DynamicClientListFormDisplayable {
    /// The page of the criteria form.
    public let page: GenericForm.Page<AnyFormData>
    /// The set of rules that apply to the fields in the form.
    public let rules: FieldRuleDictionary<AnyFormData>
    /// The initial data for the form.
    public let data: AnyFormData

    /// Creates a new `DynamicClientListFormDisplayable`
    /// - Parameters:
    ///   - page: The page of the form.
    ///   - rules: The set of rules that apply to the fields in the form.
    ///   - data: The initial data for the form.
    public init(page: GenericForm.Page<AnyFormData>, rules: FieldRuleDictionary<AnyFormData> = [:], data: AnyFormData) {
        self.page = page
        self.rules = rules
        self.data = data
    }
}
