//
//  AppointmentEventDetail+AppointmentWidgetItem.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 08/11/2023.
//

import Foundation
import MaisonKit

extension AppointmentWidgetItem {
    init(from eventDetail: AppointmentEventDetail) {
        switch eventDetail {
        case .basicAppointmentEventDetail(let appointment):
            self.init(from: appointment)
        case .legacyAppointmentEventDetail(let appointment):
            self.init(from: appointment)
        }
    }
    private init(from event: BasicAppointmentEventDetail) {
        self.init(id: event.id,
                  startTime: event.startTime.value,
                  endTime: event.endTime.value,
                  subtitle: event.store?.name ?? Localization.Strings.notAvailable,
                  client: event.client?.name ?? Localization.Strings.notAvailable,
                  tag: event.localizedCategory)
    }
    
    private init(from appointment: LegacyAppointmentEventDetail) {
        self.init(id: appointment.id,
                  startTime: appointment.startTime.value,
                  endTime: appointment.endTime.value,
                  subtitle: appointment.store?.name ?? Localization.Strings.notAvailable,
                  client: appointment.client?.name ?? Localization.Strings.notAvailable,
                  tag: appointment.subject)
    }
}
