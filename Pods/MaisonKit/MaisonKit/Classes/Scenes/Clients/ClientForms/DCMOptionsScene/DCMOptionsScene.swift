// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct DCMOptionsScene: Scene {

    private let onCancel: (UIViewController) -> Void
    private let onDone: (AnyFormData, UIViewController) -> Void

    init(onCancel: @escaping (UIViewController) -> Void, onDone: @escaping (AnyFormData, UIViewController) -> Void) {
        self.onCancel = onCancel
        self.onDone = onDone
    }

    func createViewController() -> DCMOptionsViewController {
        return DCMOptionsViewController()
    }

    func configure(controller: DCMOptionsViewController,
                   using factory: SceneFactory) {
        controller.viewModel = DCMOptionsViewModel(onCancel: { [weak controller] in
            guard let controller else { return }
            self.onCancel(controller)
        }, onDone: { [weak controller] params in
            guard let controller else { return }
            self.onDone(params, controller)
        })
        let stylistPath = "clients/create"

        controller.pageControllerFactory = { page, rules, data in
            let scene = FormWizardStepScene(data: data, page: page, rules: rules, stylistPath: stylistPath)
            return factory.createViewController(scene)
        }

        controller.errorControllerFactory = { error in
            return factory.createViewController(DefaultFormWizardScene(state: .error(error),
                                                                       stylistPath: stylistPath))
        }

        controller.loadingControllerFactory = { _ in
            return factory.createViewController(DefaultFormWizardScene(state: .loading, stylistPath: stylistPath))
        }
    }
}
