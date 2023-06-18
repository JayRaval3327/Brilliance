// 
//  NotesAndPreferencesViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import Combine
import Biodag
import MaisonKit

@MainActor
final class NotesAndPreferencesViewModel: ObservableObject {

    private let router: NotesAndPreferencesRouter
    private let clientId: String
    
    @Inject private var client360Adapter: Client360DetailsAdapter
    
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
        self.router.presentCreateNewEntry(recordTypeId: recordTypeId, clientID: self.clientId) { print($0) }
    }
    
    func didTapEditPreference(recordTypeId: String, preferenceId: String) {
        self.router.presentEditNewEntry(recordTypeId: recordTypeId, clientID: self.clientId, referenceId: preferenceId) { didSave in
            if didSave {
                ToastView.show(text: "Added a new preference", style: .success)
            }
        }
    }
 
    func isItemSelected(tabID: String) -> Bool {
        self.selectedTabId == tabID
    }
    
    func fetchItems() async {
        self.notesAndPreferences = .loading(self.notesAndPreferences.value)
        if PreviewManager.isRunningPreviews {
            self.notesAndPreferences = .found(NotesAndPreferencesDisplayable(tabs: [
                .init(id: "asdsa", title: "sdgfdgf", sections: [
                    .init(id: "Asdas", title: nil, subtitle: "", records: [])
                ])
            ]))
            self.selectedTabId = "asdsa"
            return
        }
        let stream = self.client360Adapter.fetchNotesAndPreferences(clientID: self.clientId)
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .values
        for await result in stream {
            self.notesAndPreferences = .fromResult(result: result)
            if self.selectedTabId == nil {
                self.selectedTabId = result.value?.tabs.first?.id
            }
        }
    }
    
}
