// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

/// Possible status of a task and their corresponding UI information used to create the `TaskRow`
public enum TaskStatus {
    /// Ongoing tasks are tasks that are still waiting for completion.
    case ongoing(status: InfoVariant?)
    /// Archived tasks are tasks that are not active anymore.
    case archived(status: ArchivedTaskStatus)
}

extension TaskStatus: Equatable {
    public static func == (lhs: TaskStatus, rhs: TaskStatus) -> Bool {
        switch (lhs, rhs) {
        case (.ongoing(let lhsStatus), .ongoing(let rhsStatus)):
            return lhsStatus == rhsStatus
        case (.archived(let lhsStatus), .archived(let rhsStatus)):
            return lhsStatus == rhsStatus
        default:
            return false
        }
    }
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

    var isCompleted: Bool {
        switch self {
        case .archived(let status):
            switch status.reason {
            case .closed: return false
            case .completed: return true
            }
        case .ongoing: return false
        }
    }

    var isClosed: Bool {
        switch self {
        case .archived(let status):
            switch status.reason {
            case .closed: return true
            case .completed: return false
            }
        case .ongoing: return false
        }
    }
}
