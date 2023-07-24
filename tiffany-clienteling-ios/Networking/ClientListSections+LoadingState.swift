//
//  ClientListSections+LoadingState.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 19/06/2023.
//

import Foundation
import MaisonKit

extension ClientListSections {
    static let loadingStateDisplayable: ClientListSections = {
        let hqSection = ClientListSectionDisplayable(title: "Featured lists",
                                              listTypeIdentifier: "identifier",
                                              clientLists: (0...5).map { _ in
            return ClientListDisplayable.featuredListLoadingStateDisplayable
        })
        let hq = ClientListSectionPresentable(clientListSectionDisplayable: hqSection, builder: .paged())
        
        let manager = ClientListSectionDisplayable(title: "Manager lists",
                                                   actions: [.createStaticListsAction()],
                                                   listTypeIdentifier: "identifier1",
                                                   clientLists: (0...5).map { _ in
           return ClientListDisplayable.featuredListLoadingStateDisplayable
       })
        
        let personal = ClientListSectionDisplayable(title: "Personal lists",
                                                    listTypeIdentifier: "identifier2",
                                                    clientLists: (0...5).map { _ in
            return ClientListDisplayable.personalListLoadingStateDisplayable
        })
        return ClientListSections(personal: personal, allSections: [hq, ClientListSectionPresentable(clientListSectionDisplayable: manager, builder: .featured)])
    }()
}

extension ClientListDisplayable {
    static var featuredListLoadingStateDisplayable: ClientListDisplayable {
        return ClientListDisplayable(id: UUID().uuidString,
                                     listInfo: ClientListDisplayable.ListInfo(title: "Some list title",
                                                                              header: nil,
                                                                              subtitle: nil,
                                                                              backgroundImage: .url(URL(string: "https://www.example.com")!),
                                                                              variant: nil),
                                     members: nil,
                                     totalNumberOfClients: 300)
    }

    static var personalListLoadingStateDisplayable: ClientListDisplayable {
        return ClientListDisplayable(id: UUID().uuidString,
                                     listInfo: ClientListDisplayable.ListInfo(title: "Some list title",
                                                                              header: nil,
                                                                              subtitle: nil,
                                                                              backgroundImage: nil,
                                                                              variant: nil),
                                     members: nil,
                                     totalNumberOfClients: 300)
    }
}
