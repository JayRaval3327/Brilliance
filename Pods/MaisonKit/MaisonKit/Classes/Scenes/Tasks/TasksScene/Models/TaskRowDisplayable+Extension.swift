// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

extension TaskStatus {
    private enum Labels {
        static let dueDateTitle = MKLocalizedString("tasks.task-row.info-label.due.title",
                                                    comment: "The due date title for ongoing tasks row in the tasks scene")
        static let closedDateTitle = MKLocalizedString("tasks.task-row.tag.close.title",
                                                       comment: "The closed date title for archived closed tasks row in the tasks scene")
        static let completedDateTitle = MKLocalizedString("tasks.task-row.tag.completed.title",
                                                          comment: "The completed date title for archived completed tasks row in the tasks scene")
    }

    /// Return the task status in case of an archived task
    var archivedTaskStatus: ArchivedTaskStatus? {
        switch self {
        case .ongoing:
            return nil
        case .archived(let status):
            return status
        }
    }

    /// Return the status of a TaskRowDisplayable if the task is Ongoing
    var ongoingTaskStatus: InfoVariant? {
        switch self {
        case .ongoing(let status):
            return status
        case .archived:
            return nil
        }

    }

    /// Return the label that preceed the date of a TaskRowDisplayable depending on the task status
    var infoTitle: String {
        switch self {
        case .ongoing:
            return Labels.dueDateTitle
        case .archived(let status):
            switch status.reason {
            case .completed:
                return Labels.completedDateTitle
            case .closed:
                return Labels.closedDateTitle
            }
        }
    }

    /// Return the label that indicate the due status of a TaskRowDisplayable depending on the task status
    /// - Parameter date: the date the task is due
    /// - Returns: a string to show in the info component
    func getInfoValue(date: Date) -> String {
        switch self {
        case .ongoing:
            return date.toDueDate(showComingDays: false)
        case .archived:
            return date.toString(with: .mediumUTC)
        }
    }
}

// swiftlint:disable function_parameter_count
public extension TaskRowDisplayable {
    /// Return an instance of `TaskRowDisplayable` for an Ongoing Task.
    /// - Parameters:
    ///   - id: The task identifier.
    ///   - dueDate: The task due date for presenting in the row and for sorting.
    ///   - categoryIcon: The leading icon `ImageSource` of the TaskRow.
    ///   - categoryTitle: The task category title for presenting in the row.
    ///   - taskStatus: The variant used to visually indicate the status the ongoing task is in.
    ///   - client: `Optional`. The related client name to present in the row
    /// - Returns: a new `TaskRowDisplayable` representing an ongoing task
    static func ongoing(id: String,
                        dueDate: Date,
                        categoryIcon: ImageSource,
                        categoryTitle: String,
                        taskStatus: InfoVariant?,
                        client: String?) -> Self {
        TaskRowDisplayable(id: id,
                           date: dueDate,
                           categoryIcon: categoryIcon,
                           categoryTitle: categoryTitle,
                           taskStatus: TaskStatus.ongoing(status: taskStatus),
                           client: client)
    }
    /// Return an instance of `TaskRowDisplayable` for an Archived Task.
    /// - Parameters:
    ///   - id: The task identifier.
    ///   - completedDate: The task completed date for presenting in the row and for sorting.
    ///   - categoryIcon: The leading icon `ImageSource` of the TaskRow.
    ///   - categoryTitle: The task category title for presenting in the row.
    ///   - taskStatus: The status that the archived task is in.
    ///   - client: `Optional`. The related client name to present in the row
    /// - Returns: a new `TaskRowDisplayable` representing an archived task
    static func archived(id: String,
                         completedDate: Date,
                         categoryIcon: ImageSource,
                         categoryTitle: String,
                         taskStatus: ArchivedTaskStatus,
                         client: String?) -> Self {
        TaskRowDisplayable(id: id,
                           date: completedDate,
                           categoryIcon: categoryIcon,
                           categoryTitle: categoryTitle,
                           taskStatus: TaskStatus.archived(status: taskStatus),
                           client: client)
    }
}
// swiftlint:enable function_parameter_count

extension InfoVariant: Equatable { }
