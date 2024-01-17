// Copyright © 2023 LVMH. All rights reserved.

import MaisonKitUI
/// A widget to display tasks
public struct TasksWidget {

    private enum Labels {
        static let numberOfTasks = MKLocalizedString("tasks.widget.title",
                                                     comment: "The title for the tasks widget. The placeholder is the number of tasks.")
    }

    /// The text to show for the task widget. If you create this widget with the initialiser that only has tasks, the title will be the number of tasks.
    public let title: String
    /// The text to show next to the title.
    public let subtitle: String?
    /// The tasks that will be displayed in the widget.
    public let tasks: [TaskItemData]

    /// Creates a new `TasksWidget`
    /// - Parameter title: The title of the heading of the task widget.
    /// - Parameter subtitle: The subtitle of the heading of the task widget.
    /// - Parameter tasks: The tasks to display in the widget.
    public init(title: String,
                subtitle: String?,
                tasks: [TaskItemData]) {
        self.title = title
        self.subtitle = subtitle
        self.tasks = tasks
    }

    /// Creates a new `TasksWidget` with a title that is the number of tasks
    /// - Parameter tasks: The tasks to display in the widget.
    /// - Parameter totalOngoingTasks: The total number of ongoing tasks.
    public init(tasks: [TaskItemData], totalOngoingTasks: Int) {
        self.title = String(format: Labels.numberOfTasks, totalOngoingTasks)
        self.subtitle = nil
        self.tasks = tasks
    }
}
