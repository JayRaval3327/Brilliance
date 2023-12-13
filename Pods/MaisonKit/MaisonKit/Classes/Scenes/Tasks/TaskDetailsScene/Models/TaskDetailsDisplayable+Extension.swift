// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import SwiftUI

// swiftlint:disable function_parameter_count
public extension TaskDetailsDisplayable {

    /// Creates an instance of `TaskDetailsDisplayable` for an Ongoing Task.
    /// - Parameters:
    ///   - id: The task identifier.
    ///   - dueDate: The task due date to be presented.
    ///   - categoryIcon: The category icon to be presented.
    ///   - categoryTitle: The category title to be presented.
    ///   - taskStatus: The variant used to visually indicate the status the ongoing task is in.
    ///   - details: The task details to be presented.
    ///   - note: The note associated to this task.
    ///   - advisor: The assigned task advisor to be presented.
    ///   - customField: Optional. The custom field view builder to place under the details field.
    /// - Returns: a new `TaskDetailsDisplayable` representing an ongoing task
    static func ongoing(id: String,
                        dueDate: Date,
                        categoryIcon: ImageSource,
                        categoryTitle: String,
                        taskStatus: InfoVariant?,
                        details: String,
                        note: String?,
                        advisor: Advisor? = nil,
                        customField: CustomFieldProvider? = nil) -> Self {
        TaskDetailsDisplayable(id: id,
                               date: dueDate,
                               categoryIcon: categoryIcon,
                               categoryTitle: categoryTitle,
                               taskStatus: .ongoing(status: taskStatus),
                               details: details,
                               note: note,
                               advisor: advisor,
                               customField: customField)
    }

    /// Creates an instance of `TaskDetailsDisplayable` for an Archived Task.
    /// - Parameters:
    ///   - id: The task identifier.
    ///   - completedDate: The task completed date to be presented.
    ///   - categoryIcon: The category icon to be presented.
    ///   - categoryTitle: The category title to be presented.
    ///   - taskStatus: The status that the archived task is in.
    ///   - details: The task details to be presented.
    ///   - note: The note associated to this task.
    ///   - advisor: The advisor that has closed the task to be presented.
    ///   - customField: Optional. The custom field view builder to place under the details field.
    /// - Returns: a new `TaskDetailsDisplayable` representing an archived task
    static func archived(id: String,
                         completedDate: Date,
                         categoryIcon: ImageSource,
                         categoryTitle: String,
                         taskStatus: ArchivedTaskStatus,
                         details: String,
                         note: String?,
                         advisor: Advisor? = nil,
                         customField: CustomFieldProvider? = nil) -> Self {
        TaskDetailsDisplayable(id: id,
                               date: completedDate,
                               categoryIcon: categoryIcon,
                               categoryTitle: categoryTitle,
                               taskStatus: .archived(status: taskStatus),
                               details: details,
                               note: note,
                               advisor: advisor,
                               customField: customField)
    }
}
// swiftlint:enable function_parameter_count
