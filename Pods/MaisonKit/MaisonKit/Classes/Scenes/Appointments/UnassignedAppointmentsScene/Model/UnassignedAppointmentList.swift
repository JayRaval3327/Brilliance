// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A list of appointments. Usually used in an agenda format where we want to show a set of appointments as well as a calendar.
public struct UnassignedAppointmentsList {
    /// The unassigned appointments, divided by date components. Each date will have a timeline section to be displayed.
    public let unassignedAppointments: [TimelineDisplayable.Section]
    /// The set of available filters for this list.
    public let filters: [FilterData]
    /// The list of selected filters in the appointments. Set this if the list has been filtered in any way.
    /// The filters here should match a subset of the filters in the `filters` parameter.
    public let selectedFilters: SelectedFilters

    /// Creates a new `UnassignedAppointmentsList`. This list contains the list of appointments organised by date and the
    /// list of filters that can be applied to this list.
    /// - Parameters:
    ///   - unassignedAppointments: The unassigned appointments, divided by date components. Each date will have a timeline section to be displayed.
    ///   - filters: The set of available filters for this list.
    ///   - selectedFilters: The list of selected filters in the appointments. Set this if the list has been filtered in any way.
    ///   The filters here should match a subset of the filters in the `filters` parameter.
    public init(unassignedAppointments: [TimelineDisplayable.Section],
                filters: [FilterData] = [],
                selectedFilters: SelectedFilters = [:]) {
        self.unassignedAppointments = unassignedAppointments
        self.filters = filters
        self.selectedFilters = selectedFilters
    }
}
