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
        let viewModel = TaskDetailsViewModel(taskID: self.taskID)
        controller.viewModel = viewModel
    }
}
