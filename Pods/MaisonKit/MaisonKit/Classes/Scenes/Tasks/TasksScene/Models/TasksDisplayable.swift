// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The dispayable for presenting the tasks scene
public struct TasksDisplayable {

    /// The ongoing tasks to present under the ongoing tab
    public let ongoingTasks: TasksTab
    /// The archvied tasks to present under the archvied tab
    public let archivedTasks: TasksTab

    /// Creates a new instance of `TasksDisplayable`
    /// - Parameters:
    ///   - ongoingTasks: The ongoing tasks to present under the ongoing tab
    ///   - archivedTasks: The archvied tasks to present under the archvied tab
    public init(ongoingTasks: TasksTab,
                archivedTasks: TasksTab) {
        self.ongoingTasks = ongoingTasks
        self.archivedTasks = archivedTasks
    }
}
