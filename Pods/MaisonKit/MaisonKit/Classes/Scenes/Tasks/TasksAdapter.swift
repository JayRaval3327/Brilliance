// Copyright © 2023 LVMH. All rights reserved.

import Combine

/// The adapter for tasks module
public protocol TasksAdapter {
    /// Requests for all the tasks
    /// - Returns: a publisher with the tasks
    func getAllTasks() -> AnyPublisher<Result<TasksDisplayable, ErrorDisplayable>, Error>

    /// Requests for more tasks for a specific tab
    /// - Parameters:
    ///   - tab: The selected tab to get the tasks for
    ///   - cursor: The next cursor for fetching the next tasks page
    /// - Returns: a publisher with the next tasks page
    func getMoreTasks(tab: TasksTabType, cursor: String) -> AnyPublisher<Result<TasksTab, ErrorDisplayable>, Error>
}
