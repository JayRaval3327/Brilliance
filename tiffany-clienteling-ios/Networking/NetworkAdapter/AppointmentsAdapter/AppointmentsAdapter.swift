// Copyright © 2022 LVMH. All rights reserved.

 import Foundation
 import Combine
 import MaisonKit
 import Moya

extension NetworkAdapter: AppointmentsAdapter {
    
    func getAppointmentStoreOptions() -> AnyPublisher<Result<MaisonKit.FieldOptions<MaisonKit.SelectionListItem>, MaisonKit.ErrorDisplayable>, Error> {
        return self.networking.usersControllerFindCurrent()
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { response in
                let options = response.data.result.stores?.map {
                    SelectionListItem(id: $0.id, title: $0.name)
                } ?? []
                return FieldOptions(options: options, defaultSelection: options.first)
            }
    }
    
    func getAppointmentTypeOptions(storeID: String) -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error> {
        return self.networking.getAppointmentsV1AppointmentsChannels()
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { channels in
                let options = channels.channels.map {
                    SelectionListItem(id: $0.key.rawValue, title: $0.label)
                }
                return FieldOptions(options: options)
            }
    }
    
    func getAppointmentServiceOptions(storeID: String, advisorID: String?) -> AnyPublisher<Result<MaisonKit.FieldOptions<MaisonKit.SelectionListItem>, MaisonKit.ErrorDisplayable>, Error> {
        return self.networking.getAppointmentsV1AppointmentsTopics()
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { topics in
                let options = topics.topics.map {
                    SelectionListItem(id: $0.id, title: $0.title)
                }
                return FieldOptions(options: options)
            }
    }
    
    func getAvailableSlots(storeID: String,
                           serviceID: String,
                           advisorID: String?) -> AnyPublisher<Result<[Date: MaisonKit.CalendarSlotsDisplayable], MaisonKit.ErrorDisplayable>, Error> {
        return self.networking.getAppointmentsV1AppointmentsTimeslots(beginPeriod: ISO8601DateString(value: .now),
                                                                      endPeriod: ISO8601DateString(value: Calendar.current.date(byAdding: .weekOfYear, value: 1, to: Date())!))
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { timeslots in
            let slotsArray = timeslots.timeslots.map {
                CalendarSlot(startTime: $0.startTime.value,
                             endTime: $0.endTime.value)
            }
            return Dictionary(grouping: slotsArray) {
                Calendar.current.startOfDay(for: $0.startTime)
            }.mapValues { slotsArray in
                CalendarSlotsDisplayable(slots: slotsArray, numberOfIndicators: 2)
            }
        }
    }
    
    func getAvailableAdvisors(storeID: String) -> AnyPublisher<Result<MaisonKit.FieldOptions<MaisonKit.SelectedAvatar>, MaisonKit.ErrorDisplayable>, Error> {
        return Just(.success(FieldOptions(options: [])))
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
    
    func getUnassignedAppointments(selectedFilters: MaisonKit.SelectedFilters) -> AnyPublisher<Result<MaisonKit.UnassignedAppointmentsList, MaisonKit.ErrorDisplayable>, Error> {
        return Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }
    
    func getAppointmentClientOutreachChannels(clientID: String,
                                              context: MaisonKit.AppointmentActionOutreachContext) -> AnyPublisher<Result<MaisonKit.OutreachSelectionDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        return self.getClientOutreachChannels(clientID: clientID, channelTypes: [.text])
    }

    func getAppointmentTemplates(appointmentID: String,
                                 clientID: String,
                                 context: MaisonKit.AppointmentActionOutreachContext) -> AnyPublisher<Result<MaisonKit.TemplatesDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        self.getTemplates(clientId: clientID)
    }
    
    func createAppointmentInteraction(interaction: MaisonKit.OutreachInteractionCreation, appointmentID: String, context: MaisonKit.AppointmentActionOutreachContext) -> MaisonKit.VoidResultPublisher {
        return self.createInteraction(interaction: interaction)
    }
    
    func setAppointmentAttendance(appointmentID: String, didAttend: Bool) -> Future<Void, MaisonKit.ErrorDisplayable> {
        let body = EditAppointmentEventBody(
            appointmentAttendanceStatus: didAttend ? .didAttend : .didNotAttend,
            category: nil,
            clientId: nil,
            comments: nil,
            endTime: nil,
            startTime: nil,
            storeCode: nil,
            type: nil
        )
        return self.networking.patchAppointmentsV1AppointmentsAppointmentId(appointmentId: appointmentID,
                                                                            body: body)
        .unwrapDefaultSuccessResponse()
        .mapToFutureViewModel { _ in }
    }
    
    func getUnassignedAndFutureAppointments() -> AnyPublisher<Result<MaisonKit.AppointmentsContainerDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        return Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }
    
    func getAppointments(selectedFilters: MaisonKit.SelectedFilters) -> AnyPublisher<Result<MaisonKit.AppointmentsList, MaisonKit.ErrorDisplayable>, Error> {
        self.updateAppointments()

        return self.appointmentStore.storedValue
            .mapToResultViewModel { response in
                switch response {
                case .success(let appointments):
                    return self.parseAppointments(appointments)
                case .failure(let error): throw error
                }
            }
    }
    
    func getAppointmentTypeOptions() -> AnyPublisher<[SelectionListItem], ErrorDisplayable> {
        return self.networking.getAppointmentsV1AppointmentsChannels()
            .unwrapDefaultSuccessResponse()
            .mapToViewModel { channels in
                return channels.channels.map {
                    SelectionListItem(id: $0.key.rawValue, title: $0.label)
                }
            }
    }
    
    func cancelAppointment(appointmentID: String) -> Future<Void, ErrorDisplayable> {
        self.networking.appointmentControllerDelete(appointmentId: appointmentID)
            .unwrapDefaultSuccessResponse()
            .handleEvents(receiveOutput: { [weak self] _ in
                self?.updateAppointments()
            })
            .mapToFutureViewModel { _ in
                
            }
    }
    
    func editAppointment(appointmentID: String, notes: String) -> Future<Void, MaisonKit.ErrorDisplayable> {
        let body = EditAppointmentEventBody(
            appointmentAttendanceStatus: .unspecified,
            category: nil,
            clientId: nil,
            comments: notes,
            endTime: nil,
            startTime: nil,
            storeCode: nil,
            type: nil
        )
        return self.networking.patchAppointmentsV1AppointmentsAppointmentId(appointmentId: appointmentID,
                                                                            body: body)
        .unwrapDefaultSuccessResponse()
        .mapToFutureViewModel { _ in }
    }
     
     func createAppointment(data: BookAppointmentDisplayable) -> Future<String, ErrorDisplayable> {
         let appointmentEvent = CreateAppointmentEventBody(category: .celebration,
                                                           clientId: data.clientID,
                                                           comments: data.notes,
                                                           endTime: ISO8601DateTime(value: data.date.slot.endTime),
                                                           startTime: ISO8601DateTime(value: data.date.slot.startTime),
                                                           storeCode: data.store.id,
                                                           type: .inStoreAppointment)

         return self.networking.postAppointmentsV1Appointments(body: appointmentEvent)
             .handleEvents(receiveOutput: { [weak self] _ in
                  self?.updateAppointments()
                  self?.updateClientTimeline(for: data.clientID)
             })
             .unwrapDefaultSuccessResponse()
             .mapToFutureViewModel { res in
                 return res.id
             }
     }

     func getAppointments(selectedFilters: SelectedFilters) -> AnyPublisher<Result<AppointmentsList, ErrorDisplayable>, Error> {

         self.updateAppointments()

         return self.appointmentStore.storedValue
             .mapToResultViewModel { response in
                 switch response {
                 case .success(let appointments):
                     return self.parseAppointments(appointments)
                 case .failure(let error): throw error
                 }
             }
     }
     
     func getAppointmentTopicOptions() -> AnyPublisher<[SelectionListItem], ErrorDisplayable> {
         return self.networking.getAppointmentsV1AppointmentsTopics()
             .unwrapDefaultSuccessResponse()
             .mapToViewModel { topics in
                 return topics.topics.map {
                     SelectionListItem(id: $0.id, title: $0.title)
                 }
             }
     }
     
     func getAppointmentDetails(appointmentID: String) -> AnyPublisher<Result<AppointmentDetailsDisplayable, ErrorDisplayable>, Error> {
         
         return self.networking.appointmentFindOne(appointmentId: appointmentID)
             .unwrapDefaultSuccessResponse()
             .mapToResultViewModel { event in
                 return AppointmentDetailsDisplayable(id: event.id,
                                                      clientID: event.client?.id ?? "",
                                                      clientName: event.client?.name ?? "",
                                                      advisor: SelectedAvatar(id: event.advisor.id,
                                                                              name: event.advisor.name,
                                                                              imageURL: nil),
                                                      store: SelectionListItem(id: event.store?.code ?? "",
                                                                               title: event.store?.name ?? ""),
                                                      type: SelectionListItem(id: event.type?.rawValue ?? "",
                                                                              title: event.type?.rawValue ?? ""),
                                                      service: SelectionListItem(id: event.category?.rawValue ?? "",
                                                                                 title: event.category?.rawValue ?? ""),
                                                      date: DateAndSlot(date: event.startTime.value,
                                                                        slot: CalendarSlot(id: UUID().uuidString,
                                                                                           startTime: event.startTime.value,
                                                                                           endTime: event.endTime.value)),
                                                      notes: event.comments,
                                                      isEditable: .random(),
                                                      isCancellable: true,
                                                      isCancelled: false,
                                                      attendance: AppointmentAttendance(from: event.appointmentAttendanceStatus))
             }
     }

     // MARK: - Private methods
     private func updateAppointments() {
         let startDate = Calendar.current.date(byAdding: .month, value: -1, to: Date()).map { UTCDate(value: $0) }
         let endDate = Calendar.current.date(byAdding: .month, value: 3, to: Date()).map { UTCDate(value: $0) }

         let publisher = self.networking.getAppointmentsV2Appointments(clientId: nil, startDate: startDate, endDate: endDate)
             .unwrapDefaultSuccessResponse()
             .map { $0.appointments }
         self.appointmentStore.update(from: publisher)
     }

     private func parseAppointments(_ appointments: [AppointmentEventV2]) -> AppointmentsList {
         let result = appointments.reduce([DateComponents: TimelineDisplayable.Section]()) { partialResult, appointment in
             var acc = partialResult
             guard let entry = self.entryFromAppointment(appointment) else { return partialResult }

             let components = Calendar.autoupdatingCurrent.dateComponents([.year, .month, .day], from: appointment.startTime.value)

             if let section = acc[components] {
                 // TODO: Should sections be reordered?
                 let items = section.items + CollectionOfOne(entry)
                 acc[components] = TimelineDisplayable.Section(id: section.id,
                                                               title: section.title,
                                                               items: items)
             } else {
                 guard let date = Calendar.autoupdatingCurrent.date(from: components) else { return acc }
                 acc[components] = TimelineDisplayable.Section(title: DateFormatter.medium.string(from: date),
                                                               items: [entry])
             }
             return acc
         }

         return AppointmentsList(appointments: result, filters: [])
     }

     private func entryFromAppointment(_ appointment: AppointmentEventV2) -> TimelineDisplayable.Entry? {
         switch appointment.type {
         case .virtualAppointment:
             return .virtualAppointmentTimelineEntry(appointmentID: appointment.id,
                                                     typeIcon: .virtualAppointmentPhoneCallIcon,
                                                     startTime: appointment.startTime.value,
                                                     endTime: appointment.endTime.value,
                                                     clientName: appointment.client?.name ?? "",
                                                     appointmentCategory: appointment.category?.rawValue ?? "",
                                                     advisorName: appointment.advisor.name)
             
         case .inStoreAppointment:
             return .inStoreAppointmentTimelineEntry(appointmentID: appointment.id,
                                                     startTime: appointment.startTime.value,
                                                     endTime: appointment.endTime.value,
                                                     clientName: appointment.client?.name ?? "",
                                                     appointmentCategory: appointment.category?.rawValue ?? "",
                                                     advisorName: appointment.advisor.name,
                                                     appointmentLocation: appointment.store?.name ?? "" )
         default:
             return .virtualAppointmentTimelineEntry(appointmentID: appointment.id,
                                                     typeIcon: .virtualAppointmentVideoIcon,
                                                     startTime: appointment.startTime.value,
                                                     endTime: appointment.endTime.value,
                                                     clientName: appointment.client?.name ?? "",
                                                     appointmentCategory: appointment.category?.rawValue ?? "",
                                                     advisorName: appointment.advisor.name)
         }
     }
     
     private func buildAppointment(notes: String? = nil,
                                   isCancelled: Bool = false,
                                   attendance: AppointmentAttendance = .unspecified,
                                   unassigned: Bool = false) -> AppointmentDetailsDisplayable {
          AppointmentDetailsDisplayable(
             id: UUID().uuidString,
             clientID: UUID().uuidString,
             clientName: "Sarah Materazzo",
             advisor: nil,
             store: SelectionListItem(id: UUID().uuidString, title: "The appointment store"),
             type: SelectionListItem(id: UUID().uuidString, title: "The appointment type"),
             service: SelectionListItem(id: UUID().uuidString, title: "The service"),
             date: DateAndSlot(date: Date(),
                               slot: CalendarSlot(id: UUID().uuidString,
                                                  startTime: Date().addingTimeInterval(60*5),
                                                  endTime: Date().addingTimeInterval(60*10))),
             notes: notes ?? "The client is interested into the newesst collection, wants to buy a present for a relative.",
             isEditable: true,
             isCancellable: true,
             isCancelled: isCancelled,
             attendance: attendance)
     }
 }

extension AppointmentAttendance {
    init(from status: AppointmentAttendanceStatus) {
        switch status {
        case .didAttend:
            self = .didAttend
        case .didNotAttend:
            self = .didNotAttend
        case .unspecified:
            self = .unspecified
        case .expired:
            self = .expired
        case .notStarted:
            self = .notStarted
        }
    }
}
//private extension AppointmentDetailsDisplayable {
//    init(from appointment: AppointmentDetail) {
//        var selectedAvatar: SelectedAvatar?
//        if let advisor = appointment.advisor {
//            selectedAvatar = SelectedAvatar(id: advisor.id,
//                                            name: advisor.name,
//                                            imageURL: advisor.avatar)
//        }
//        self.init(
//            id: appointment.id,
//            clientID: appointment.client.id,
//            clientName: appointment.client.name,
//            advisor: selectedAvatar,
//            store: SelectionListItem(id: appointment.store.id, title: appointment.store.name),
//            type: SelectionListItem(id: appointment.channel.key.rawValue, title: appointment.channel.label),
//            service: SelectionListItem(id: appointment.topic.id, title: appointment.topic.title),
//            date: DateAndSlot(date: appointment.startTime.value,
//                              slot: CalendarSlot(startTime: appointment.startTime.value,
//                                                 endTime: appointment.endTime.value)),
//            notes: appointment.comments,
//            isEditable: appointment.isEditable && appointment.startTime.value > Date(),
//            isCancellable: appointment.isCancellable,
//            isCancelled: appointment.isCancelled,
//            attendance: .notStarted)
//    }
//}
