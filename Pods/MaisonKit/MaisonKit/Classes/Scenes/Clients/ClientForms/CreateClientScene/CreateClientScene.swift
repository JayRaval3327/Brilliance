// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct CreateClientScene: Scene {

    private let onDismiss: (UIViewController, CreateClientResult?) -> Void
    private let formParameters: AnyFormData?

    init(onDismiss: @escaping (UIViewController, CreateClientResult?) -> Void, formParameters: AnyFormData? = nil) {
        self.onDismiss = onDismiss
        self.formParameters = formParameters
    }

    func createViewController() -> CreateClientViewController {
        return CreateClientViewController()
    }

    func configure(controller: CreateClientViewController, using factory: SceneFactory) {
        let router = DefaultCreateClientRouter(controller: controller, factory: factory)
        controller.viewModel = CreateClientViewModel(router: router, onDismiss: { [weak controller, onDismiss] clientResult in
            guard let controller else { return }
            onDismiss(controller, clientResult)
        }, formParameters: self.formParameters)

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
