// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import Combine

/// An adapter protocol for appointments
public protocol AppointmentsAdapter {

    /// Asks the implementer to create an appointment with the given data.
    /// - Parameter data: the data for book the appointment
    /// - Returns: a `Future`  which will complete with appointment ID if successful, or an error
    func createAppointment(data: BookAppointmentDisplayable) -> Future<String, ErrorDisplayable>

    /// Requests the store options to show in the appointment form
    /// - Returns: a publisher with the appointment store options
    func getAppointmentStoreOptions() -> AnyPublisher<Result<[SelectionListItem], ErrorDisplayable>, Error>

    /// Requests the appointment type options to show in the appointment form
    /// - Parameter storeID: the store id the options should be related to
    /// - Returns: a publisher with the appointment type options
    func getAppointmentTypeOptions(storeID: String) -> AnyPublisher<Result<[SelectionListItem], ErrorDisplayable>, Error>

    /// Requests the service options to show in the appointment form
    /// - Parameters:
    ///   - storeID: the store id the options should be related to
    ///   - advisorID: the advisor id the options should be related to
    /// - Returns: a publisher with the appointment service options
    func getAppointmentServiceOptions(storeID: String, advisorID: String?) -> AnyPublisher<Result<[SelectionListItem], ErrorDisplayable>, Error>

    /// Requests the available time slots to show in the appointment form
    /// - Parameters:
    ///   - storeID: the store id the slots should be related to
    ///   - serviceID: the service id the slots should be related to
    ///   - advisorID: the advisor id the options should be related to
    /// - Returns: a publisher with the available slots to book an appointment on
    func getAvailableSlots(storeID: String, serviceID: String, advisorID: String?) -> AnyPublisher<Result<[Date: [CalendarSlot]], ErrorDisplayable>, Error>

    /// Requests the available advisors for a given store
    /// - Parameter storeID: the ID of the store for which to fetch advisors
    /// - Returns: A publisher with the avaialble advisors to book an appointment with
    func getAvailableAdvisors(storeID: String) -> AnyPublisher<Result<[SelectedAvatar], ErrorDisplayable>, Error>

    /// Requests the appointment details
    /// - Parameter appointmentID: the appointment id
    /// - Returns: a publisher with the appointment details
    func getAppointmentDetails(appointmentID: String) -> AnyPublisher<Result<AppointmentDetailsDisplayable, ErrorDisplayable>, Error>

    /// Requests the appointments
    /// - Parameter selectedFilters: The list of filters that the user has selected to filter the appointments list by.
    /// - Returns: a publisher with the the filtered list of appointments
    func getAppointments(selectedFilters: SelectedFilters) -> AnyPublisher<Result<AppointmentsList, ErrorDisplayable>, Error>

    /// Asks the implementer to cancel an appointment with the given appointment ID.
    /// - Parameter appointmentID: the appointment id
    /// - Returns: a `Future` which will complete with no result if successful, or an error
    func cancelAppointment(appointmentID: String) -> Future<Void, ErrorDisplayable>

    /// Asks the implementer to edit the appointment notes.
    /// - Parameter appointmentID: the appointment id
    /// - Parameter notes: the appointment notes to update
    /// - Returns: a `Future` which will complete with no result if successful, or an error
    func editAppointment(appointmentID: String, notes: String) -> Future<Void, ErrorDisplayable>

    /// Requests the preview of unassigned and future appointments
    /// - Returns: a publisher with the appointments
    func getUnassignedAndFutureAppointments() -> AnyPublisher<Result<AppointmentsContainerDisplayable, ErrorDisplayable>, Error>

    // MARK: - Outreach from appointments

    /// Asks the adapter to retrieve the available channels for a given client ID in the context of booking an appointment.
    /// This usually means to retrieve the channels that are significant for contacting a user from the appointment
    /// confirmation screens or appointment deletion screen.
    /// - Parameter clientID: the client ID whose available channels should be fetched
    /// - Returns: a publisher that, on success, will return a result containing either the required `OutreachSelectionDisplayable` or an error.
    func getAppointmentClientOutreachChannels(clientID: String) -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error>

    /// Asks the adapter to retrieve the templates available for a given client ID in the context of book an appointment.
    /// - Parameter clientID: the client ID to get the templates for
    /// - Returns: a publisher that will resolve to a `Result` type with either a `TemplatesDisplayable`
    /// containing the templates to be displayed or an error to be shown to the user.
    func getAppointmentTemplates(clientID: String) -> AnyPublisher<Result<TemplatesDisplayable, ErrorDisplayable>, Error>

    /// Tells the adapter to create an interaction with the given interaction creation data
    /// - Parameter interaction: the data to use to create an interaction
    /// - Returns: a publisher that will resolve to a `Result` indicating whether the creation was successful or not.
    func createAppointmentInteraction(interaction: OutreachInteractionCreation) -> VoidResultPublisher
}
