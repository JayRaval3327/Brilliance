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
    func getAppointmentStoreOptions() -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error>

    /// Requests the appointment type options to show in the appointment form
    /// - Parameter storeID: the store id the options should be related to
    /// - Returns: a publisher with the appointment type options
    func getAppointmentTypeOptions(storeID: String) -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error>

    /// Requests the service options to show in the appointment form
    /// - Parameters:
    ///   - storeID: the store id the options should be related to
    ///   - advisorID: the advisor id the options should be related to
    /// - Returns: a publisher with the appointment service options
    func getAppointmentServiceOptions(storeID: String, advisorID: String?) -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error>

    /// Requests the available time slots to show in the appointment form
    /// - Parameters:
    ///   - storeID: the store id the slots should be related to
    ///   - serviceID: the service id the slots should be related to
    ///   - advisorID: the advisor id the options should be related to
    ///   - appointmentID: The appointment ID being currently in edit and should not be calculated as part of the availability.
    /// - Returns: a publisher with the available slots to book an appointment on
    func getAvailableSlots(storeID: String,
                           serviceID: String,
                           advisorID: String?,
                           appointmentID: String?) -> AnyPublisher<Result<[Date: CalendarSlotsDisplayable], ErrorDisplayable>, Error>

    /// Requests the available advisors for a given store
    /// - Parameters:
    ///   - storeID: the ID of the store for which to fetch advisors
    ///   - topicID: the ID of the service.
    ///   - slot: the date/time slot for the appointment.
    ///   - appointmentID: The appointment ID being currently in edit and should not be calculated as part of the availability.
    /// - Returns: A publisher with the avaialble advisors to book an appointment with
    func getAvailableAdvisors(storeID: String,
                              topicID: String?,
                              slot: DateAndSlot?,
                              appointmentID: String?) -> AnyPublisher<Result<FieldOptions<SelectedAvatar>, ErrorDisplayable>, Error>

    /// Requests the appointment details
    /// - Parameter appointmentID: the appointment id
    /// - Returns: a publisher with the appointment details
    func getAppointmentDetails(appointmentID: String) -> AnyPublisher<Result<AppointmentDetailsDisplayable, ErrorDisplayable>, Error>

    /// Requests the appointments calendar data
    /// - Parameter selectedFilters: The list of filters that the user has selected to filter the appointments list by.
    /// - Returns: a publisher with the the filtered list of appointments
    func getAppointmentsCalendar(selectedFilters: SelectedFilters) -> AnyPublisher<Result<AppointmentsCalendarDisplayable, ErrorDisplayable>, Error>

    /// Asks the implementer to cancel an appointment with the given appointment ID.
    /// - Parameter appointmentID: the appointment id
    /// - Returns: a `Future` which will complete with no result if successful, or an error
    func cancelAppointment(appointmentID: String) -> Future<Void, ErrorDisplayable>

    /// Requests the preview of unassigned and future appointments
    /// - Returns: a publisher with the appointments
    func getAppointmentsData() -> AnyPublisher<Result<AppointmentsDisplayable, ErrorDisplayable>, Error>

    /// Requests all the unassigned appointments
    /// - Parameter selectedFilters: The list of filters that the user has selected to filter the appointments list by.
    /// - Returns: a publisher with the appointments
    func getUnassignedAppointments(selectedFilters: SelectedFilters) -> AnyPublisher<Result<UnassignedAppointmentsDisplayable, ErrorDisplayable>, Error>

    /// Asks the implementer to edit the appointment.
    /// - Parameter newData: This will hold the data to be updated.
    /// - Parameter clientID: The client ID this appointment is related to.
    /// - Returns: a `Future` which will complete with no result if successful, or an error
    func editAppointment(newData: AppointmentUpdateData, for clientID: String) -> Future<Void, ErrorDisplayable>

    /// Tells the adapter whether the the user set the appointment as attended by the client or not.
    /// - Parameters:
    ///   - appointmentID: The ID of the appointment.
    ///   - didAttend: Did the client attend the appointment
    ///   - clientID: The client ID this appointment is related to.
    /// - Returns: A future with a void output.
    func setAppointmentAttendance(appointmentID: String, didAttend: Bool, clientID: String) -> Future<Void, ErrorDisplayable>

    // MARK: - Outreach from appointments

    /// Asks the adapter to retrieve the available channels for a given client ID and appointment action context.
    /// This usually means to retrieve the channels that are significant for contacting a user from the appointment
    /// confirmation screens or appointment deletion screen.
    /// - Parameter clientID: the client ID whose available channels should be fetched
    /// - Parameter context: the action made on the appointment. This information could be useful for getting the channels based on that.
    /// - Returns: a publisher that, on success, will return a result containing either the required `OutreachSelectionDisplayable` or an error.
    func getAppointmentClientOutreachChannels(clientID: String,
                                              context: AppointmentActionOutreachContext) -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error>

    /// Asks the adapter to retrieve the templates available for a given client ID in the context of book an appointment.
    /// - Parameter appointmentID: the ID of the appointment an action made on. This ID could be useful for putting the appointment details inside the templates.
    /// - Parameter clientID: the client ID to get the templates for
    /// - Parameter context: the action made on the appointment. This information could be useful for getting the templates topic based on that.
    /// - Returns: a publisher that will resolve to a `Result` type with either a `TemplatesDisplayable`
    /// containing the templates to be displayed or an error to be shown to the user.
    func getAppointmentTemplates(appointmentID: String,
                                 clientID: String,
                                 context: AppointmentActionOutreachContext) -> AnyPublisher<Result<TemplatesDisplayable, ErrorDisplayable>, Error>

    /// Tells the adapter to create an interaction with the given interaction creation data
    /// - Parameter interaction: the data to use to create an interaction
    /// - Parameter appointmentID: the ID of the appointment an action made on and the interaction is associated with.
    /// - Parameter context: the action made on the appointment. This information could be useful for saving the interaction based on that.
    /// - Returns: a publisher that will resolve to a `Result` indicating whether the creation was successful or not.
    func createAppointmentInteraction(interaction: OutreachInteractionCreation,
                                      appointmentID: String,
                                      context: AppointmentActionOutreachContext) -> VoidResultPublisher
}

public extension AppointmentsAdapter {
    func setAppointmentAttendance(appointmentID: String, didAttend: Bool, clientID: String) -> Future<Void, ErrorDisplayable> {
        return Future { promise in
            promise(.failure(ErrorDisplayable(NotImplementedError())))
        }
    }
}
