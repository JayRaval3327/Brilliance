//
//  Client360DetailsAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 14/06/2023.
//

import Foundation
import MaisonKit
import Combine

protocol Client360DetailsAdapter {
    func fetchNotesAndPreferences(clientID: String) -> AnyPublisher<Result<NotesAndPreferencesDisplayable, ErrorDisplayable>, Error>
    func fetchDynamicForm(recordTypeID: String, preferenceID: String?) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error>
    func upsertPrefernce(preferenceID: String?, recordTypeID: String, clientID: String, data: AnyFormData) -> Future<Void, ErrorDisplayable>
    func deletePreference(preferenceID: String, clientID: String) -> Future<Void, ErrorDisplayable>
}

extension NetworkAdapter: Client360DetailsAdapter {
    
    func deletePreference(preferenceID: String, clientID: String) -> Future<Void, ErrorDisplayable> {
        self.networking.preferencesControllerDelete(preferenceId: preferenceID)
            .handleEvents(receiveOutput: { [weak self] _ in
                self?.updateClientNotesAndPreferences(for: clientID)
                self?.updateClientTimeline(for: clientID)
            })
            .mapToFutureViewModel { _ in }
    }

    func upsertPrefernce(preferenceID: String?, recordTypeID: String, clientID: String, data: AnyFormData) -> Future<Void, ErrorDisplayable> {
        if let preferenceID {
            return self.networking.preferencesControllerUpdateClient(recordTypeId: recordTypeID,
                                                                     preferenceId: preferenceID,
                                                                     validationOnly: false,
                                                                     pageId: nil,
                                                                     acceptLanguage: self.currentAcceptLanguageHeaderValue,
                                                                     patchOrPostClient: ResourceFieldChange.createChanges(from: data.data))
            .tryMap({ responses in
                switch responses {
                case .status200, .noContentResponse:
                    return
                case .status400(let errors):
                    guard let error = errors.first else { fallthrough }
                    throw ErrorDisplayable(localizedDescription: error.field ?? "",
                                           localizedTitle: MKLocalizedString(error.translationKey, comment: ""),
                                           image: nil)
                default:
                    throw ErrorDisplayable.dataError
                }
            })
            .handleEvents(receiveOutput: { [weak self] _ in
                self?.updateClientNotesAndPreferences(for: clientID)
                self?.updateClientTimeline(for: clientID)
            })
            .mapToFutureViewModel { _ in }
        }
        return self.networking.preferencesControllerCreatePreference(recordTypeId: recordTypeID,
                                                                     clientId: clientID,
                                                                     validationOnly: nil,
                                                                     pageId: nil,
                                                                     acceptLanguage: self.currentAcceptLanguageHeaderValue,
                                                                     patchOrPostClient: ResourceFieldChange.createChanges(from: data.data))
        .tryMap({ responses in
            switch responses {
            case .status200, .status201, .noContentResponse:
                return
            case .status400(let errors):
                guard let error = errors.first else { fallthrough }
                throw ErrorDisplayable(localizedDescription: error.field ?? "",
                                       localizedTitle: MKLocalizedString(error.translationKey, comment: ""),
                                       image: nil)
            default:
                throw ErrorDisplayable.dataError
            }
        })
        .handleEvents(receiveOutput: { [weak self] _ in
            self?.updateClientNotesAndPreferences(for: clientID)
            self?.updateClientTimeline(for: clientID)
        })
        .mapToFutureViewModel { _ in }
    }
    
    func fetchNotesAndPreferences(clientID: String) -> AnyPublisher<Result<NotesAndPreferencesDisplayable, ErrorDisplayable>, Error> {
        let publisher = self.updateClientNotesAndPreferences(for: clientID)
        return publisher.mapToResultViewModel { try NotesAndPreferencesDisplayable(from: $0.get()) }
    }
    
    func fetchDynamicForm(recordTypeID: String, preferenceID: String?) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
        self.buildSchemaPublisher(recordTypeID: recordTypeID, preferenceID: preferenceID)
            .mapToResultViewModel { schema in
                return AnyFormWizardDisplayable(
                    structure: GenericForm.Structure(pages: schema.pages.map(GenericForm.Page.init),
                                                     rules: .create(schema: schema)),
                    data: AnyFormData(data: schema.formFieldsAsDynamicData)
                )
            }
    }
    
    private func buildSchemaPublisher(recordTypeID: String, preferenceID: String?) -> AnyPublisher<FormSchema, Error> {
        if let preferenceID {
            return self.networking.preferencesControllerGetFormSchemaByResourceId(recordTypeId: recordTypeID,
                                                                                  preferenceId: preferenceID,
                                                                                  acceptLanguage: self.currentAcceptLanguageHeaderValue)
            .unwrapDefaultSuccessResponse()
            .eraseToAnyPublisher()
        }
        return self.networking.preferencesControllerGetFormSchema(recordTypeId: recordTypeID,
                                                                  cRMFieldName: nil,
                                                                  searchValue: nil,
                                                                  acceptLanguage: self.currentAcceptLanguageHeaderValue)
        .unwrapDefaultSuccessResponse()
        .eraseToAnyPublisher()
    }
}

extension NotesAndPreferencesDisplayable {
    init(from preferences: ClientPreferences) {
        let tabs = preferences.tabs.map { tab in
            let sections = tab.sections.map { section in
                NotesAndPreferencesDisplayable.Section(from: section)
            }
            return Tab(id: tab.tabName,
                       title: MKLocalizedString(tab.tabName, comment: ""),
                       sections: sections)
        }
        self.init(tabs: tabs)
    }
}

extension NotesAndPreferencesDisplayable.Section {
    init(from section: ClientPreferencesTabSection) {
        self.init(id: section.recordTypeId,
                  title: section.title.map { MKLocalizedString($0, comment: "title of the section") },
                  subtitle: section.description.map { MKLocalizedString($0, comment: "description of the section") },
                  records: section.records.map(NotesAndPreferencesDisplayable.Record.init),
                  isCreatable: section.createable)
    }
}

extension NotesAndPreferencesDisplayable.Record {
    init(from record: ClientPreferencesTabSectionRecord) {
        self.init(id: record.recordId,
                  title: MKLocalizedString(record.title, comment: ""),
                  isEditable: record.editable,
                  values: record.values.map { MKTypedValue(from: $0).toString() })
    }
}
