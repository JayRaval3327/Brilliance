//
//  AppointmentDetailsDisplayable+AppointmentEventDetail.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 08/11/2023.
//

import Foundation
import MaisonKit

extension AppointmentDetailsDisplayable {
    private init(from appointmentEvent: BasicAppointmentEventDetail) {
        self.init(id: appointmentEvent.id,
                  clientID: appointmentEvent.client?.id ?? "",
                  clientName: appointmentEvent.client?.name ?? "",
                  advisor: SelectedAvatar(id: appointmentEvent.advisor.id,
                                          name: appointmentEvent.advisor.name,
                                          imageURL: nil),
                  store: SelectionListItem(id: appointmentEvent.store?.code ?? "",
                                           title: appointmentEvent.store?.name ?? ""),
                  type: SelectionListItem(id: appointmentEvent.type?.rawValue ?? "",
                                          title: appointmentEvent.localizedType),
                  service: SelectionListItem(id: appointmentEvent.category?.rawValue ?? "",
                                             title: appointmentEvent.localizedCategory),
                  date: DateAndSlot(date: appointmentEvent.startTime.value,
                                    slot: CalendarSlot(id: UUID().uuidString,
                                                       startTime: appointmentEvent.startTime.value,
                                                       endTime: appointmentEvent.endTime.value)),
                  notes: appointmentEvent.comments,
                  isEditable: appointmentEvent.isEditable,
                  isCancellable: appointmentEvent.isEditable,
                  isCancelled: appointmentEvent.isCancelled,
                  attendance: appointmentEvent.attendance)
    }
    private init(from appointmentEvent: LegacyAppointmentEventDetail) {
        self.init(id: appointmentEvent.id,
                  clientID: appointmentEvent.client?.id ?? "",
                  clientName: appointmentEvent.client?.name ?? "",
                  advisor: SelectedAvatar(id: appointmentEvent.advisor.id,
                                          name: appointmentEvent.advisor.name,
                                          imageURL: nil),
                  store: SelectionListItem(id: appointmentEvent.store?.code ?? "",
                                           title: appointmentEvent.store?.name ?? ""),
                  type: .empty,
                  service: SelectionListItem(id: UUID().uuidString, title: appointmentEvent.subject),
                  date: DateAndSlot(date: appointmentEvent.startTime.value,
                                    slot: CalendarSlot(id: UUID().uuidString,
                                                       startTime: appointmentEvent.startTime.value,
                                                       endTime: appointmentEvent.endTime.value)),
                  notes: appointmentEvent.comments,
                  isEditable: appointmentEvent.isEditable,
                  isCancellable: appointmentEvent.isEditable,
                  isCancelled: appointmentEvent.isCancelled,
                  attendance: appointmentEvent.attendance)
    }
    init(from appointment: AppointmentEventDetail) {
        switch appointment {
        case .basicAppointmentEventDetail(let basicAppointmentEventDetail):
            self.init(from: basicAppointmentEventDetail)
        case .legacyAppointmentEventDetail(let legacyAppointmentEventDetail):
            self.init(from: legacyAppointmentEventDetail)
        }
    }
}

private extension SelectionListItem {
    static let empty = SelectionListItem(id: "", title: "")
}

extension BasicAppointmentEventDetail {
    private enum Constants {
        static let categoryPrefix = "appointment.category."
        static let typePrefix = "appointment.type."
    }
    
    var localizedCategory: String {
        return (self.category?.rawValue).map { MKLocalizedString(Constants.categoryPrefix + $0, comment: "") } ?? ""
    }
    var localizedType: String {
        return (self.type?.rawValue).map { MKLocalizedString(Constants.typePrefix + $0, comment: "") } ?? ""
    }
    
}
extension AppointmentEventDetail {
    var startTime: ISO8601DateTime {
        switch self {
        case .basicAppointmentEventDetail(let appointment):
            return appointment.startTime
        case .legacyAppointmentEventDetail(let appointment):
            return appointment.startTime
        }
    }
}

protocol HasAttendanceStatus {
    var appointmentAttendanceStatus: AppointmentAttendanceStatus { get }
    var isEditable: Bool { get }
    var startTime: ISO8601DateTime { get }
    var endTime: ISO8601DateTime { get }
}

extension LegacyAppointmentEventDetail: HasAttendanceStatus { }
extension BasicAppointmentEventDetail: HasAttendanceStatus { }
extension HasAttendanceStatus {
    var didAttend: Bool? {
        switch self.appointmentAttendanceStatus {
        case .didAttend:
            return true
        case .didNotAttend:
            return false
        default:
            return nil
        }
    }
}

extension HasAttendanceStatus {
    var attendance: AppointmentAttendance {
        guard self.isEditable else { return .expired }
        return AppointmentAttendance(from: self.appointmentAttendanceStatus,
                                     startTime: self.startTime.value,
                                     endTime: self.endTime.value)
    }
}
