// 
//  NotesAndPreferencesViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import Combine
import MaisonKit

final class NotesAndPreferencesViewModel: ObservableObject {

    private let router: NotesAndPreferencesRouter
    private let clientId: String
        
    @Published private(set) var notesAndPreferences = ResultState<NotesAndPreferencesDisplayable, ErrorDisplayable>.waiting
    @Published private(set) var selectedTabId: String?
    
    var selectedTab: NotesAndPreferencesDisplayable.Tab? {
        if let selectedTabId, let tabs = self.notesAndPreferences.value?.tabs {
            return tabs.first { $0.id == selectedTabId }
        }
        return nil
    }
    
    init(router: NotesAndPreferencesRouter, clientId: String) {
        self.router = router
        self.clientId = clientId
    }
    
    func didSelectTab(_ tabId: String) {
        self.selectedTabId = tabId
    }
    
    func didTapCreateNew(recordTypeId: String) {
        self.router.presentCreateNewEntry(recordTypeId: recordTypeId)
    }
    
    func didTapEditPreference(recordTypeId: String, preferenceId: String) {
        self.router.presentEditNewEntry(recordTypeId: recordTypeId, referenceId: preferenceId)
    }
 
    func isItemSelected(tabID: String) -> Bool {
        self.selectedTabId == tabID
    }
    
    func fetchItems() {
        self.notesAndPreferences = .found(NotesAndPreferencesDisplayable(tabs: [
            .init(id: UUID().uuidString, title: "Tab1", sections: [
                .init(id: "123", title: "Special Dates", subtitle: "The dates that are important to your special client", records: [
                    .init(id: "asda", title: "Birthday", values: [
                        "Jan 26, 1884"
                    ]),
                    .init(id: "124", title: "Other", values: [
                        "Jan 26, 1884",
                        "Cousins Birthday"
                    ])
                ])
            ]),
            .init(id: UUID().uuidString, title: "Tab2", sections: []),
            .init(id: UUID().uuidString, title: "Tab3", sections: []),
            .init(id: UUID().uuidString, title: "Tab4", sections: [])
        ]))
        self.selectedTabId = self.notesAndPreferences.value?.tabs.first?.id
    }
}
