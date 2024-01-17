// Copyright © 2023 LVMH. All rights reserved.

import Combine

/// The adapter for tasks module
public protocol TasksAdapter {
    /// Requests for all the tasks
    /// - Parameter filters: a dictionary of filters to apply to the tasks result
    /// - Returns: a publisher with the tasks
    func getAllTasks(filters: SelectedFilters) -> AnyPublisher<Result<TasksDisplayable, ErrorDisplayable>, Error>

    /// Requests for more tasks for a specific tab
    /// - Parameters:
    ///   - tab: The selected tab to get the tasks for
    ///   - cursor: The next cursor for fetching the next tasks page
    ///   - filters: a dictionary of filters to apply to the tasks result
    /// - Returns: a publisher with the next tasks page
    func getMoreTasks(tab: TasksTabType, cursor: String, filters: SelectedFilters?) -> AnyPublisher<Result<TasksTab, ErrorDisplayable>, Error>

    /// Requests for a specific task details
    /// - Parameter taskID: The ID of the task to fetch the data
    /// - Returns: a publisher with the task details
    func getTaskDetails(taskID: String) -> AnyPublisher<Result<TaskDetailsDisplayable, ErrorDisplayable>, Error>

    /// Update task status it can be `completed`,  `closed` or `ongoing`.
    /// - Parameter taskID: The ID of the task to be updated.
    /// - Parameter status: Used to set the task status.
    /// - Returns: a `Future` which will complete with no result if successful, or an error
    func updateTaskStatus(taskID: String, status: TaskStatusUpdate) -> Future<Void, ErrorDisplayable>
    /// Requests for updating note inside a task
    /// - Parameters:
    ///   - taskID: The ID of the task to fetch the data
    ///   - text: The text content to update in the note
    /// - Returns: A `Future` which will complete with no result if successful, or an error
    func updateTaskNote(taskID: String, text: String) -> Future<Void, ErrorDisplayable>
}

// Status for task update
public enum TaskStatusUpdate {
    // an onging tasks
    case open
    // an archived task with closed status
    case close
    // an archived task with completed status
    case complete
}
