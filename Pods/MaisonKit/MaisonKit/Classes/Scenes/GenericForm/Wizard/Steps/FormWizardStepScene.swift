//  Copyright © 2023 LVMH. All rights reserved.

import Combine

/// The default step scene for wizard forms.
public struct FormWizardStepScene<Object>: Scene {

    /// The data for the whole form
    public let data: CurrentValueSubject<Object, Never>
    /// The page that this scene will show
    public let page: GenericForm.Page<Object>
    /// The rules that are applied to the form. This dictionary contains all rules, not just the rules scoped to this page.
    public let rules: FieldRuleDictionary<Object>
    /// A path for the stylist that each page in the form will be wrapped in
    public let stylistPath: String

    /// Creates a new `FormWizardStepScene`
    /// - Parameters:
    ///   - data: The data for the whole form
    ///   - page: The page that this scene will show
    ///   - rules: The rules that are applied to the form. This dictionary contains all rules, not just the rules scoped to this page.
    ///   - stylistPath: A path for the stylist that each page in the form will be wrapped in
    public init(data: CurrentValueSubject<Object, Never>,
                page: GenericForm.Page<Object>,
                rules: FieldRuleDictionary<Object>,
                stylistPath: String = "") {
        self.data = data
        self.page = page
        self.rules = rules
        self.stylistPath = stylistPath
    }

    public func createViewController() -> FormWizardStepViewController<Object> {
        return FormWizardStepViewController()
    }

    public func configure(controller: FormWizardStepViewController<Object>,
                          using factory: SceneFactory) {
        let router = DefaultGenericFormRouter(controller: controller, factory: factory)
        let viewModel = FormWizardStepViewModel(page: self.page,
                                                data: self.data,
                                                rules: self.rules,
                                                router: router,
                                                stylistPath: self.stylistPath)
        controller.viewModel = viewModel
    }
}
