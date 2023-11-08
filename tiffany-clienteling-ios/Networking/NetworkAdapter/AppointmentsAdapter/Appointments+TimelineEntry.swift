//
//  Appointments+TimelineEntry.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/10/2023.
//

import Foundation
import MaisonKit

extension TimelineDisplayable.Entry {
    init(event: AppointmentEventDetail) {
        switch event {
        case .basicAppointmentEventDetail(let appointment):
            self.init(appointment: appointment)
        case .legacyAppointmentEventDetail(let appointment):
            self = .legacyAppointmentTimelineEntry(appointment: appointment)
        }
    }
    
    init(appointment: BasicAppointmentEventDetail) {
        switch appointment.type {
        case .call, .virtualAppointment:
            self = .virtualAppointmentTimelineEntry(appointmentID: appointment.id,
                                                    typeIcon: .virtualAppointmentPhoneCallIcon,
                                                    startTime: appointment.startTime.value,
                                                    endTime: appointment.endTime.value,
                                                    clientName: appointment.client?.name ?? Localization.Strings.notAvailable,
                                                    appointmentCategory: appointment.localizedCategory,
                                                    advisorName: appointment.advisor.name)
        case .video:
            self = .virtualAppointmentTimelineEntry(appointmentID: appointment.id,
                                                    typeIcon: .virtualAppointmentVideoIcon,
                                                    startTime: appointment.startTime.value,
                                                    endTime: appointment.endTime.value,
                                                    clientName: appointment.client?.name ?? Localization.Strings.notAvailable,
                                                    appointmentCategory: appointment.localizedCategory,
                                                    advisorName: appointment.advisor.name)
        case .people, .inStoreAppointment, .none:
            self = .inStoreAppointmentTimelineEntry(appointmentID: appointment.id,
                                                    startTime: appointment.startTime.value,
                                                    endTime: appointment.endTime.value,
                                                    clientName: appointment.client?.name ?? Localization.Strings.notAvailable,
                                                    appointmentCategory: appointment.localizedCategory,
                                                    advisorName: appointment.advisor.name,
                                                    appointmentLocation: appointment.store?.name ?? Localization.Strings.notAvailable)
        }
    }

    init(appointment: UnassignedAppointment) {
        switch appointment.channel.key {
        case .call, .virtualAppointment:
            self = .virtualAppointmentTimelineEntry(appointmentID: appointment.id,
                                                    typeIcon: .virtualAppointmentPhoneCallIcon,
                                                    startTime: appointment.startTime.value,
                                                    endTime: appointment.endTime.value,
                                                    clientName: appointment.client.name,
                                                    appointmentCategory: appointment.topic.title)
        case .video:
            self = .virtualAppointmentTimelineEntry(appointmentID: appointment.id,
                                                    typeIcon: .virtualAppointmentVideoIcon,
                                                    startTime: appointment.startTime.value,
                                                    endTime: appointment.endTime.value,
                                                    clientName: appointment.client.name,
                                                    appointmentCategory: appointment.topic.title)
        case .people, .inStoreAppointment:
            self = .inStoreAppointmentTimelineEntry(appointmentID: appointment.id,
                                                    startTime: appointment.startTime.value,
                                                    endTime: appointment.endTime.value,
                                                    clientName: appointment.client.name,
                                                    appointmentCategory: appointment.topic.title,
                                                    advisorName: nil,
                                                    appointmentLocation: appointment.territory.name)
        }
    }
}

private extension TimelineDisplayable.Entry {
    static func legacyAppointmentTimelineEntry(appointment: LegacyAppointmentEventDetail) -> Self {
//        return .init(id: appointment.id,
//                     filterId: .consultation,
//                     cellProvider: .legacyAppointmentTimelineEntry(appointment: appointment),
//                     action: .routeDescriptorProvider(routeDescriptorFactory: { _ in
//            return AppointmentDetailsRouteDescriptor(appointmentID: appointment.id)
//        }))
        return .inStoreAppointmentTimelineEntry(appointmentID: appointment.id,
                                                startTime: appointment.startTime.value,
                                                endTime: appointment.endTime.value,
                                                clientName: appointment.client?.name ?? "",
                                                appointmentCategory: appointment.subject,
                                                advisorName: appointment.advisor.name,
                                                appointmentLocation: appointment.store?.name ?? "")
    }
}
/*
private extension TimelineEntryCellProvider {
    private enum Labels {
        static let title = MKLocalizedString("appointments.timeline.in-store-appointments.title",
                                             comment: "Title for the timeline entry for in-store appointments")
     
    }
    static func legacyAppointmentTimelineEntry(appointment: LegacyAppointmentEventDetail) -> Self {
        return .init(date: appointment.startTime.value,
                     title: Labels.title,
                     subtitle: DateFormatter.shortTimeRangeFormatter.string(from: appointment.startTime.value, to: appointment.endTime.value),
                     footer: String(format: TimelineLabels.advisorAndStoreFooterFormat, appointment.advisor.name, appointment.store?.name ?? ""),
                     detail: TimelineDisplayable.Entry.Detail(attributes: [
                        TypedField(title: AppointmentTimelineEntryLabels.clientNameTitle, value: .text(lines: [appointment.client?.name ?? ""])),
                        TypedField(title: AppointmentTimelineEntryLabels.subjectTitle, value: .text(lines: [appointment.subject]))
                     ]),
                     showDisclosureIndicator: true
        )
    }
}

private enum AppointmentTimelineEntryLabels {
    static let clientNameTitle = DefaultMKLocalizedString("appointments.timeline.appointments-entry.client.title",
                                                          comment: "Title for the timeline entry detail for client")
    static let unassigned = DefaultMKLocalizedString("appointments.timeline.appointments-entry.ca-unassigned",
                                                     comment: "Unassigned label. this should be displayed when there is no advisor for the appointment.")
    static let subjectTitle = MKLocalizedStringEnglishFallBack("appointments.timeline.appointments-entry.subject.title",
                                                               comment: "Title for the timeline entry detail for subject")
}

private func DefaultMKLocalizedString(_ key: String, comment: String) -> String {
    return MKLocalizedString(key, comment: comment)
}

enum TimelineLabels {
    // swiftlint:disable line_length
    static let advisorAndStoreFooterFormat = DefaultMKLocalizedString("client360.timeline.timeline-item.footer.advisor-and-store.format",
                                                                      comment: "The format to use for the footer in an a timeline item. The first placeholder is the client advisor's name and the second is the store name.")
    // swiftlint:enable line_length
}
*/

