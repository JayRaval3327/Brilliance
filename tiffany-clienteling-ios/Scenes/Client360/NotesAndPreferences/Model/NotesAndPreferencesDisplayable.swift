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
        let values: [String]
    }
    
    struct Section: Identifiable {
        let id: String
        let title: String?
        let subtitle: String?
        let records: [Record]
    }
    
    struct Tab: Identifiable {
        let id: String
        let title: String
        let sections: [Section]
    }
    
    let tabs: [Tab]
}

extension NotesAndPreferencesDisplayable {
    static var loading: Self {
        NotesAndPreferencesDisplayable(tabs: [
            .init(id: "loading Content", title: "loading Content", sections: [
                .init(id: "asdas", title: "asdsdgfdfg", subtitle: "SAdasdfsd", records: [
                    .init(id: "ASdas", title: "Asdsdf", values: ["loading"])
                ])
            ])
        ])
    }
}
