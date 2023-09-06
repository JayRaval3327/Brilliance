// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// An object to hold the pages and data for the form wizard
public struct AnyFormWizardDisplayable {
    /// The structure of the form, including the pages and rules that are applied to all fields.
    public let structure: GenericForm.Structure<AnyFormData>
    /// The initial data for the form.
    public let data: AnyFormData

    /// Creates a new `AnyFormWizardDisplayable`
    /// - Parameters:
    ///   - structure: The structure of the form, including the pages and rules that are applied to all fields.
    ///   - data: The initial data for the form.
    public init(structure: GenericForm.Structure<AnyFormData>,
                data: AnyFormData = AnyFormData(data: [:])) {
        self.structure = structure
        self.data = data
    }
}
