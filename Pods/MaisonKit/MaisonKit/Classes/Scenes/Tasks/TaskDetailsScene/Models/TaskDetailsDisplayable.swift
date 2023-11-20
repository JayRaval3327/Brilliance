// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The task details object to be used in the task details scene
public struct TaskDetailsDisplayable {

    /// The task identifier.
    public let id: String
    /// The task date used top present. The date represent the due date for an ongoing task and a completed date for an archived task.
    public let date: Date
    /// The category icon to present.
    public let categoryIcon: ImageSource
    /// The category title to present.
    public let categoryTitle: String
    /// The status of the task, either ongoing or archived.
    public let taskStatus: TaskStatus
    ///  The task details to present.
    public let details: String
    /// The advisor to present. The advisor represent the assigned advisor for an ongoing task and the closed by for an archived task.
    public let advisor: Advisor?

    /// Creates an instance of `TaskDetailsDisplayable`
    /// - Parameters:
    ///   - id: The task identifier.
    ///   - date: The task date used top present. The date represent the due date for an ongoing task and a completed date for an archived task.
    ///   - categoryIcon: The category icon to present.
    ///   - categoryTitle: The category title to present.
    ///   - taskStatus: The status of the task, either ongoing or archived.
    ///   - details: The task details to present.
    ///   - advisor: Optional. The advisor to present. The advisor represent the assigned advisor for an ongoing task and the closed by for an archived task.
    public init(id: String,
                date: Date,
                categoryIcon: ImageSource,
                categoryTitle: String,
                taskStatus: TaskStatus,
                details: String,
                advisor: Advisor? = nil) {
        self.id = id
        self.date = date
        self.categoryIcon = categoryIcon
        self.categoryTitle = categoryTitle
        self.taskStatus = taskStatus
        self.details = details
        self.advisor = advisor
    }
}

public extension TaskDetailsDisplayable {

    /// The task advisor
    struct Advisor {

        /// The advisor ID
        public let id: String
        /// The advisor name
        public let name: String

        /// Creates an instance of `Advisor`
        /// - Parameters:
        ///   - id: The advisor ID
        ///   - name: The advisor name
        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}
