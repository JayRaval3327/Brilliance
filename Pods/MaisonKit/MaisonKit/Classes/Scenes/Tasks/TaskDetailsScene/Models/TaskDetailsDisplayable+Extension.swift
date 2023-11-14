// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

// swiftlint:disable function_parameter_count
public extension TaskDetailsDisplayable {

    /// Creates an instance of `TaskDetailsDisplayable` for an Ongoing Task.
    /// - Parameters:
    ///   - id: The task identifier.
    ///   - dueDate: The task due dateto present.
    ///   - categoryIcon: The category icon to present.
    ///   - categoryTitle: The category title to present.
    ///   - taskStatus: The variant used to visually indicate the status the ongoing task is in.
    ///   - details: The task details to present.
    ///   - advisor: The assigned task advisor to present.
    /// - Returns: a new `TaskDetailsDisplayable` representing an ongoing task
    static func ongoing(id: String,
                        dueDate: Date,
                        categoryIcon: ImageSource,
                        categoryTitle: String,
                        taskStatus: InfoVariant?,
                        details: String,
                        advisor: Advisor? = nil) -> Self {
        TaskDetailsDisplayable(id: id,
                               date: dueDate,
                               categoryIcon: categoryIcon,
                               categoryTitle: categoryTitle,
                               taskStatus: .ongoing(status: taskStatus),
                               details: details,
                               advisor: advisor)
    }

    /// Creates an instance of `TaskDetailsDisplayable` for an Archived Task.
    /// - Parameters:
    ///   - id: The task identifier.
    ///   - completedDate: The task completed date to present.
    ///   - categoryIcon: The category icon to present.
    ///   - categoryTitle: The category title to present.
    ///   - taskStatus: The status that the archived task is in.
    ///   - details: The task details to present.
    ///   - advisor: The advisor that has closed the task to present.
    /// - Returns: a new `TaskDetailsDisplayable` representing an ongoing task
    static func archived(id: String,
                         completedDate: Date,
                         categoryIcon: ImageSource,
                         categoryTitle: String,
                         taskStatus: ArchivedTaskStatus,
                         details: String,
                         advisor: Advisor? = nil) -> Self {
        TaskDetailsDisplayable(id: id,
                               date: completedDate,
                               categoryIcon: categoryIcon,
                               categoryTitle: categoryTitle,
                               taskStatus: .archived(status: taskStatus),
                               details: details,
                               advisor: advisor)
    }
}
// swiftlint:enable function_parameter_count
