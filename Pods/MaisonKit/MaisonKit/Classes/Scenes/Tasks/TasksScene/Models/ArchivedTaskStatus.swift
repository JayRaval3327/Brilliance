// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// Archived status of a task - contains the reason the status was archived and, if the task can be reopened, will include a number of seconds for which it can still be reopened.
public struct ArchivedTaskStatus {

    public enum Reason {
        /// A completed task is a task that is archived after being completed.
        case completed
        /// A closed thask is a task archived without being completed.
        case closed
    }

    /// The status of this task - completed means the task was done and closed means the task was not done
    public let reason: Reason
    /// The number of seconds that this task is allowed to be reopened for. `nil` means the task cannot be reopened.
    /// This value is only currently relevant in the details section of a task.
    public let remainingTimeToReopen: TimeInterval?

    /// Creates a new `ArchivedTaskStatus`
    /// - Parameters:
    ///   - reason: The reason this task was archived - completed means the task was done and closed means the task was not done
    ///   - remainingTimeToReopen: The number of seconds that this task is allowed to be reopened for. `nil` means the task cannot be reopened. Defaults to `nil`.
    public init(reason: Reason, remainingTimeToReopen: TimeInterval? = nil) {
        self.reason = reason
        self.remainingTimeToReopen = remainingTimeToReopen
    }
}

extension ArchivedTaskStatus: Equatable {
    public static func == (lhs: ArchivedTaskStatus, rhs: ArchivedTaskStatus) -> Bool {
        return lhs.reason == rhs.reason && lhs.remainingTimeToReopen == rhs.remainingTimeToReopen
    }
}
