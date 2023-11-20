//  Copyright © 2023 LVMH. All rights reserved.

public protocol TasksRouter {

    /// Presents the task details scene
    /// - Parameter taskID: The ID of the task to present
    func presentTaskDetails(taskID: String)

}

final class DefaultTasksRouter: Router<TasksViewController>, TasksRouter {

    func presentTaskDetails(taskID: String) {
        let scene = self.factory.retrieveScene(with: TaskDetailsRouteDescriptor(taskID: taskID))
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }

}
