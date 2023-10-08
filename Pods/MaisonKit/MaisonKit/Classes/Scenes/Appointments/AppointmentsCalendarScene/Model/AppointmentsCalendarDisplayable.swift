// Copyright © 2022 LVMH. All rights reserved.

import Foundation

/// A list of appointments. Usually used in an agenda format where we want to show a set of appointments as well as a calendar.
public struct AppointmentsCalendarDisplayable {
    /// The appointments, divided by date components. Each date will have a timeline section to be displayed.
    /// The earliest and latest dates will define the calendar months limitation.
    public let appointments: [DateComponents: TimelineDisplayable.Section]
    /// The number of indicators that should be displayed for a date in a calendar accompanying the timeline.
    public let numberOfIndicators: [DateComponents: UInt]
    /// The set of available filters for this list.
    public let filters: [FilterData]
    /// The list of selected filters in the appointments. Set this if the list has been filtered in any way.
    /// The filters here should match a subset of the filters in the `filters` parameter.
    public let selectedFilters: SelectedFilters

    /// Creates a new `AppointmentsCalendarDisplayable`. This list contains the list of appointments organised by date and the
    /// list of filters that can be applied to this list.
    /// - Parameters:
    ///   - appointments: The appointments, divided by date components. Each date will have a timeline section to be displayed.
    ///   - numberOfIndicators: The number of indicators that should be displayed for a date in a calendar accompanying the timeline.
    ///   - filters: The set of available filters for this list.
    ///   - selectedFilters: The list of selected filters in the appointments. Set this if the list has been filtered in any way.
    ///   The filters here should match a subset of the filters in the `filters` parameter.
    public init(appointments: [DateComponents: TimelineDisplayable.Section],
                numberOfIndicators: [DateComponents: UInt] = [:],
                filters: [FilterData],
                selectedFilters: SelectedFilters = [:]) {
        self.appointments = appointments
        self.numberOfIndicators = numberOfIndicators
        self.filters = filters
        self.selectedFilters = selectedFilters
    }
}
