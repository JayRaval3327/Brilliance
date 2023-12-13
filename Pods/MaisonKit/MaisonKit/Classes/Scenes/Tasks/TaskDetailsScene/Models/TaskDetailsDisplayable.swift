// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// The task details object to be used in the task details scene
public struct TaskDetailsDisplayable {
    /// The task identifier.
    public let id: String
    /// The task date used top present. The date represent the due date for an ongoing task and a completed date for an archived task.
    public let date: Date
    /// The category icon to be presented.
    public let categoryIcon: ImageSource
    /// The category title to be presented.
    public let categoryTitle: String
    /// The status of the task, either ongoing or archived.
    public let taskStatus: TaskStatus
    ///  The task details to be presented.
    public let details: String
    ///  The note associated to this task
    public let note: String?
    /// The advisor to be presented. The advisor represent the assigned advisor for an ongoing task and the closed by for an archived task.
    public let advisor: Advisor?
    /// The custom field view builder to place under the details field
    public let customField: CustomFieldProvider?

    /// Creates an instance of `TaskDetailsDisplayable`
    /// - Parameters:
    ///   - id: The task identifier.
    ///   - date: The task date used top present. The date represent the due date for an ongoing task and a completed date for an archived task.
    ///   - categoryIcon: The category icon to be presented.
    ///   - categoryTitle: The category title to be presented.
    ///   - taskStatus: The status of the task, either ongoing or archived.
    ///   - details: The task details to be presented.
    ///   - note: Optional. The note associated to this task.
    ///   - advisor: Optional. The advisor to be presented. The advisor represent the assigned advisor for an ongoing task and the closed by for an archived task.
    ///   - customField: Optional. The custom field view builder to place under the details field
    public init(id: String,
                date: Date,
                categoryIcon: ImageSource,
                categoryTitle: String,
                taskStatus: TaskStatus,
                details: String,
                note: String?,
                advisor: Advisor? = nil,
                customField: CustomFieldProvider? = nil) {
        self.id = id
        self.date = date
        self.categoryIcon = categoryIcon
        self.categoryTitle = categoryTitle
        self.taskStatus = taskStatus
        self.details = details
        self.note = note
        self.advisor = advisor
        self.customField = customField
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

extension TaskDetailsDisplayable {
    var canReopen: Bool {
        return (self.timeToReopen ?? 0) > 0
    }

    var timeToReopen: TimeInterval? {
        switch self.taskStatus {
        case .archived(let status):
            return status.remainingTimeToReopen
        case .ongoing:
            return nil
        }
    }
}
