//
//  NotesAndPreferencesDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 02/06/2023.
//

import Foundation

struct NotesAndPreferencesDisplayable {

    struct Record: Identifiable {
        let id: String
        let title: String
        let isEditable: Bool
        let values: [String]
    }
    
    struct Section: Identifiable {
        let id: String
        let title: String?
        let subtitle: String?
        let records: [Record]
        let isCreatable: Bool
    }
    
    struct Tab: Identifiable {
        let id: String
        let title: String
        let sections: [Section]
    }
    
    let tabs: [Tab]
}

extension NotesAndPreferencesDisplayable {
    static var loadingStateDisplayable: Self {
        return NotesAndPreferencesDisplayable(tabs: [
            Tab(id: "1", title: "loading Content", sections: [
                Section(id: "1",
                        title: "loading Content",
                        subtitle: "loading Content",
                        records: [
                            Record(id: "loading Content1", title: "loading Content", isEditable: true, values: ["loading Content"]),
                            Record(id: "loading Content2", title: "loading Content", isEditable: true, values: ["loading Content"]),
                            Record(id: "loading Content3", title: "loading Content", isEditable: true, values: ["loading Content"]),
                            Record(id: "loading Content4", title: "loading Content", isEditable: true, values: ["loading Content"])
                        ],
                        isCreatable: true),
                Section(id: "2",
                        title: "loading Content",
                        subtitle: "loading Content",
                        records: [
                            Record(id: "loading Content1", title: "loading Content", isEditable: true, values: ["loading Content"]),
                            Record(id: "loading Content2", title: "loading Content", isEditable: true, values: ["loading Content"]),
                            Record(id: "loading Content3", title: "loading Content", isEditable: true, values: ["loading Content"]),
                            Record(id: "loading Content4", title: "loading Content", isEditable: true, values: ["loading Content"])
                        ],
                        isCreatable: true)
            ]),
            Tab(id: "2", title: "loading tab", sections: []),
            Tab(id: "3", title: "loading tab", sections: []),
            Tab(id: "4", title: "loading tab", sections: [])
        ])
    }
}
