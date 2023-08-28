//  Copyright © 2023 LVMH. All rights reserved.

struct AppointmentsContainerScene: Scene {

    init() {}

    func createViewController() -> AppointmentsContainerViewController {
        return AppointmentsContainerViewController()
    }

    func configure(controller: AppointmentsContainerViewController,
                   using factory: SceneFactory) {
        let router = DefaultAppointmentsContainerRouter(controller: controller, factory: factory)
        let viewModel = AppointmentsContainerViewModel(router: router)
        controller.viewModel = viewModel
    }
}
