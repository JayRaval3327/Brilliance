// Copyright © 2022 LVMH. All rights reserved.

import Combine
import MaisonKit
import StylableSwiftUI
import MaisonKitUI

struct MockEditClientAdapter: EditClientAdapter {
    func getConfirmEditClientFields(clientID: String, data: AnyFormData) -> AnyPublisher<Result<[EditedField], ErrorDisplayable>, Error> {
        return Just(.success([
            EditedField(operation: .added, title: "Last name", value: "Squarepants"),
            EditedField(operation: .removed, title: "Date", value: DateFormatter.medium.string(from: Date())),
            EditedField(operation: .updated, title: "Birthday", value: "February 9th")
        ]))
        .setFailureType(to: Error.self)
        .delay(for: 0.2, scheduler: DispatchQueue.main)
        .eraseToAnyPublisher()
    }

    func saveClient(clientID: String, data: AnyFormData) -> AnyPublisher<Result<Void, ErrorDisplayable>, Error> {
        return Just(.success(()))
            .setFailureType(to: Error.self)
            .delay(for: 0.2, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }

    // Relevant in case the flag `editClientWizard` is off
    func getEditClientFields(clientID: String) -> AnyPublisher<Result<AnyFormDisplayable, ErrorDisplayable>, Error> {
        let section = FormSection<AnyFormData>(fields: [
            .text(title: "First name", keyPath: \AnyFormData[dynamicMember: "firstName"]),
            .date(title: "Date", keyPath: \AnyFormData.dateToShow),
            .birthday(title: "Birthday", keyPath: \AnyFormData.birthday)
        ])
        let originalData: [String: Any] = [
            "firstName": "Spongebob",
            "dateToShow": Date(),
            "birthday": Birthday(day: 10, month: 2)
        ]

        let data = AnyFormData(data: originalData)
        return Just(.success(
            AnyFormDisplayable(sections: [section], data: data)
        ))
        .setFailureType(to: Error.self)
        .delay(for: 0.2, scheduler: DispatchQueue.main)
        .eraseToAnyPublisher()
    }

    // Relevant in case the flag `editClientWizard` is on
    func getEditClientFormWizard(clientID: String) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
        return Just(.success(getClientFormWizard()))
            .setFailureType(to: Error.self)
            .delay(for: 0.2, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }

    // Relevant in case the flag `editClientWizard` is on
    func validateEditClientPage(clientID: String, page: GenericForm.Page<AnyFormData>, data: AnyFormData) -> Future<Void, GenericForm.ValidationError> {
        return Future { promise in
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                if page.id == "1" {
                    if Bool.random() {
                        promise(.success(()))
                    } else {
                        let errors = [
                            GenericForm.FieldError(fieldID: "firstName", variant: .error, icon: nil, message: "An error occurred"),
                            GenericForm.FieldError(fieldID: "lastName", variant: .warning, icon: nil, message: "An error occurred")
                        ]
                        promise(.failure(.fields(errors)))
                    }
                } else {
                    if Bool.random() {
                        promise(.success(()))
                    } else {
                        promise(.failure(.general(ErrorDisplayable(localizedDescription: "hii doesn't work"))))
                    }
                }
            }
        }
    }
}
