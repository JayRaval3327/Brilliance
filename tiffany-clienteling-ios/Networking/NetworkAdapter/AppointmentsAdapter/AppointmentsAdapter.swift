// Copyright © 2022 LVMH. All rights reserved.

 import Foundation
 import Combine
 import MaisonKit
 import Moya

extension NetworkAdapter: AppointmentsAdapter {
    
    func getAppointmentStoreOptions() -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error> {
        return self.networking.usersControllerFindCurrent()
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { response in
                let options = response.data.result.stores?.map {
                    SelectionListItem(id: $0.code, title: $0.name)
                } ?? []
                let defaultSelection = options.first { $0.id == response.data.result.store.code }
                return FieldOptions(options: options, defaultSelection: defaultSelection)
            }
    }
    
    func getAppointmentTypeOptions(storeID: String) -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error> {
        return self.networking.getAppointmentsV1AppointmentsChannels()
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { channels in
                let options = channels.channels.map {
                    SelectionListItem(id: $0.key.rawValue, title: MKLocalizedString($0.label, comment: $0.key.rawValue))
                }
                return FieldOptions(options: options)
            }
    }
    
    func getAppointmentServiceOptions(storeID: String, advisorID: String?) -> AnyPublisher<Result<FieldOptions<SelectionListItem>, ErrorDisplayable>, Error> {
        return self.networking.getAppointmentsV1AppointmentsTopics()
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { topics in
                let options = topics.topics.map {
                    SelectionListItem(id: $0.id, title: $0.localizedTitle)
                }
                return FieldOptions(options: options)
            }
    }
    
    func getAvailableSlots(storeID: String,
                           serviceID: String,
                           advisorID: String?) -> AnyPublisher<Result<[Date: CalendarSlotsDisplayable], ErrorDisplayable>, Error> {
        return self.networking.getAppointmentsV2AppointmentsTimeslots(beginPeriod: ISO8601DateString(value: .now),
                                                                      endPeriod: ISO8601DateString(value: Calendar.current.date(byAdding: .month, value: 3, to: Date())!))
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { timeslots in
            let slotsArray = timeslots.timeslots
                .filter { $0.startTimeDate.map { $0 >= .now } ?? false }
                .compactMap { timeSlot -> CalendarSlot? in
                    guard let startTime = timeSlot.startTimeDate, let endTime = timeSlot.endTimeDate else {
                        return nil
                    }
                    return CalendarSlot(startTime: startTime, endTime: endTime)
                }
            return Dictionary(grouping: slotsArray) {
                Calendar.current.startOfDay(for: $0.startTime)
            }.mapValues { slotsArray in
                CalendarSlotsDisplayable(slots: slotsArray, numberOfIndicators: 2)
            }
        }
    }
    
    func getAvailableAdvisors(storeID: String) -> AnyPublisher<Result<FieldOptions<SelectedAvatar>, ErrorDisplayable>, Error> {
        return Just(.success(FieldOptions(options: [])))
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
    
    func getUnassignedAppointments(selectedFilters: MaisonKit.SelectedFilters) -> AnyPublisher<Result<UnassignedAppointmentsList, ErrorDisplayable>, Error> {
        return Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }
    
    func getAppointmentClientOutreachChannels(clientID: String,
                                              context: AppointmentActionOutreachContext) -> AnyPublisher<Result<OutreachSelectionDisplayable, ErrorDisplayable>, Error> {
        return self.getClientOutreachChannels(clientID: clientID, channelTypes: [.text])
    }

    func getAppointmentTemplates(appointmentID: String,
                                 clientID: String,
                                 context: AppointmentActionOutreachContext) -> AnyPublisher<Result<TemplatesDisplayable, ErrorDisplayable>, Error> {
        return self.getTemplates(clientId: clientID)
    }
    
    func createAppointmentInteraction(interaction: OutreachInteractionCreation, appointmentID: String, context: AppointmentActionOutreachContext) -> VoidResultPublisher {
        return self.createInteraction(interaction: interaction)
    }
    
    func setAppointmentAttendance(appointmentID: String, didAttend: Bool) -> Future<Void, ErrorDisplayable> {
        return self.networking.patchAppointmentsV1AppointmentsAppointmentIdAttendanceDidAttend(appointmentId: appointmentID,
                                                                                               didAttend: didAttend)
        .unwrapDefaultSuccessResponse()
        .mapToFutureViewModel { [weak self] _ in
            self?.updateAppointmentDetails(for: appointmentID)
        }
    }
    
    func getUnassignedAndFutureAppointments() -> AnyPublisher<Result<AppointmentsContainerDisplayable, ErrorDisplayable>, Error> {
        return Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }
    
    func getAppointments(selectedFilters: MaisonKit.SelectedFilters) -> AnyPublisher<Result<AppointmentsList, ErrorDisplayable>, Error> {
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
    
    func cancelAppointment(appointmentID: String) -> Future<Void, ErrorDisplayable> {
        self.networking.appointmentControllerDelete(appointmentId: appointmentID)
            .unwrapDefaultSuccessResponse()
            .handleEvents(receiveOutput: { [weak self] _ in
                self?.updateAppointments()
                self?.updateAppointmentDetails(for: appointmentID)
            })
            .mapToFutureViewModel { }
    }
    
    func editAppointment(appointmentID: String, notes: String) -> Future<Void, ErrorDisplayable> {
        return self.networking.patchAppointmentsV1AppointmentsAppointmentId(appointmentId: appointmentID,
                                                                            body: EditAppointmentEventBody(comments: notes))
        .unwrapDefaultSuccessResponse()
        .handleEvents(receiveOutput: { [weak self] in
            self?.updateAppointmentDetails(for: appointmentID)
        })
        .mapToFutureViewModel { _ in }
    }
     
     func createAppointment(data: BookAppointmentDisplayable) -> Future<String, ErrorDisplayable> {
         let appointmentEvent = CreateAppointmentEventBody(category: AppointmentEventCategory(rawValue: data.service.id),
                                                           clientId: data.clientID,
                                                           comments: data.notes,
                                                           endTime: ISO8601DateTime(value: data.date.slot.endTime),
                                                           startTime: ISO8601DateTime(value: data.date.slot.startTime),
                                                           storeCode: data.store.id,
                                                           type: ChannelKey(rawValue: data.type.id))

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
     
     func getAppointmentTopicOptions() -> AnyPublisher<[SelectionListItem], ErrorDisplayable> {
         return self.networking.getAppointmentsV1AppointmentsTopics()
             .unwrapDefaultSuccessResponse()
             .mapToViewModel { topics in
                 return topics.topics.map {
                     SelectionListItem(id: $0.id, title: $0.localizedTitle)
                 }
             }
     }
     
     func getAppointmentDetails(appointmentID: String) -> AnyPublisher<Result<AppointmentDetailsDisplayable, ErrorDisplayable>, Error> {
         return self.updateAppointmentDetails(for: appointmentID)
             .mapToResultViewModel { response in
                 switch response {
                 case .success(let appointmentEvent):
                     return AppointmentDetailsDisplayable(from: appointmentEvent)
                 case .failure(let error): throw error
                 }
             }
     }

     // MARK: - Private methods
     private func updateAppointments() {
         let startDate = Calendar.current.date(byAdding: .month, value: -1, to: Date()).map { UTCDate(value: $0) }
         let endDate = Calendar.current.date(byAdding: .month, value: 3, to: Date()).map { UTCDate(value: $0) }

         let publisher = self.networking.getAppointmentsV2Appointments(clientId: nil, startDate: startDate, endDate: endDate, today: nil)
             .unwrapDefaultSuccessResponse()
             .map { $0.appointments }
             .handleEvents(receiveOutput: { [weak self] appointments in
                 guard let self else { return }
                 let todayAppointments = appointments.filter { Calendar.current.isDateInToday($0.startTime.value) }
                 self.appointmentsWidgetSubject.send(.found(self.getAppointmentsWidgetData(from: todayAppointments)))
             })
         self.appointmentStore.update(from: publisher)
     }

     private func parseAppointments(_ appointments: [AppointmentEventDetail]) -> AppointmentsList {
         let result = appointments.reduce([DateComponents: TimelineDisplayable.Section]()) { partialResult, appointment in
             var acc = partialResult
             let entry = TimelineDisplayable.Entry(event: appointment)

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

    @discardableResult
    private func updateAppointmentDetails(for appointmentID: String) -> AnyPublisher<Result<AppointmentEventDetail, ErrorDisplayable>, Never> {
        let publisher = self.networking
            .appointmentFindOne(appointmentId: appointmentID)
            .unwrapDefaultSuccessResponse()
            .map { $0 }

        return self.appointmentDetailsStore.update(objectID: appointmentID, from: publisher)
    }
 }

extension AppointmentAttendance {
    init(from status: AppointmentAttendanceStatus, startTime: Date, endTime: Date) {
        switch status {
        case .didAttend:
            self = .didAttend
        case .didNotAttend:
            self = .didNotAttend
        case .notStarted:
            self = .now >= startTime ? .unspecified : .notStarted
        }
    }
}

extension TopicGroup {
    var localizedTitle: String {
        return MKLocalizedString(self.title, comment: "")
    }
}

extension TimeSlotV2 {
    var startTimeDate: Date? {
        return DateFormatter.utcDateTimeOnly.date(from: self.startTime)
    }
    
    var endTimeDate: Date? {
        return DateFormatter.utcDateTimeOnly.date(from: self.endTime)
    }
}

private extension DateFormatter {
    static let utcDateTimeOnly: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        formatter.calendar = Calendar(identifier: .iso8601)
        formatter.timeZone = TimeZone(abbreviation: "UTC")
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter
    }()
}
