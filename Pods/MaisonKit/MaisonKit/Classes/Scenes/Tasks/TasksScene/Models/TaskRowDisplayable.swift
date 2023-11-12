// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The task row struct
public struct TaskRowDisplayable: Identifiable {

    /// The task identifier
    public let id: String
    /// The task due date for sorting the items
    public let date: Date
    /// The task row view to present in the list
    public let cellCreation: () -> any View

    /// Creates an instance of `TaskRowDisplayable` with the `cellCreation` view builder parameter.
    /// - Parameters:
    ///   - id: The task identifier
    ///   - date: The task date for sorting the items
    ///   - cellCreation: The task row view to present in the list
    public init<Row: View>(id: String,
                           date: Date,
                           cellCreation: @escaping () -> Row) {
        self.id = id
        self.date = date
        self.cellCreation = cellCreation
    }

    /// Creates an instance of `TaskRowDisplayable`
    /// - Parameters:
    ///   - id: The task identifier
    ///   - dueDate: The task due date for presenting in the row and for sorting the items
    ///   - title: The task title  to present in the row
    ///   - icon: The icon identifier to present in the row
    ///   - client: Optional. The related client name to present in the row
    public init(id: String,
                dueDate: Date,
                title: String,
                icon: StylistIdentifier,
                client: String? = nil) {
        self.id = id
        self.date = dueDate
        self.cellCreation = {
            TaskRowView(dueDate: dueDate,
                        icon: icon,
                        title: title,
                        client: client)
        }
    }
}
