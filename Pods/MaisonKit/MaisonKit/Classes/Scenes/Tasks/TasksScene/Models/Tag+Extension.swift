// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

extension Tag {
    private enum Labels {
        static let archivedTaskCompleted = MKLocalizedString("tasks.task-row.archived.completed",
                                                             comment: "The label in a upper right corner of a Task when it's archived and completed")
        static let archivedTaskClosed = MKLocalizedString("tasks.task-row.archived.closed",
                                                          comment: "The label in a upper right corner of a Task when it's archived and closed")
    }

    init?(status: ArchivedTaskStatus?) {
        switch status?.reason {
        case .completed:
            self = Tag(title: Labels.archivedTaskCompleted, variant: .success)
        case .closed:
            self = Tag(title: Labels.archivedTaskClosed, variant: .fail)
        case .none:
            return nil
        }
    }
}
