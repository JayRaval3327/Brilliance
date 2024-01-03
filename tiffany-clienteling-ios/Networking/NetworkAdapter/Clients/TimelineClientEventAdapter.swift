// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit

enum TimelineEventType: String {
    case postal
    case clientContact
    case storeVisit
    case storePickup

    var hasTime: Bool {
        switch self {
        case .postal:
            return false
        case .clientContact:
            return true
        case .storeVisit:
            return true
        case .storePickup:
            return true
        }
    }
}

extension NetworkAdapter: TimelineClientEventAdapter {

    private enum Labels {
        static let dateTitle = MKLocalizedString("timeline-client-event.fields.date.title",
                                                 comment: "The title of date field in timeline client event")
        static let timeTitle = MKLocalizedString("timeline-client-event.fields.time.title",
                                                 comment: "The title of time field in timeline client event")
        static let commentTitle = MKLocalizedString("timeline-client-event.fields.comment.title",
                                                    comment: "The title of comment field in timeline client event")
        static let commentPlaceholder = MKLocalizedString("timeline-client-event.fields.comment.placeholder",
                                                          comment: "The placeholder of comment field in timeline client event")
    }

    private enum FormFieldKeys {
        static let date = "date"
        static let time = "time"
        static let comment = "comment"
    }

    func getTimelineClientEventFields(mode: TimelineClientEventSceneMode,
                                      eventTypeID: String) -> AnyPublisher<Result<TimelineClientEventDisplayable, ErrorDisplayable>, Error> {
        guard let eventType = TimelineEventType(rawValue: eventTypeID) else {
            return Just(.failure(ErrorDisplayable(localizedDescription: "Event type hasn't found")))
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }

        var fields: [GFField<AnyFormData>] = [
            .date(title: Labels.dateTitle,
                  validator: .required,
                  keyPath: \AnyFormData[dynamicMember: FormFieldKeys.date]),
            .textArea(title: Labels.commentTitle,
                      placeHolder: Labels.commentPlaceholder,
                      keyPath: \AnyFormData[dynamicMember: FormFieldKeys.comment])
        ]
        if eventType.hasTime {
            fields.insert(.time(title: Labels.timeTitle,
                                validator: .required,
                                keyPath: \AnyFormData[dynamicMember: FormFieldKeys.time]), at: 1)
        }
        let section = FormSection<AnyFormData>(fields: fields)
        if let eventID = mode.eventID {
            return self.getTimelineClientEventFields(eventID: eventID, section: section)

        } else {
            if case .create(let clientID) = mode {
                let data = AnyFormData(data: [
                    FormFieldKeys.date: Date()
                ])
                return Just(.success(
                    TimelineClientEventDisplayable(clientID: clientID,
                                                   form: AnyFormDisplayable(sections: [section], data: data))
                ))
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
            } else {
                return Just(.failure(ErrorDisplayable(localizedDescription: "Shouldn't happen")))
                    .setFailureType(to: Error.self)
                    .eraseToAnyPublisher()
            }
        }
    }

    func createTimelineClientEvent(clientID: String,
                                   eventTypeID: String,
                                   data: AnyFormData) -> AnyPublisher<Result<Void, ErrorDisplayable>, Error> {
        guard let eventType = TimelineEventType(rawValue: eventTypeID),
              let date: Date = data.getData(forKey: FormFieldKeys.date) else {
            return Just(.failure(ErrorDisplayable(localizedDescription: "No enough data")))
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }

        let interactionDate = date
        var interactionDateTime = Date()
        let comment: String? = data.getData(forKey: FormFieldKeys.comment)
        let reason: String = data.reason
        if eventType.hasTime {
            guard let time: Date = data.getData(forKey: FormFieldKeys.time) else {
                return Just(.failure(ErrorDisplayable(localizedDescription: "No enough data"))) // Shouldn't happen
                    .setFailureType(to: Error.self)
                    .eraseToAnyPublisher()
            }
            let timeInterval = time.timeIntervalSince(Calendar.current.startOfDay(for: time))
            interactionDateTime = Calendar.current.startOfDay(for: date).addingTimeInterval(timeInterval)
        }

        let createInteractionData = self.getCreateInteractionBody(eventType: eventType,
                                                                  clientID: clientID,
                                                                  interactionDate: interactionDate,
                                                                  interactionDateTime: interactionDateTime,
                                                                  reason: reason,
                                                                  comment: comment)
        return self.networking.interactionsControllerCreateV3(body: createInteractionData)
            .unwrapDefaultSuccessResponse()
            .onFinished { [weak self] in
                self?.updateClientTimeline(for: clientID)
            }
            .mapToResultViewModel { _ in }
    }

    func updateTimelineClientEvent(eventID: String,
                                   eventTypeID: String,
                                   clientID: String,
                                   data: AnyFormData) -> AnyPublisher<Result<Void, ErrorDisplayable>, Error> {
        guard let eventType = TimelineEventType(rawValue: eventTypeID),
              let date: Date = data.getData(forKey: FormFieldKeys.date) else {
            return Just(.failure(ErrorDisplayable(localizedDescription: "No enough data")))
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }

        let interactionDate = date
        let comment: String = data.getData(forKey: FormFieldKeys.comment) ?? ""

        let interactionData: PatchInteractionBodyV3

        if eventType.hasTime {
            guard let time: Date = data.getData(forKey: FormFieldKeys.time) else {
                return Just(.failure(ErrorDisplayable(localizedDescription: "No enough data"))) // Shouldn't happen
                    .setFailureType(to: Error.self)
                    .eraseToAnyPublisher()
            }
            let timeInterval = time.timeIntervalSince(Calendar.current.startOfDay(for: time))
            let interactionDateTime = Calendar.current.startOfDay(for: date).addingTimeInterval(timeInterval)

            interactionData = .updateManualDateTimeInteraction(UpdateManualDateTimeInteraction(
                action: .updateManualDateTimeInteraction,
                datetime: .init(value: interactionDateTime),
                note: comment))
        } else {
            interactionData = .updateManualDateInteraction(UpdateManualDateInteraction(
                action: .updateManualDateInteraction,
                date: .init(value: interactionDate),
                note: comment))
        }

        return self.networking.interactionsControllerUpdateInteractionV3(interactionId: eventID, body: interactionData)
            .unwrapDefaultSuccessResponse()
            .onFinished { [weak self] in
                self?.updateClientTimeline(for: clientID)
            }
            .mapToResultViewModel { _ in }
    }

    func deleteTimelineClientEvent(eventID: String,
                                   eventTypeID: String,
                                   clientID: String) -> AnyPublisher<Result<Void, ErrorDisplayable>, Error> {
        return self.networking.interactionsControllerDeleteV3(interactionId: eventID)
            .unwrapDefaultSuccessResponse()
            .onFinished { [weak self] in
                self?.updateClientTimeline(for: clientID)
            }
            .mapToResultViewModel { _ in }
    }
}

extension NetworkAdapter {
    func getTimelineClientEventFields(eventID: String,
                                      section: FormSection<AnyFormData>) -> AnyPublisher<Result<TimelineClientEventDisplayable, ErrorDisplayable>, Error> {
        return self.networking.interactionsControllerGetInteractionByIdV3(interactionId: eventID)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { interaction in
                var data = AnyFormData(data: [:])
                let clientID: String
                switch interaction {
                case .manualDateInteraction(let dateInteraction):
                    clientID = dateInteraction.clientId
                    data[dynamicMember: FormFieldKeys.date] = dateInteraction.date.value
                    switch dateInteraction.metadata {
                    case .interactionPostalMetadata(let metadata):
                        data[dynamicMember: FormFieldKeys.comment] = metadata.note ?? ""
                    }
                case .manualDateTimeInteraction(let datetimeInteraction):
                    clientID = datetimeInteraction.clientId
                    data[dynamicMember: FormFieldKeys.date] = datetimeInteraction.datetime.value
                    data[dynamicMember: FormFieldKeys.time] = datetimeInteraction.datetime.value
                    switch datetimeInteraction.metadata {
                    case .interactionClientContactMetadata(let metadata):
                        data[dynamicMember: FormFieldKeys.comment] = metadata.note ?? ""
                    case .interactionStoreVisitMetadata(let metadata):
                        data[dynamicMember: FormFieldKeys.comment] = metadata.note ?? ""
                    case .interactionVisitPickUpMetadata(let metadata):
                        data[dynamicMember: FormFieldKeys.comment] = metadata.note ?? ""
                    }
                case .standardInteraction:
                    clientID = ""
                }
                return TimelineClientEventDisplayable(clientID: clientID,
                                                      form: AnyFormDisplayable(sections: [section], data: data))
            }
    }

    func getCreateInteractionBody(eventType: TimelineEventType,
                                  clientID: String,
                                  interactionDate: Date,
                                  interactionDateTime: Date,
                                  reason: String,
                                  comment: String?) -> CreateInteractionV3 {
        switch eventType {
        case .postal:
            return .createManualDateInteraction(CreateManualDateInteraction(
                clientId: clientID,
                date: .init(value: interactionDate),
                metadata: .interactionPostalMetadata(InteractionPostalMetadata(context: .postal, note: comment)),
                reason: reason,
                type: .manualDateInteraction))
        case .clientContact:
            return .createManualDateTimeInteraction(CreateManualDateTimeInteraction(
                clientId: clientID,
                datetime: .init(value: interactionDateTime),
                metadata: .interactionClientContactMetadata(InteractionClientContactMetadata(context: .clientContact, note: comment)),
                reason: reason,
                type: .manualDateTimeInteraction))
        case .storeVisit:
            return .createManualDateTimeInteraction(CreateManualDateTimeInteraction(
                clientId: clientID,
                datetime: .init(value: interactionDateTime),
                metadata: .interactionStoreVisitMetadata(InteractionStoreVisitMetadata(context: .storeVisit, note: comment)),
                reason: reason,
                type: .manualDateTimeInteraction))
        case .storePickup:
            return .createManualDateTimeInteraction(CreateManualDateTimeInteraction(
                clientId: clientID,
                datetime: .init(value: interactionDateTime),
                metadata: .interactionVisitPickUpMetadata(InteractionVisitPickUpMetadata(context: .visitPickUp, note: comment)),
                reason: reason,
                type: .manualDateTimeInteraction))
        }
    }
}

