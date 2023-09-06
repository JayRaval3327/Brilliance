//// Copyright © 2022 LVMH. All rights reserved.
//
// import Foundation
// import Combine
// import MaisonKit
// import Moya
//
// extension NetworkAdapter: AppointmentsAdapter {
//
//    func deleteAppointment(appointmentId: String) -> VoidResultPublisher {
//        return self.networking.deleteAppointmentsV1AppointmentsAppointmentId(appointmentId: appointmentId)
//            .onFinished { [weak self] in
//                self?.updateAppointments()
//            }
//            .mapToResultViewModel { _ in }
//    }
//
//    func getAppointmentDetails(appointmentId: String) -> AnyPublisher<Result<AppointmentDetailsDisplayable, ErrorDisplayable>, Error> {
//        return self.networking.getAppointmentsV1AppointmentsAppointmentId(appointmentId: appointmentId)
//            .unwrapDefaultSuccessResponse()
//            .mapToResultViewModel { detail in
//                return AppointmentDetailsDisplayable(from: detail)
//            }
//    }
//    func createAppointment(data: BookAppointmentDisplayable) -> AnyPublisher<String, ErrorDisplayable> {
//        guard let channel = ChannelKey(rawValue: data.type.id) else {
//            return Fail(error: ErrorDisplayable(localizedDescription: "No correct channel found"))
//                .eraseToAnyPublisher()
//        }
//        let appointment = CreateAppointmentBody(channel: channel,
//                                                clientId: data.clientId,
//                                                comments: data.notes,
//                                                endTime: ISO8601DateTime(value: data.date.slot.endTime),
//                                                startTime: ISO8601DateTime(value: data.date.slot.startTime),
//                                                territoryId: data.store.id,
//                                                topicId: data.topic.id)
//        return self.networking
//            .postAppointmentsV1Appointments(createAppointmentBody: appointment, body: <#CreateAppointmentEventBody?#>)
//            .onFinished { [weak self] in
//                self?.updateAppointments()
//                self?.updateClientTimeline(for: data.clientId)
//            }
//            .unwrapDefaultSuccessResponse()
//            .mapToViewModel { $0.id }
//    }
//
//    func getAppointmentClientName(clientId: String) -> AnyPublisher<String, ErrorDisplayable> {
//        return self.networking
//            .clientsControllerFindHeaderOne(clientId: clientId)
//            .unwrapDefaultSuccessResponse()
//            .mapToViewModel { header in
//                return header.data.result.clientName
//            }
//    }
//
//    func getAppointmentTopicOptions() -> AnyPublisher<[SelectionListItem], ErrorDisplayable> {
//        return self.networking.getAppointmentsV1AppointmentsTopics()
//            .unwrapDefaultSuccessResponse()
//            .mapToViewModel { topics in
//                return topics.topics.map {
//                    SelectionListItem(id: $0.id, title: $0.title)
//                }
//            }
//    }
//
//    func getAppointmentTypeOptions() -> AnyPublisher<[SelectionListItem], ErrorDisplayable> {
//        return self.networking.getAppointmentsV1AppointmentsChannels()
//            .unwrapDefaultSuccessResponse()
//            .mapToViewModel { channels in
//                return channels.channels.map {
//                    SelectionListItem(id: $0.key.rawValue, title: $0.label)
//                }
//            }
//    }
//
//    func getAppointmentStoreOptions(topicId: String) -> AnyPublisher<[SelectionListItem], ErrorDisplayable> {
//        return self.networking.getAppointmentsV1AppointmentsTerritories(topicId: topicId)
//            .unwrapDefaultSuccessResponse()
//            .mapToViewModel { territories in
//                return territories.territories.map {
//                    SelectionListItem(id: $0.id, title: $0.name)
//                }
//            }
//    }
//
//    func getAvailableSlots(topicId: String, storeId: String) -> AnyPublisher<[Date: [CalendarSlot]], ErrorDisplayable> {
//        return self.networking.getAppointmentsV1AppointmentsTerritoriesTimeslots(territoryId: storeId,
//                                                                                 topicId: topicId,
//                                                                                 beginPeriod: nil,
//                                                                                 endPeriod: nil)
//        .unwrapDefaultSuccessResponse()
//        .mapToViewModel { timeslots in
//            let slotsArray = timeslots.timeslots.map {
//                CalendarSlot(startTime: $0.startTime.value,
//                             endTime: $0.endTime.value)
//            }
//            return Dictionary(grouping: slotsArray) {
//                Calendar.current.startOfDay(for: $0.startTime)
//            }
//        }
//    }
//
//    func getAppointments() -> AnyPublisher<Result<AppointmentsList, ErrorDisplayable>, Error> {
//
//        self.updateAppointments()
//
//        return self.appointmentStore.storedValue
//            .mapToResultViewModel(responseMap: { response in
//                switch response {
//                case .success(let appointments):
//                    return self.parseAppointments(appointments)
//                case .failure(let error): throw error
//                }
//            })
//    }
//
//    private func parseAppointments(_ appointments: [AppointmentV2]) -> AppointmentsList {
//        let result = appointments.reduce([DateComponents: TimelineDisplayable.Section]()) { partialResult, appointment in
//            var acc = partialResult
//            guard let entry = self.entryFromAppointment(appointment) else { return partialResult }
//
//            let components = Calendar.autoupdatingCurrent.dateComponents([.year, .month, .day], from: appointment.startTime.value)
//
//            if let section = acc[components] {
//                // TODO: Should sections be reordered?
//                let items = section.items + CollectionOfOne(entry)
//                acc[components] = TimelineDisplayable.Section(id: section.id,
//                                                              title: section.title,
//                                                              items: items)
//            } else {
//                guard let date = Calendar.autoupdatingCurrent.date(from: components) else { return acc }
//                acc[components] = TimelineDisplayable.Section(title: DateFormatter.medium.string(from: date),
//                                                              items: [entry])
//            }
//            return acc
//        }
//
//        return AppointmentsList(appointments: result, filters: [])
//    }
//
//    private func updateAppointments() {
//        let startDate = Calendar.current.date(byAdding: .month, value: -1, to: Date()).map { UTCDate(value: $0) }
//        let endDate = Calendar.current.date(byAdding: .month, value: 3, to: Date()).map { UTCDate(value: $0) }
//        let publisher = self.networking.getAppointmentsV2Appointments(advisorId: nil,
//                                                                      clientId: nil,
//                                                                      territoryOwnerId: nil,
//                                                                      territoryId: nil,
//                                                                      startDate: startDate,
//                                                                      endDate: endDate,
//                                                                      type: nil)
//            .unwrapDefaultSuccessResponse()
//            .map { $0.appointments }
//
//        self.appointmentStore.update(from: publisher)
//    }
//
//    private func entryFromAppointment(_ appointment: AppointmentV2) -> TimelineDisplayable.Entry? {
//        switch appointment.channel.key {
//        case .call:
//            return .virtualAppointmentTimelineEntry(appointmentID: appointment.id,
//                                                    typeIcon: .virtualAppointmentPhoneCallIcon,
//                                                    startTime: appointment.startTime.value,
//                                                    endTime: appointment.endTime.value,
//                                                    clientName: appointment.client.name,
//                                                    appointmentCategory: appointment.type,
//                                                    advisorName: appointment.advisor.name)
//        case .video:
//            return .virtualAppointmentTimelineEntry(appointmentID: appointment.id,
//                                                    typeIcon: .virtualAppointmentVideoIcon,
//                                                    startTime: appointment.startTime.value,
//                                                    endTime: appointment.endTime.value,
//                                                    clientName: appointment.client.name,
//                                                    appointmentCategory: appointment.type,
//                                                    advisorName: appointment.advisor.name)
//        case .people:
//            return .inStoreAppointmentTimelineEntry(appointmentID: appointment.id,
//                                                    startTime: appointment.startTime.value,
//                                                    endTime: appointment.endTime.value,
//                                                    clientName: appointment.client.name,
//                                                    appointmentCategory: appointment.type,
//                                                    advisorName: appointment.advisor.name,
//                                                    appointmentLocation: appointment.territory.name)
//        }
//    }
// }
//
// private extension AppointmentDetailsDisplayable {
//    init(from appointment: AppointmentDetail) {
//        self.init(
//            id: appointment.id,
//            clientId: appointment.client.id,
//            clientName: appointment.client.name,
//            topic: SelectionListItem(id: appointment.topic.id, title: appointment.topic.title),
//            type: SelectionListItem(id: appointment.channel.key.rawValue, title: appointment.channel.label),
//            store: SelectionListItem(id: appointment.territory.id, title: appointment.territory.name),
//            date: DateAndSlot(date: appointment.startTime.value,
//                              slot: CalendarSlot(startTime: appointment.startTime.value,
//                                                 endTime: appointment.endTime.value)),
//            notes: appointment.comments,
//            virtualMeeting: appointment.consultation.map { consultation in
//                return VirtualMeetingDisplayable(activeMeetingTime: consultation.activeTime.value,
//                                                 joinAction: {
//                    // TODO: What should we do here? (consultation.url)
//                })
//            },
//            isEditable: appointment.isEditable && appointment.startTime.value > Date(),
//            isCancelled: appointment.isCancelled)
//    }
// }
