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
}

extension NetworkAdapter: Client360DetailsAdapter {
    func fetchNotesAndPreferences(clientID: String) -> AnyPublisher<Result<NotesAndPreferencesDisplayable, ErrorDisplayable>, Error> {
        self.networking.preferencesControllerFindPreferencesOne(clientId: clientID)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { preferences in
                return NotesAndPreferencesDisplayable(from: preferences.data.result)
            }
    }
    
    func fetchDynamicForm(recordTypeID: String, preferenceID: String?) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
        self.networking.preferencesControllerGetFormSchemaByResourceId(recordTypeId: recordTypeID,
                                                                       preferenceId: preferenceID ?? "",
                                                                       acceptLanguage: nil)
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { schema in
            return AnyFormWizardDisplayable(
                structure: GenericForm.Structure(pages: schema.pages.map(GenericForm.Page.init),
                                                 rules: .create(schema: schema)),
                data: AnyFormData(data: schema.formFieldsAsDynamicData)
            )
        }
        
    }
}

extension NotesAndPreferencesDisplayable {
    init(from preferences: ClientPreferences) {
        let tabs = preferences.tabs.map { tab in
            let sections = tab.sections.map { section in
                let records = section.records.map {
                    return Record(id: $0.recordId, title: $0.title, values: $0.values.map { TypedField(from: $0).value.toString() })
                }
                return Section(id: section.recordTypeId, title: section.title ?? "", subtitle: section.description ?? "", records: records)
            }
            return Tab(id: UUID().uuidString, title: tab.tabName, sections: sections)
        }
        self.init(tabs: tabs)
    }
}
