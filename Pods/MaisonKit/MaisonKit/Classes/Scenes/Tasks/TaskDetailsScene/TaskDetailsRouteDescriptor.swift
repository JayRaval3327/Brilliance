//  Copyright © 2023 LVMH. All rights reserved.

public struct TaskDetailsRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "TaskDetailsRouteDescriptor"

    /// The task ID to retrieve the data for
    public let taskID: String

    /// Creates a new `TaskDetailsRouteDescriptor`
    /// - Parameter taskID: The task ID to retrieve the data for
    public init(taskID: String) {
        self.taskID = taskID
    }
}
