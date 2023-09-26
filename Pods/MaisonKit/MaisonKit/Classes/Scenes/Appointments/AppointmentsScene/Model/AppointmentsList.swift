// Copyright © 2022 LVMH. All rights reserved.

import Foundation

/// A list of appointments. Usually used in an agenda format where we want to show a set of appointments as well as a calendar.
public struct AppointmentsList {
    /// The appointments, divided by date components. Each date will have a timeline section to be displayed.
    public let appointments: [DateComponents: AppointmentsSection]
    /// The set of available filters for this list.
    public let filters: [FilterData]
    /// The list of selected filters in the appointments. Set this if the list has been filtered in any way.
    /// The filters here should match a subset of the filters in the `filters` parameter.
    public let selectedFilters: SelectedFilters

    /// Creates a new `AppointmentsList`. This list contains the list of appointments organised by date and the
    /// list of filters that can be applied to this list.
    /// - Parameters:
    ///   - appointments: The appointments, divided by date components.
    ///    Each date will have an appointment section to be displayed which will also include the number of indicators per date component.
    ///   - filters: The set of available filters for this list.
    ///   - selectedFilters: The list of selected filters in the appointments. Set this if the list has been filtered in any way.
    ///   The filters here should match a subset of the filters in the `filters` parameter.
    public init(appointments: [DateComponents: AppointmentsSection],
                filters: [FilterData],
                selectedFilters: SelectedFilters = [:]) {
        self.appointments = appointments
        self.filters = filters
        self.selectedFilters = selectedFilters
    }

    /// Creates a new `AppointmentsList`. This list contains the list of appointments organised by date and the
    /// list of filters that can be applied to this list.
    /// - Parameters:
    ///   - appointments: The appointments, divided by date components. Each date will have a timeline section to be displayed.
    ///   - filters: The set of available filters for this list.
    ///   - selectedFilters: The list of selected filters in the appointments. Set this if the list has been filtered in any way.
    ///   The filters here should match a subset of the filters in the `filters` parameter.
    public init(appointments: [DateComponents: TimelineDisplayable.Section],
                filters: [FilterData],
                selectedFilters: SelectedFilters = [:]) {
        self.appointments = appointments.mapValues { value in
            return AppointmentsSection(appointments: value, numberOfIndicators: 0)
        }
        self.filters = filters
        self.selectedFilters = selectedFilters
    }
}
