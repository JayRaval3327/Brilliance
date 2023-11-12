// Copyright © 2023 LVMH. All rights reserved.

import Foundation

class OngoingTasks {
    private enum Labels {
        static let overdueSectionTitle = MKLocalizedString("tasks.ongoing.section.overdue.title",
                                                           comment: "The section title for overdue tasks in the tasks scene")
        static let todaySectionTitle = MKLocalizedString("tasks.ongoing.section.today.title",
                                                         comment: "The section title for today tasks in the tasks scene")
        static let tomorrowSectionTitle = MKLocalizedString("tasks.ongoing.section.tomorrow.title",
                                                            comment: "The section title for tomorrow tasks in the tasks scene")
        static let upcomingSectionTitle = MKLocalizedString("tasks.ongoing.section.upcoming.title",
                                                            comment: "The section title for upcoming tasks in the tasks scene")
    }

    static func getOngoingTasks(tasks: [TaskRowDisplayable],
                                overdueTasks: inout [TaskRowDisplayable],
                                todayTasks: inout [TaskRowDisplayable],
                                tomorrowTasks: inout [TaskRowDisplayable],
                                upcomingTasks: inout [TaskRowDisplayable],
                                loadMore: Bool = false) -> [TasksSection] {
        let overdueID = "overdue"
        let todayID = "today"
        let tomorrowID = "tomorrow"
        let upcomingID = "upcoming"

        tasks.forEach { task in
            if Calendar.current.isDateInToday(task.date) {
                todayTasks.append(task)
            } else if Calendar.current.isDateInTomorrow(task.date) {
                tomorrowTasks.append(task)
            } else if task.date < Date() {
                overdueTasks.append(task)
            } else {
                upcomingTasks.append(task)
            }
        }

        return [
            .init(id: overdueID, title: Labels.overdueSectionTitle, tasks: overdueTasks),
            .init(id: todayID, title: Labels.todaySectionTitle, tasks: todayTasks),
            .init(id: tomorrowID, title: Labels.tomorrowSectionTitle, tasks: tomorrowTasks),
            .init(id: upcomingID, title: Labels.upcomingSectionTitle, tasks: upcomingTasks)
        ].filter { !$0.tasks.isEmpty }
    }
}
