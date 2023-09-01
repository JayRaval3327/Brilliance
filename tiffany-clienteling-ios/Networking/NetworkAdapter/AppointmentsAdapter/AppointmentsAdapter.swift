// Copyright © 2022 LVMH. All rights reserved.

 import Foundation
 import Combine
 import MaisonKit
 import Moya

extension NetworkAdapter: AppointmentsAdapter {
    func getAvailableAdvisors(storeID: String) -> AnyPublisher<Result<[MaisonKit.SelectedAvatar], MaisonKit.ErrorDisplayable>, Error> {
        return Just(.success([]))
        .delay(for: .seconds(1), scheduler: DispatchQueue.main)
        .setFailureType(to: Error.self)
        .eraseToAnyPublisher()
    }
    
    func getUnassignedAndFutureAppointments() -> AnyPublisher<Result<MaisonKit.AppointmentsContainerDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        return Just(.success(AppointmentsContainerDisplayable(unassignedAppointments: [])))
        .delay(for: .seconds(1), scheduler: DispatchQueue.main)
        .setFailureType(to: Error.self)
        .eraseToAnyPublisher()
    }
    
    
    func getAppointmentStoreOptions() -> AnyPublisher<Result<[SelectionListItem], ErrorDisplayable>, Error> {
//        return self.networking.getAppointmentsV1AppointmentsTerritories(topicId: "")
//            .unwrapDefaultSuccessResponse()
//            .mapToResultViewModel { territories in
//                return territories.territories.map {
//                    SelectionListItem(id: $0.id, title: $0.name)
//                }
//            }
        
        return Just(.success([SelectionListItem(id: "00001", title: "New York City - 57th Street")]))
        .delay(for: .seconds(1), scheduler: DispatchQueue.main)
        .setFailureType(to: Error.self)
        .eraseToAnyPublisher()

    }
    
    func getAppointmentTypeOptions(storeID: String) -> AnyPublisher<Result<[SelectionListItem], ErrorDisplayable>, Error> {
        return Just(.success([SelectionListItem(id: UUID().uuidString, title: "In-Store Appointment"),
                              SelectionListItem(id: UUID().uuidString, title: "Virtual Appointment")]))
        .delay(for: .seconds(1), scheduler: DispatchQueue.main)
        .setFailureType(to: Error.self)
        .eraseToAnyPublisher()
    }
    
    
    
    func getAppointmentServiceOptions(storeID: String) -> AnyPublisher<Result<[SelectionListItem], ErrorDisplayable>, Error> {
        return Just(.success([SelectionListItem(id: "Sales_All", title: "Sales All"),
                              SelectionListItem(id: "Services", title: "Services"),
                              SelectionListItem(id: "Celebration", title: "Celebration"),
                              SelectionListItem(id: "Sales_L&E", title: "Sales L&E")]))
        .delay(for: .seconds(1), scheduler: DispatchQueue.main)
        .setFailureType(to: Error.self)
        .eraseToAnyPublisher()
    }
    
    func getAvailableSlots(storeID: String, serviceID: String) -> AnyPublisher<Result<[Date : [MaisonKit.CalendarSlot]], MaisonKit.ErrorDisplayable>, Error> {
        return self.networking.getAppointmentsV1AppointmentsTimeslots(beginPeriod: ISO8601DateString(value: .now),
                                                                      endPeriod: ISO8601DateString(value: Calendar.current.date(byAdding: .weekOfYear, value: 1, to: Date())!))
//        self.networking.getAppointmentsV1AppointmentsTerritoriesTimeslots(territoryId: storeID,
//                                                                          topicId: serviceID,
//                                                                          beginPeriod: nil,
//                                                                          endPeriod: nil)
        .unwrapDefaultSuccessResponse()
//        .map { $0.timeslots }
        .mapToResultViewModel { timeslots in
            let slotsArray = timeslots.timeslots.map {
                CalendarSlot(startTime: $0.startTime.value,
                             endTime: $0.endTime.value)
            }
            return Dictionary(grouping: slotsArray) {
                Calendar.current.startOfDay(for: $0.startTime)
            }
        }

//        .mapToViewModel { timeslots in
//            let slotsArray = timeslots.timeslots.map {
//                CalendarSlot(startTime: $0.startTime.value,
//                             endTime: $0.endTime.value)
//            }
//            return Dictionary(grouping: slotsArray) {
//                Calendar.current.startOfDay(for: $0.startTime)
//            }
//        }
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
        return Future { promise in
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
//                self.appointmentDetailsSubject.send(buildAppointment(notes: notes))
                promise(.success(()))
            }
        }
    }
    
    func getAppointmentClientOutreachChannels(clientID: String) -> AnyPublisher<Result<MaisonKit.OutreachSelectionDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        return self.networking.clientsControllerFindOutreachOne(clientId: clientID, channels: [.voice, .text, .physical])
            .unwrapDefaultSuccessResponse()
            .map(\.data.result.channels)
            .mapToResultViewModel { channels in
                return OutreachSelectionDisplayable(entries: channels.compactMap { OutreachSelectionEntry(channel: $0) })
            }
    }
    
    func getAppointmentTemplates(clientID: String) -> AnyPublisher<Result<MaisonKit.TemplatesDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        return Just(.success(TemplatesDisplayable(
            templates: [.blankTemplate],
            languages: [
                TemplateLanguage(code: "en", name: "English"),
                TemplateLanguage(code: "fr", name: "Francais"),
                TemplateLanguage(code: "es", name: "Español"),
                TemplateLanguage(code: "it", name: "Italiano")
            ],
            placeholders: [TemplatePlaceholder.replace(placeholder: "{@Client.name}", replaceWith: clientID)])))
        .setFailureType(to: Error.self)
        .eraseToAnyPublisher()
    }
    
    func createAppointmentInteraction(interaction: MaisonKit.OutreachInteractionCreation) -> MaisonKit.VoidResultPublisher {
        return Just(.success(()))
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
    
     
     func createAppointment(data: BookAppointmentDisplayable) -> Future<String, ErrorDisplayable> {
//         guard let channel = ChannelKey(rawValue: data.type.id) else {
//             return Future { promise in
//                 promise(.failure(ErrorDisplayable(localizedDescription: "No correct channel found")))
//             }
//         }

         let appointmentEvent = CreateAppointmentEventBody(category: data.service.id, //TODO: Check this
                                                           clientId: data.clientID,
                                                           comments: data.notes,
                                                           endTime: ISO8601DateTime(value: data.date.slot.endTime),
                                                           startTime: ISO8601DateTime(value: data.date.slot.startTime),
                                                           storeCode: data.store.id,
                                                           type: data.type.title)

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
 

     
     func getAppointmentStoreOptions(topicID: String) -> AnyPublisher<[SelectionListItem], ErrorDisplayable> {
         return self.networking.getAppointmentsV1AppointmentsTerritories(topicId: topicID)
             .unwrapDefaultSuccessResponse()
             .mapToViewModel { territories in
                 return territories.territories.map {
                     SelectionListItem(id: $0.id, title: $0.name)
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
     
     func getAvailableSlots(topicID: String, storeID: String) -> AnyPublisher<[Date: [CalendarSlot]], ErrorDisplayable> {
         return self.networking.getAppointmentsV1AppointmentsTerritoriesTimeslots(territoryId: storeID,
                                                                                  topicId: topicID,
                                                                                  beginPeriod: nil,
                                                                                  endPeriod: nil)
         .unwrapDefaultSuccessResponse()
         .mapToViewModel { timeslots in
             let slotsArray = timeslots.timeslots.map {
                 CalendarSlot(startTime: $0.startTime.value,
                              endTime: $0.endTime.value)
             }
             return Dictionary(grouping: slotsArray) {
                 Calendar.current.startOfDay(for: $0.startTime)
             }
         }
     }
     
     func getAppointmentDetails(appointmentID: String) -> AnyPublisher<Result<AppointmentDetailsDisplayable, ErrorDisplayable>, Error> {
         
         return self.networking.appointmentFindOne(appointmentId: appointmentID)
             .unwrapDefaultSuccessResponse()
             .mapToResultViewModel { appointmentEvent in
                 return AppointmentDetailsDisplayable(id: appointmentEvent.id,
                                                      clientID: appointmentEvent.client?.id ?? "",
                                                      clientName: appointmentEvent.client?.name ?? "",
                                                      advisor: SelectedAvatar(id: appointmentEvent.advisor.id,
                                                                              name: appointmentEvent.advisor.name,
                                                                              imageURL: nil),
                                                      store: SelectionListItem(id: appointmentEvent.store?.code ?? "",
                                                                               title: appointmentEvent.store?.name ?? ""),
                                                      type: SelectionListItem(id: appointmentEvent.type?.rawValue ?? "",
                                                                              title: appointmentEvent.type?.rawValue ?? ""),
                                                      service: SelectionListItem(id: appointmentEvent.category?.rawValue ?? "",
                                                                                 title: appointmentEvent.category?.rawValue ?? ""),
                                                      date: DateAndSlot(date: appointmentEvent.startTime.value,
                                                                        slot: CalendarSlot(id: UUID().uuidString,
                                                                                           startTime: appointmentEvent.startTime.value,
                                                                                           endTime: appointmentEvent.endTime.value)),
                                                      notes: appointmentEvent.comments,
                                                      isEditable: false,
                                                      isCancellable: true,
                                                      isCancelled: false)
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
//         switch appointment.channel.key {
//         case .call:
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
     
     private func buildAppointment(notes: String? = nil, isCancelled: Bool = false) -> AppointmentDetailsDisplayable {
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
             isCancelled: isCancelled)
     }
 }
