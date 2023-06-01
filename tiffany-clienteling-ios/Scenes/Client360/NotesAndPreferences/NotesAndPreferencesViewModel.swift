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
    
    @Published var items = [NotesAndPreferencesTabItem]()
    @Published private(set) var selectedItem: NotesAndPreferencesTabItem?
    
    init(router: NotesAndPreferencesRouter, clientId: String) {
        self.router = router
        self.clientId = clientId
        self.items = [
            .init(id: UUID().uuidString, title: "Hello1"),
            .init(id: UUID().uuidString, title: "Hello2"),
            .init(id: UUID().uuidString, title: "Hello3")
        ]
        self.selectedItem = self.items.first
    }
    
    func didSelectItem(item: NotesAndPreferencesTabItem) {
        self.selectedItem = item
    }
}
