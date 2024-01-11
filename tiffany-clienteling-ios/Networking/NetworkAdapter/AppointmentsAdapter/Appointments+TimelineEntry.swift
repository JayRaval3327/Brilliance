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
                                                    advisorName: appointment.advisor.name,
                                                    didAttend: appointment.didAttend)
        case .video:
            self = .virtualAppointmentTimelineEntry(appointmentID: appointment.id,
                                                    typeIcon: .virtualAppointmentVideoIcon,
                                                    startTime: appointment.startTime.value,
                                                    endTime: appointment.endTime.value,
                                                    clientName: appointment.client?.name ?? Localization.Strings.notAvailable,
                                                    appointmentCategory: appointment.localizedCategory,
                                                    advisorName: appointment.advisor.name,
                                                    didAttend: appointment.didAttend)
        case .people, .inStoreAppointment, .none:
            self = .inStoreAppointmentTimelineEntry(appointmentID: appointment.id,
                                                    startTime: appointment.startTime.value,
                                                    endTime: appointment.endTime.value,
                                                    clientName: appointment.client?.name ?? Localization.Strings.notAvailable,
                                                    appointmentCategory: appointment.localizedCategory,
                                                    advisorName: appointment.advisor.name,
                                                    didAttend: appointment.didAttend,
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
        return .inStoreAppointmentTimelineEntry(appointmentID: appointment.id,
                                                startTime: appointment.startTime.value,
                                                endTime: appointment.endTime.value,
                                                clientName: appointment.client?.name ?? "",
                                                appointmentCategory: appointment.subject,
                                                advisorName: appointment.advisor.name,
                                                didAttend: appointment.didAttend,
                                                appointmentLocation: appointment.store?.name ?? "")
    }
}
