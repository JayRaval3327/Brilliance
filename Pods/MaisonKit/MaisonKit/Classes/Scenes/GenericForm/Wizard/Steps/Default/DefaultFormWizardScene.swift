// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine

enum DefaultFormWizardState {
    case error(ErrorDisplayable)
    case loading
}

struct DefaultFormWizardScene: Scene {

    let state: DefaultFormWizardState
    let stylistPath: String

    init(state: DefaultFormWizardState, stylistPath: String) {
        self.state = state
        self.stylistPath = stylistPath
    }

    func createViewController() -> FormWizardStepViewController<AnyFormData> {
        return FormWizardStepViewController()
    }

    func configure(controller: FormWizardStepViewController<AnyFormData>, using factory: SceneFactory) {
        let router = DefaultGenericFormRouter(controller: controller, factory: factory)
        let viewModel = DefaultFormWizardViewModel(state: self.state, stylistPath: self.stylistPath, router: router)
        controller.viewModel = viewModel
    }
}
