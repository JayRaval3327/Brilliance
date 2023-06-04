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
    
    init(router: NotesAndPreferencesRouter, clientId: String) {
        self.router = router
        self.clientId = clientId
    }
    
    func didSelectTab(_ tabId: String) {
        self.selectedTabId = tabId
        print("selected tab:", tabId)
    }
    
    func didTapCreateNew(recordTypeId: String) {
        self.router.presentCreateNewEntry(recordTypeId: recordTypeId)
    }
    
    func getSelectedTab() -> NotesAndPreferencesDisplayable.Tab? {
        if let selectedTabId, let tabs = self.notesAndPreferences.value?.tabs {
            return tabs.first { $0.id == selectedTabId }
        }
        return nil
    }
    
    func isItemSelected(tabID: String) -> Bool {
        self.selectedTabId == tabID
    }
    
    func fetchItems() {
        self.notesAndPreferences = .found(NotesAndPreferencesDisplayable(tabs: [
            .init(id: UUID().uuidString, title: "Tab1", section: [
                .init(id: "123", title: "", subtitle: nil, records: [
                    .init(id: "asda", title: "Ring", values: [
                        "hello"
                    ])
                ])
            ]),
            .init(id: UUID().uuidString, title: "Tab2", section: []),
            .init(id: UUID().uuidString, title: "Tab3", section: []),
            .init(id: UUID().uuidString, title: "Tab4", section: [])
        ]))
        self.selectedTabId = self.notesAndPreferences.value?.tabs.first?.id
    }
}
