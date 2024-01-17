//
//  MockCreateClientAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 06/11/2023.
//
import Combine
import MaisonKit
import StylableSwiftUI

struct MockCreateClientAdapter: CreateClientAdapter {
    func getCreateClientOptionsFormWizard() -> AnyPublisher<Result<MaisonKit.AnyFormWizardDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        getCreateClientOptionsFormWizard()
    }
    

    func createNewClient(data: AnyFormData) -> Future<CreateClientResult, ErrorDisplayable> {
        return Future { promise in
            DispatchQueue.main.asyncAfter(deadline: .now() + TimeInterval.defaultDelay) {
                Bool.random()
                ? promise(.success(CreateClientResult(clientID: UUID().uuidString)))
                : promise(.failure(ErrorDisplayable(localizedDescription: "Couldn't create the client")))
            }
        }
    }

    func validateCreateClientPage(page: GenericForm.Page<AnyFormData>, data: AnyFormData) -> Future<Void, GenericForm.ValidationError> {
        return Future { promise in
            DispatchQueue.main.asyncAfter(deadline: .now() + TimeInterval.defaultDelay) {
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

    func getCreateClientFormWizard() -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
        return Just(.success(getClientFormWizard()))
            .setFailureType(to: Error.self)
            .delay(for: .seconds(TimeInterval.defaultDelay), scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
}

func getClientFormWizard() -> AnyFormWizardDisplayable {
    let section = GenericForm.Section<AnyFormData>(fields: [
        .text(id: "firstName", title: "First name", validator: .required, keyPath: \AnyFormData[dynamicMember: "firstName"]),
        .text(id: "lastName", title: "Last name", keyPath: \AnyFormData[dynamicMember: "lastName"])
    ])
    let section2 = GenericForm.Section<AnyFormData>(fields: [
        .text(id: "phone", title: "phone", keyboardType: .phonePad, keyPath: \AnyFormData[dynamicMember: "phone"]),
        .text(id: "email", title: "email", keyboardType: .emailAddress, keyPath: \AnyFormData.email)
    ])
    let originalData: [String: Any] = [
        "firstName": "Spongebob",
        "dateToShow": Date()
    ]

    let data = AnyFormData(data: originalData)
    let rules: FieldRuleDictionary<AnyFormData> = [
        "email": [
            .hide(if: { data, _ in
                let phone: String = data[dynamicMember: "phone"]
                return phone.isEmpty
            })],
        "lastName": [
            .disable(if: { data, _ in
                return data[dynamicMember: "firstName"].trimmingCharacters(in: .whitespaces) == "Kerr"
            })]
    ]
    let pages = [
        GenericForm.Page(id: "1",
                         title: "Personal Information",
                         sections: [section]),
        GenericForm.Page(id: "2",
                         title: "Other Information",
                         sections: [section2])
    ]

    return AnyFormWizardDisplayable(structure: GenericForm.Structure(pages: pages, rules: rules),
                                    data: data)
}

extension TimeInterval {
    static var defaultDelay: TimeInterval {
        return CommandLine.arguments.contains("-isRunningUITests") ? 0.01 : 0.5
    }
}
