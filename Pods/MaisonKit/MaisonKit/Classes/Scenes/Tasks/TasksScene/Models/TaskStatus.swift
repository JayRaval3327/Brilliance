// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

/// Possible archived status of a task
public enum ArchivedTaskStatus {
    /// A completed task is a task that is archived after being completed.
    case completed
    /// A closed thask is a task archived without being completed.
    case closed
}

/// Possible status of a task and their corresponding UI information used to create the `TaskRow`
public enum TaskStatus: Equatable {
    /// Ongoing tasks are tasks that are still waiting for completion.
    case ongoing(status: InfoVariant?)
    /// Archived tasks are tasks that are not active anymore.
    case archived(status: ArchivedTaskStatus)
}

extension TaskStatus {
    var isOngoing: Bool {
        if case .ongoing = self {
            return true
        }
        return false
    }

    var isArchived: Bool {
        if case .archived = self {
            return true
        }
        return false
    }
}
