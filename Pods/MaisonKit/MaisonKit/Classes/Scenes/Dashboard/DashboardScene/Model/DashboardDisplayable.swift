// Copyright © 2020 LVMH. All rights reserved.

import Foundation

/// A displayable to represent the dashboard data.
public struct DashboardDisplayable {
    /// The sections of Dashboard elements to present.
    public let sections: [Section]
    /// The filters the user can filter by to show.
    public let filters: [FilterData]
    /// The selected filters for these dashboard rows data.
    public let selectedFilters: SelectedFilters

    /// `Section` describes a section of the DashboardDisplayable object.
    public struct Section {
        /// The title of the section.
        public let title: String?
        /// All the `rows` stat items present inside the section.
        public let items: [any StatItemDisplayView]

        /// /// A section of the `DashboardDisplayable` object.
        /// - Parameters:
        ///   - title: The title of the section that will be readable in the `Heading`.
        ///   - items: All the `rows` stat items present inside the section.
        public init(title: String?, items: [any StatItemDisplayView]) {
            self.title = title
            self.items = items
        }
    }

    /// Creates a new `DashboardDisplayable` with only one section to be used in dashboard screen.
    /// - Parameters:
    ///   - title: The dashboard row items to show depends of the selected filters.
    ///   - items: The dashboard items to show depends of the selected filters.
    ///   - filters: The filters the user can filter by to show.
    ///   - selectedFilters: The selected filters for these dashboard rows data.
    public init(title: String, items: [any StatItemDisplayView], filters: [FilterData], selectedFilters: SelectedFilters) {
        self.sections = [Section(title: title, items: items)]
        self.filters = filters
        self.selectedFilters = selectedFilters
    }

    /// Creates a new `DashboardDisplayable` with any number of sections to be used in dashboard screen.
    /// - Parameters:
    ///   - sections: The dashboard sections each one of them containing rows of items to show depending on the selected filters.
    ///   - filters: The filters the user can filter by to show.
    ///   - selectedFilters: The selected filters for these dashboard rows data.
    public init(sections: [Section], filters: [FilterData], selectedFilters: SelectedFilters) {
        self.sections = sections
        self.filters = filters
        self.selectedFilters = selectedFilters
    }
}
