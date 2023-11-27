// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

extension TaskDetailsDisplayable {

    // swiftlint:disable line_length
    private enum Labels {
        static let openTaskDueDate = MKLocalizedString("task-details.due-date.message",
                                                       comment: "The message to show for an open task. The placeholder is the due date.")
        static let openTaskDateValue = MKLocalizedString("task-details.due-date.value",
                                                         comment: "The due date value to show for an open task. The placeholder is the due date coming days (today/tomorrow/in X days)")
        static let youCA = MKLocalizedString("task-details.client-advisor.you.title",
                                             comment: "The advisor name when it's the connected advisor for putting inside bottom message in the task details scene.")
        static let openTaskMessage = MKLocalizedString("task-details.open-task.message",
                                                       comment: "The message to show for an open task. The placeholder is the client advisor.")
        static let completedTaskDate = MKLocalizedString("task-details.completed-date.message",
                                                         comment: "The message to show for a completed task in the bottom of the task details scene. The first placeholder is the completed date. The second placeholder is the client advisor.")
        static let closedTaskDate = MKLocalizedString("task-details.closed-date.message",
                                                      comment: "The message to show for a closed task in the bottom of the task details scene. The first placeholder is the closed date. The second placeholder is the client advisor.")
    }
    // swiftlint:enable line_length

    var headingSubtitle: String? {
        guard case .ongoing = self.taskStatus else {
            return nil
        }
        let dateString = self.date.toString(with: .weekdayDayAndMonthUTC)
        return String(format: Labels.openTaskDueDate, dateString)
    }

    var headingInfo: Info {
        switch self.taskStatus {
        case .ongoing(let status):
            return Info(infoValue: String(format: Labels.openTaskDateValue, self.date.toDueDate(showComingDays: true)),
                        variant: status)
        case .archived(let status):
            switch status.reason {
            case .completed:
                return Info.completedTask
            case .closed:
                return Info.closedTask
            }
        }
    }

    var bottomMessage: String {
        let advisorName = {
            if let advisor, advisor.id != MaisonKitUser.currentLoggedInUser?.id {
                return advisor.name
            } else {
                return Labels.youCA
            }
        }()
        switch self.taskStatus {
        case .ongoing:
            return String(format: Labels.openTaskMessage, advisorName)
        case .archived(let status):
            let dateString = self.date.toString(with: .weekdayDayAndMonthUTC)
            switch status.reason {
            case .completed:
                return String(format: Labels.completedTaskDate, dateString, advisorName)
            case .closed:
                return String(format: Labels.closedTaskDate, dateString, advisorName)
            }
        }
    }
}
