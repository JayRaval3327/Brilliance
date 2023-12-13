// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The tab content for presenting in the tasks scene
public struct TasksTab {

    /// The tasks to present under the tab
    public let tasks: [TaskRowDisplayable]
    /// The next cursor should be sent for fetching the next tasks page
    public let nextCursor: String?

    /// Creates a new `TasksTab`
    /// - Parameters:
    ///   - tasks: The tasks to present under the tab
    ///   - nextCursor: The next cursor should be sent for fetching the next tasks page
    public init(tasks: [TaskRowDisplayable], nextCursor: String? = nil) {
        self.tasks = tasks
        self.nextCursor = nextCursor
    }
}
