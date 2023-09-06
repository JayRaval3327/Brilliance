// Copyright © 2021 LVMH. All rights reserved.

import Combine
import SwiftUI

/// View model used to manage the logic and the interactions for each step in the wizard
open class FormWizardStepViewModel<Object>: GenericForm.ViewModel<Object> {

    let stylistPath: String

    public init(page: GenericForm.Page<Object>, data: CurrentValueSubject<Object, Never>, rules: FieldRuleDictionary<Object>, router: GenericFormRouter, stylistPath: String) {
        self.stylistPath = stylistPath
        super.init(page: page, data: data, rules: rules, router: router)
    }
}
