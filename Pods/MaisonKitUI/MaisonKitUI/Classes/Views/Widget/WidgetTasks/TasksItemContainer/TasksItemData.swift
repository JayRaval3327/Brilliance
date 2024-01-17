// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public struct TaskItemData: Identifiable {

    public let id: String
    // The icon will describe the task.
    public let leadingIcon: ImageSource
    // The title of the task.
    public let title: String
    // The date of the task it can be today, tomorrow, upcoming or overdue.
    public let dateInfo: InfoData
    // The client info will be displayed on the right of the date.
    public let clientInfo: InfoData

    /// Creates ne `TaskItemData`
    /// - Parameters:
    ///   - id: The identifier of the task.
    ///   - leadingIcon: The icon will describe the task.
    ///   - title: The title of the task.
    ///   - dateInfo: The date of the task it can be today, tomorrow, upcoming or overdue.
    ///   - clientInfo: The client info will be displayed on the right of the date.
    public init(id: String,
                leadingIcon: ImageSource,
                title: String,
                dateInfo: InfoData,
                clientInfo: InfoData) {
        self.id = id
        self.leadingIcon = leadingIcon
        self.title = title
        self.dateInfo = dateInfo
        self.clientInfo = clientInfo
    }
}
