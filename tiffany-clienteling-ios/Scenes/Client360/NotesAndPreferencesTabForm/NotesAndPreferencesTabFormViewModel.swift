// 
//  NotesAndPreferencesTabFormViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import Combine
import MaisonKit
import Biodag

final class NotesAndPreferencesTabFormViewModel: GenericForm.ViewModel<AnyFormData> {
    
    @Inject private var adapter: Client360DetailsAdapter
    private let recordTypeId: String
    private let preferenceId: String?
    
    init(router: GenericFormRouter, recordTypeId: String, preferenceId: String? = nil) {
        self.recordTypeId = recordTypeId
        self.preferenceId = preferenceId
        super.init(page: GenericForm.Page(id: recordTypeId, sections: []),
                   data: CurrentValueSubject(AnyFormData(data: [:])),
                   router: router)
    }
    
    @MainActor
    func fetchDynamicForm() async {
        let stream = self.adapter.fetchDynamicForm(recordTypeID: self.recordTypeId, preferenceID: self.preferenceId)
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .values
        for await result in stream {
            switch result {
            case .success(let displayable):
                if let page = displayable.structure.pages.first {
                    self.page = .found(page)
                }
                self.data.value = displayable.data
                self.rules = displayable.structure.rules
            case .failure(let error):
                self.page = .failed(error)
            }
        }
    }
}
