//  Copyright © 2023 LVMH. All rights reserved.

struct TasksScene: Scene {

    init() {}

    func createViewController() -> TasksViewController {
        return TasksViewController()
    }

    func configure(controller: TasksViewController,
                   using factory: SceneFactory) {
        let router = DefaultTasksRouter(controller: controller, factory: factory)
        let viewModel = TasksViewModel(router: router)
        controller.viewModel = viewModel
    }
}
