//  Copyright © 2023 LVMH. All rights reserved.

struct TaskDetailsScene: Scene {

    private let taskID: String

    init(taskID: String) {
        self.taskID = taskID
    }

    func createViewController() -> TaskDetailsViewController {
        return TaskDetailsViewController()
    }

    func configure(controller: TaskDetailsViewController,
                   using factory: SceneFactory) {
        let router = DefaultTaskDetailsRouter(controller: controller, factory: factory)
        let viewModel = TaskDetailsViewModel(taskID: self.taskID, router: router)
        controller.viewModel = viewModel
    }
}
