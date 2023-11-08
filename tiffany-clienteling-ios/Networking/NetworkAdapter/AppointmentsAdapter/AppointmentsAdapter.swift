// Copyright © 2022 LVMH. All rights reserved.

 import Foundation
 import Combine
 import MaisonKit
 import Moya

extension NetworkAdapter: AppointmentsAdapter {
    func getAppointmentsCalendar(selectedFilters: MaisonKit.SelectedFilters) -> AnyPublisher<Result<AppointmentsCalendarDisplayable, ErrorDisplayable>, Error> {
        self.updateAppointments()
        return self.allAppointmentsStore.storedValue
            .mapToResultViewModel(responseMap: { response in
                switch response {
                case .success(let data):
                    return AppointmentsCalendarDisplayable(from: GetAppointmentsEventResponseV2(appointments: data))
                case .failure(let error): throw error
                }
            })
    }

    func getAppointmentsData() -> AnyPublisher<Result<AppointmentsDisplayable, ErrorDisplayable>, Error> {
        self.updateAppointments()
        return self.allAppointmentsStore.storedValue
            .mapToResultViewModel(responseMap: { response in
                switch response {
                case .success(let appointments):
                    return AppointmentsDisplayable(unassignedAppointments: [], futureAppointments: Array(from: appointments))
                case .failure(let error): throw error
                }
            })
    }

    func getUnassignedAppointments(selectedFilters: MaisonKit.SelectedFilters) -> AnyPublisher<Result<MaisonKit.UnassignedAppointmentsDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        return Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }
    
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
                    SelectionListItem(id: $0.key.rawValue, title: MKLocalizedString($0.label, comment: ""))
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
        return self.networking.getAppointmentsV1AppointmentsTimeslots(beginPeriod: ISO8601DateString(value: .now),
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
         self.allAppointmentsStore.update(from: publisher)
     }
    
    @discardableResult
    private func updateAppointmentDetails(for appointmentID: String) -> AnyPublisher<Result<AppointmentEventV2, ErrorDisplayable>, Never> {
        let publisher = self.networking
            .appointmentFindOne(appointmentId: appointmentID)
            .unwrapDefaultSuccessResponse()
            .map { $0 }

        return self.appointmentDetailsStore.update(objectID: appointmentID, from: publisher)
    }
 }

private extension AppointmentDetailsDisplayable {
    init(from appointmentEvent: AppointmentEventV2) {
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
                  attendance: AppointmentAttendance(from: appointmentEvent.appointmentAttendanceStatus,
                                                    startTime: appointmentEvent.startTime.value,
                                                    endTime: appointmentEvent.endTime.value))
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

extension AppointmentEventV2 {
    
    private enum Labels {
        static let categoryValueLabel = MKLocalizedString("appointment.category.value", comment: "")
        static let typeValueLabel = MKLocalizedString("appointment.type.value",
                                                       comment: "")
    }
    
    var localizedCategory: String {
        return (self.category?.rawValue).map { String(format: Labels.categoryValueLabel, $0) } ?? ""
    }
    var localizedType: String {
        return (self.type?.rawValue).map { MKLocalizedString($0, comment: "") } ?? ""
    }
}
extension Array where Element == TimelineDisplayable.Section {
    init(from appointments: [AppointmentEventV2]) {
        let appointmentsByDate = Dictionary(grouping: appointments) { appointment in
            return Calendar.autoupdatingCurrent.dateComponents([.year, .month, .day], from: appointment.startTime.value)
        }

        let sections: [TimelineDisplayable.Section] = appointmentsByDate.keys.sorted().compactMap { components in
            guard let date = Calendar.autoupdatingCurrent.date(from: components),
                  let appointments = appointmentsByDate[components] else {
                return nil
            }
            let entries = appointments.sorted { $0.startTime.value < $1.startTime.value }.map(TimelineDisplayable.Entry.init)
            return TimelineDisplayable.Section(title: DateFormatter.medium.string(from: date), items: entries)
        }
        
        self = sections
    }

    init(from appointments: [UnassignedAppointment]) {
        let appointmentsByDate = Dictionary(grouping: appointments) { appointment in
            return Calendar.autoupdatingCurrent.dateComponents([.year, .month, .day], from: appointment.startTime.value)
        }

        let sections: [TimelineDisplayable.Section] = appointmentsByDate.keys.sorted().compactMap { components in
            guard let date = Calendar.autoupdatingCurrent.date(from: components),
                  let appointments = appointmentsByDate[components] else {
                return nil
            }
            let entries = appointments.sorted { $0.startTime.value < $1.startTime.value }.map(TimelineDisplayable.Entry.init)
            return TimelineDisplayable.Section(title: DateFormatter.medium.string(from: date), items: entries)
        }

        self = sections
    }
}
private extension AppointmentsCalendarDisplayable {
    init(from response: GetAppointmentsEventResponseV2) {

        let numberOfIndicators: [DateComponents: UInt] = [:]

        let appointmentsByDate = Dictionary(grouping: response.appointments) { appointment in
            return Calendar.autoupdatingCurrent.dateComponents([.year, .month, .day], from: appointment.startTime.value)
        }
        var appointments: [DateComponents: TimelineDisplayable.Section] = appointmentsByDate.mapValues { items in
            let entries = items.sorted { $0.startTime.value < $1.startTime.value }.map(TimelineDisplayable.Entry.init)
            let sectionTitle = DateFormatter.medium.string(from: items.first!.startTime.value)
            return TimelineDisplayable.Section(title: sectionTitle,
                                               items: entries)
        }
//        if !appointments.isEmpty {
//            appointments.fill(from: response.datePeriod.startDate.value,
//                              to: response.datePeriod.endDate.value)
//        }

        self = .init(appointments: appointments,
                     numberOfIndicators: numberOfIndicators,
                     filters: [],
                     selectedFilters: [:])
    }
}

extension TopicGroup {
    var localizedTitle: String {
        return MKLocalizedString(self.title, comment: "")
    }
}

extension TimeSlot {
    var startTimeDate : Date? {
        return DateFormatter.utcDateTimeOnly.date(from: self.startTime)
    }
    
    var endTimeDate : Date? {
        return DateFormatter.utcDateTimeOnly.date(from: self.endTime)
    }
}

private extension DateFormatter {
    static let utcDateTimeOnly: DateFormatter = {
        let formatter = utcDateOnly
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        return formatter
    }()
}

