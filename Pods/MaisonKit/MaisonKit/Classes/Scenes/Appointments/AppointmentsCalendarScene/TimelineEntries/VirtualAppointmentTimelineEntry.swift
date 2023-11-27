// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI

public extension ImageSource {
    /// The icon for a virtual appointment by video
    static let virtualAppointmentVideoIcon: ImageSource = .styledImage(identifier: "icon-video")
    /// The icon for a virtual appointment by phone call
    static let virtualAppointmentPhoneCallIcon: ImageSource = .styledImage(identifier: "icon-phone")
}

public extension TimelineDisplayable.Entry {

    // swiftlint:disable function_parameter_count
    /// Creates a new `TimelineDisplayable.Entry` pre-configured for a virtual appointment entry
    /// - Parameters:
    ///   - appointmentID: the ID of the appointment. This should be unique.
    ///   - typeIcon: the virtual appointment type icon. usually will be `ImageSource.virtualAppointmentVideoIcon` or `ImageSource.virtualAppointmentPhoneCallIcon`
    ///   - startTime: the date-time at which the appointment starts.
    ///   - endTime: the date-time at which the appointment ends.
    ///   - clientName: the name of the client that the appointment is booked for
    ///   - appointmentCategory: the appointment category; this is usually the theme of the appointment e.g. Customer Care. This should be localised.
    ///   - advisorName: the name of the advisor that will host this appointment
    ///   - didAttend: Whether or not the client has attended, pass `nil` if that information is not available
    /// - Returns: a new `TimelineDisplayable.Entry` configured for virtual appointments
    static func virtualAppointmentTimelineEntry(appointmentID: String,
                                                typeIcon: ImageSource,
                                                startTime: Date,
                                                endTime: Date,
                                                clientName: String,
                                                appointmentCategory: String,
                                                advisorName: String? = nil,
                                                didAttend: Bool? = nil) -> Self {
        return TimelineDisplayable.Entry(id: appointmentID,
                                         filterId: .consultation,
                                         cellProvider: .virtualAppointmentTimelineEntry(typeIcon: typeIcon,
                                                                                        startTime: startTime,
                                                                                        endTime: endTime,
                                                                                        clientName: clientName,
                                                                                        appointmentCategory: appointmentCategory,
                                                                                        advisorName: advisorName,
                                                                                        didAttend: didAttend),
                                         action: .routeDescriptorProvider(routeDescriptorFactory: { _ in
            return AppointmentDetailsRouteDescriptor(appointmentID: appointmentID)
        }))
    }
    // swiftlint:enable function_parameter_count
}

private extension TimelineEntryCellProvider {

    // swiftlint:disable function_parameter_count
    /// Creates a `TimelineEntryCellProvider` pre-configured for a virtual appointment entry
    /// - Parameters:
    ///   - typeIcon: the virtual appointment type icon. usually will be `ImageSource.virtualAppointmentVideoIcon` or `ImageSource.virtualAppointmentPhoneCallIcon`
    ///   - startTime: the date-time at which the appointment starts.
    ///   - endTime: the date-time at which the appointment ends.
    ///   - clientName: the name of the client that the appointment is booked for
    ///   - appointmentCategory: the appointment category; this is usually the theme of the appointment e.g. Customer Care
    ///   - advisorName: the name of the advisor that will host this appointment
    ///   - didAttend: Whether or not the client has attended, pass `nil` if that information is not available
    /// - Returns: a new `TimelineEntryCellProvider` configured for virtual appointments
    static func virtualAppointmentTimelineEntry(typeIcon: ImageSource,
                                                startTime: Date,
                                                endTime: Date,
                                                clientName: String,
                                                appointmentCategory: String,
                                                advisorName: String?,
                                                didAttend: Bool? = nil) -> Self {
        return TimelineEntryCellProvider {
            VirtualAppointmentTimelineEntry(icon: typeIcon,
                                            startTime: startTime,
                                            endTime: endTime,
                                            clientName: clientName,
                                            advisorName: advisorName,
                                            appointmentCategory: appointmentCategory,
                                            didAttend: didAttend)
        }
    }
    // swiftlint:enable function_parameter_count
}

private struct VirtualAppointmentTimelineEntry: View {

    private enum Labels {
        static let title = MKLocalizedString("appointments.timeline.virtual-appointments.title",
                                             comment: "Title for the timeline entry for virtual appointments")
        static let appointmentLocation = MKLocalizedString("appointments.timeline.virtual-appointments.location.title",
                                                           comment: "The location for a virtual appointment. This will usually be the string 'Online'")
    }

    let icon: ImageSource
    let startTime: Date
    let endTime: Date
    let clientName: String
    let advisorName: String?
    let appointmentCategory: String
    let didAttend: Bool?

    var body: some View {
        let advisor = advisorName ?? AppointmentTimelineEntryLabels.unassigned
        let attendance = AppointmentAttendanceTag(didAttend: self.didAttend)
        return TimelineViewCell(icon: icon,
                                title: Labels.title,
                                subtitle: DateFormatter.shortTimeRangeFormatter.string(from: startTime, to: endTime),
                                footer: String(format: TimelineLabels.advisorAndStoreFooterFormat, advisor, Labels.appointmentLocation),
                                tag: attendance.tag,
                                tagVariant: attendance.tagVariant,
                                mediaItems: [],
                                detail: TimelineDisplayable.Entry.Detail(attributes: [
                                    TypedField(title: AppointmentTimelineEntryLabels.clientNameTitle, value: .text(lines: [clientName])),
                                    TypedField(title: AppointmentTimelineEntryLabels.categoryTitle, value: .text(lines: [appointmentCategory]))
                                ]),
                                showDisclosureIndicator: true)
    }
}
