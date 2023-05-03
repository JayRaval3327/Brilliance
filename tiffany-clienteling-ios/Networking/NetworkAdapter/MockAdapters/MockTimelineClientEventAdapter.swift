// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit

class MockTimelineClientEventAdapter: TimelineClientEventAdapter {

    private enum FormFieldKeys {
        static let date = "date"
        static let time = "time"
        static let comment = "comment"
    }

    private var eventData = AnyFormData(data: [
        FormFieldKeys.date: Date(),
        FormFieldKeys.time: Date(),
        FormFieldKeys.comment: "This is the even comment"
    ])

    func getTimelineClientEventFields(mode: TimelineClientEventSceneMode,
                                      eventTypeID: String) -> AnyPublisher<Result<TimelineClientEventDisplayable, ErrorDisplayable>, Error> {
        let section = FormSection<AnyFormData>(fields: [
            .date(title: "Date",
                  validator: .required,
                  keyPath: \AnyFormData[dynamicMember: FormFieldKeys.date]),
            .time(title: "Time",
                  validator: .required,
                  keyPath: \AnyFormData[dynamicMember: FormFieldKeys.time]),
            .textArea(title: "Comment",
                      placeHolder: "Write your comment here",
                      maximumCharacters: 80,
                      keyPath: \AnyFormData[dynamicMember: FormFieldKeys.comment])
        ])
        if let eventID = mode.eventID {
            print(eventID)
            // Call to server to get the data
            return Just(.success(
                TimelineClientEventDisplayable(clientID: UUID().uuidString,
                                               form: AnyFormDisplayable(sections: [section], data: self.eventData))
            ))
            .setFailureType(to: Error.self)
            .delay(for: 0.2, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
        } else {
            let defaultCreateEventData = AnyFormData(data: [
                FormFieldKeys.date: Date()
            ])
            return Just(.success(
                TimelineClientEventDisplayable(clientID: UUID().uuidString,
                                               form: AnyFormDisplayable(sections: [section], data: defaultCreateEventData))
            ))
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
        }
    }

    func createTimelineClientEvent(clientID: String,
                                   eventTypeID: String,
                                   data: AnyFormData) -> AnyPublisher<Result<Void, ErrorDisplayable>, Error> {
        guard let date: Date = data.getData(forKey: FormFieldKeys.date),
              let time: Date = data.getData(forKey: FormFieldKeys.time) else {
            return Just(.failure(ErrorDisplayable(localizedDescription: "No enough data"))) // Shouldn't happen
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
        let comment: String? = data.getData(forKey: FormFieldKeys.comment)

        print("Date: ", date)
        print("Time: ", time)
        print("Comment: ", comment ?? "")

        return Just(.success(()))
            .setFailureType(to: Error.self)
            .delay(for: 0.2, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }

    func updateTimelineClientEvent(eventID: String,
                                   eventTypeID: String,
                                   clientID: String,
                                   data: AnyFormData) -> AnyPublisher<Result<Void, ErrorDisplayable>, Error> {
        guard let date: Date = data.getData(forKey: FormFieldKeys.date),
              let time: Date = data.getData(forKey: FormFieldKeys.time) else {
            return Just(.failure(ErrorDisplayable(localizedDescription: "No enough data"))) // Shouldn't happen
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
        let comment: String? = data.getData(forKey: FormFieldKeys.comment)

        self.eventData = AnyFormData(data: [
            FormFieldKeys.date: date,
            FormFieldKeys.time: time,
            FormFieldKeys.comment: comment
        ])

        return Just(.success(()))
            .setFailureType(to: Error.self)
            .delay(for: 0.2, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }

    func deleteTimelineClientEvent(eventID: String,
                                   eventTypeID: String,
                                   clientID: String) -> AnyPublisher<Result<Void, ErrorDisplayable>, Error> {
        return Just(.success(()))
            .setFailureType(to: Error.self)
            .delay(for: 0.2, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
}
