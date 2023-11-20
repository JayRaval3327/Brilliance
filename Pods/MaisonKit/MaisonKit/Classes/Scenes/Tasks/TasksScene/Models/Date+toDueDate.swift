// Copyright © 2023 LVMH. All rights reserved.

import Foundation

extension Date {

    // swiftlint:disable line_length
    private enum Labels {
        static let overdueTitle = MKLocalizedString("tasks.task-due-date.value.overdue.title",
                                                    comment: "The due date value for an overdue open task in the tasks scene an in the task details scene")
        static let todayTitle = MKLocalizedString("tasks.task-due-date.value.today.title",
                                                  comment: "The due date value of an open task for today in the tasks scene an in the task details scene")
        static let tomorrowTitle = MKLocalizedString("tasks.task-due-date.value.tomorrow.title",
                                                     comment: "The due date value of an open task for tomorrow in the tasks scene an in the task details scene")
        static let comingDaysTitle = MKLocalizedString("task-details.task-due-date.value.in-coming-days.title",
                                                       comment: "The due date coming days of an open task in the task details scene. The placeholder is the number of the coming due days.")
    }
    // swiftlint:enable line_length

    func toDueDate(showComingDays: Bool) -> String {
        if Calendar.current.isDateInToday(self) {
            return Labels.todayTitle
        } else if Calendar.current.isDateInTomorrow(self) {
            return Labels.tomorrowTitle
        } else if self < Date() {
            return Labels.overdueTitle
        } else {
            if showComingDays {
                let comingDays = Calendar.current.startOfDay(for: Date()).distance(to: self) / (3600 * 24)
                return String(format: Labels.comingDaysTitle, Int(comingDays))
            } else {
                return self.toString(with: .mediumUTC)
            }
        }
    }
}
