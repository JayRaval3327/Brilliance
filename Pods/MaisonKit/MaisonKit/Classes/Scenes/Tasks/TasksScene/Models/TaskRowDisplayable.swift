// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI
import MaisonKitUI

/// The task row struct
public struct TaskRowDisplayable: Identifiable {

    private enum Labels {
        static let clientTitle = MKLocalizedString("tasks.task-row.client.title",
                                                   comment: "The client title for task row in the tasks scene")
    }

    /// The task identifier
    public let id: String
    /// The task date for sorting the items.
    public let date: Date
    /// The task row view to present in the list
    public let cellCreation: () -> any View

    /// Creates an instance of `TaskRowDisplayable` with the `cellCreation` view builder parameter.
    /// - Parameters:
    ///   - id: The task identifier.
    ///   - date: The task date used for sorting.
    ///   - cellCreation: The task row view to present in the list.
    public init<Row: View>(id: String,
                           date: Date,
                           cellCreation: @escaping () -> Row) {
        self.id = id
        self.date = date
        self.cellCreation = cellCreation
    }

    /// Creates an instance of `TaskRowDisplayable` with Date and Client informations.
    /// - Parameters:
    ///   - id: The task identifier.
    ///   - date: The task date used for presentation and for sorting. The date represent the due date for an ongoing task and a completed date for an archived task.
    ///   - categoryIcon: The leading icon `ImageSource` of the TaskRow.
    ///   - categoryTitle: The task category title for presenting in the row.
    ///   - taskStatus: The status of the task, either ongoing or archived.
    ///   - client: `Optional`. The related client name to present in the row
    public init(id: String,
                date: Date,
                categoryIcon: ImageSource,
                categoryTitle: String,
                taskStatus: TaskStatus,
                client: String?) {
        self.id = id
        self.date = date
        self.cellCreation = {
            TaskRow(leadingIcon: categoryIcon,
                    title: categoryTitle,
                    info: [
                        InfoData(label: taskStatus.infoTitle,
                                 value: taskStatus.getInfoValue(date: date),
                                 variant: taskStatus.ongoingTaskStatus),
                        client.map { InfoData(label: Labels.clientTitle, value: $0) }
                    ].compactMap({ $0 }),
                    trailingViews: [
                        Tag(status: taskStatus.archivedTaskStatus)?.tagStyle(.secondary)
                    ].compactMap { $0 },
                    trailingIcon: .styledImage(identifier: "icon-right"),
                    variant: taskStatus.archivedTaskStatus != nil ? .completed : nil)
        }
    }
}
