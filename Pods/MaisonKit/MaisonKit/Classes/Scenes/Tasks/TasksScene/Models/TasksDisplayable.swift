// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The dispayable for presenting the tasks scene
public struct TasksDisplayable {

    /// The ongoing tasks to present under the ongoing tab
    public let ongoingTasks: TasksTab
    /// The archvied tasks to present under the archvied tab
    public let archivedTasks: TasksTab
    /// The filters the user can filter by to show
    public let filters: [FilterData]
    /// The selected filters for these tasks data
    public let selectedFilters: SelectedFilters

    /// Creates a new instance of `TasksDisplayable`
    /// - Parameters:
    ///   - ongoingTasks: The ongoing tasks to present under the ongoing tab
    ///   - archivedTasks: The archvied tasks to present under the archvied tab
    ///   - filters: The filters the user can filter by to show
    ///   - selectedFilters: The selected filters for these tasks data
    public init(ongoingTasks: TasksTab,
                archivedTasks: TasksTab,
                filters: [FilterData],
                selectedFilters: SelectedFilters) {
        self.ongoingTasks = ongoingTasks
        self.archivedTasks = archivedTasks
        self.filters = filters
        self.selectedFilters = selectedFilters
    }
}
