// 
//  NotesAndPreferencesViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import Combine
import Biodag
import MaisonKit
import SwiftUI

@MainActor
final class NotesAndPreferencesViewModel: ObservableObject {

    private let router: NotesAndPreferencesRouter
    private let clientId: String
    
    @Inject private var client360Adapter: Client360DetailsAdapter
    
    @Published private(set) var notesAndPreferences = ResultState<NotesAndPreferencesDisplayable, ErrorDisplayable>.waiting
    @Published private(set) var selectedTabId: String?
    
    private enum Labels {
        static let updateSuccessText = MKLocalizedString("client360.notes-and-preferences.update.success",
                                                         comment: "Text to show when the preference was updated successfully")
        static let deleteSuccessText = MKLocalizedString("client360.notes-and-preferences.delete.success",
                                                         comment: "Text to show when the preference was deleted successfully")
        static let createSuccessText = MKLocalizedString("client360.notes-and-preferences.create.success",
                                                         comment: "Text to show when the preference was created successfully")
        
        // Empty labels
        static let emptyDataAddButtonTitle = MKLocalizedString("client360.notes-and-preferences.empty.button.title",
                                                      comment: "text to show when preferences and notes are empty")
        static let emptyDataTitle = MKLocalizedString("client360.notes-and-preferences.empty.title",
                                                      comment: "text to show when preferences and notes are empty")
        static let emptyDataSubtitle = MKLocalizedString("client360.notes-and-preferences.empty.subtitle",
                                                         comment: "subtitle to show when preferences and notes are empty")
    }
    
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
        self.router.presentCreateNewEntry(recordTypeId: recordTypeId, clientID: self.clientId) { didSave in
            if didSave {
                ToastView.show(text: Labels.createSuccessText, style: .success)
            }
        }
    }
    
    func didTapEditPreference(recordTypeId: String, preferenceId: String) {
        self.router.presentEditNewEntry(recordTypeID: recordTypeId, clientID: self.clientId, preferenceID: preferenceId) { didSave in
            if didSave {
                ToastView.show(text: Labels.updateSuccessText, style: .success)
            }
        } onDelete: {
            ToastView.show(text: Labels.deleteSuccessText, style: .success)
        }
    }
 
    func isItemSelected(tabID: String) -> Bool {
        self.selectedTabId == tabID
    }
    
    func fetchItems() async {
        self.notesAndPreferences = .loading(self.notesAndPreferences.value)
        let stream = self.client360Adapter.fetchNotesAndPreferences(clientID: self.clientId)
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .values
        for await result in stream {
            withAnimation {
                self.notesAndPreferences = .fromResult(result: result)
            }
            if self.selectedTabId == nil {
                self.selectedTabId = result.value?.tabs.first?.id
            }
        }
    }
    
    func getEmptyPreferencesViewModel(for recordTypeId: String) -> AuxiliaryViewModel {
        return AuxiliaryViewModel.emptyDataModel(title: Labels.emptyDataTitle,
                                                 subtitle: Labels.emptyDataSubtitle,
                                                 buttonData: ButtonData(label: Labels.emptyDataAddButtonTitle,
                                                                        icon: "icon-add",
                                                                        action: { [weak self] in
            self?.didTapCreateNew(recordTypeId: recordTypeId)
        }))
    }
}
