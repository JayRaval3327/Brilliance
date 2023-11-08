//
//  Appointments+TimelineEntry.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/10/2023.
//

import Foundation
// Copyright © 2023 LVMH. All rights reserved.

import MaisonKit

extension TimelineDisplayable.Entry {
    init(event: AppointmentEventDetail) {
        switch event {
        case .basicAppointmentEventDetail(let appointment):
            self.init(appointment: appointment)
        case .legacyAppointmentEventDetail(let appointment):
            self = .inStoreAppointmentTimelineEntry(appointmentID: appointment.id,
                                                    startTime: appointment.startTime.value,
                                                    endTime: appointment.endTime.value,
                                                    clientName: appointment.client?.name ?? "",
                                                    appointmentCategory: appointment.subject,
                                                    advisorName: appointment.advisor.name,
                                                    appointmentLocation: appointment.store?.name ?? "")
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
