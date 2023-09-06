//  Copyright © 2022 LVMH. All rights reserved.

struct EditClientWizardScene: Scene {

    private let clientID: String
    private let onCancel: (UIViewController) -> Void
    private let onSuccess: (UIViewController) -> Void

    init(clientID: String,
         onCancel: @escaping (UIViewController) -> Void,
         onSuccess: @escaping (UIViewController) -> Void) {
        self.clientID = clientID
        self.onCancel = onCancel
        self.onSuccess = onSuccess
    }

    func createViewController() -> EditClientWizardViewController {
        return EditClientWizardViewController()
    }

    func configure(controller: EditClientWizardViewController,
                   using factory: SceneFactory) {
        let router = DefaultEditClientWizardRouter(controller: controller, factory: factory)
        let viewModel = EditClientWizardViewModel(clientID: self.clientID, router: router, onCancel: { [weak controller] in
            guard let controller = controller else { return }
            self.onCancel(controller)
        }, onSuccess: { [weak controller] in
            guard let controller = controller else { return }
            self.onSuccess(controller)
        })
        controller.viewModel = viewModel

        let stylistPath = "clients/create"

        controller.pageControllerFactory = { page, rules, data in
            let scene = FormWizardStepScene(data: data, page: page, rules: rules, stylistPath: stylistPath)
            return factory.createViewController(scene)
        }

        controller.errorControllerFactory = { error in
            let errorState: DefaultFormWizardState = .error(error)
            return factory.createViewController(DefaultFormWizardScene(state: errorState,
                                                                       stylistPath: stylistPath))
        }

        controller.loadingControllerFactory = { _ in
            return factory.createViewController(DefaultFormWizardScene(state: .loading, stylistPath: stylistPath))
        }
    }
}
