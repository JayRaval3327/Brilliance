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
    
    private let recordTypeId: String
    private let preferenceId: String?
    @Inject private var adapter: Client360Adapter
    
    init(router: GenericFormRouter, recordTypeId: String, preferenceId: String? = nil) {
        self.recordTypeId = recordTypeId
        self.preferenceId = preferenceId
        super.init(page: GenericForm.Page(id: recordTypeId, sections: []),
                   data: CurrentValueSubject(AnyFormData(data: [:])),
                   router: router)
    }
}
