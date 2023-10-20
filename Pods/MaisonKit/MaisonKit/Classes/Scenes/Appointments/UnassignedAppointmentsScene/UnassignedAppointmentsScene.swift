//  Copyright © 2023 LVMH. All rights reserved.

struct UnassignedAppointmentsScene: Scene {

    func createViewController() -> UnassignedAppointmentsViewController {
        return UnassignedAppointmentsViewController()
    }

    func configure(controller: UnassignedAppointmentsViewController,
                   using factory: SceneFactory) {
        let router = UnassignedAppointmentsRouter(controller: controller, factory: factory)
        let viewModel = UnassignedAppointmentsViewModel(router: router)
        controller.viewModel = viewModel
    }
}
