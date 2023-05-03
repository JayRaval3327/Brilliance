// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import SwiftUI
import StylableSwiftUI

struct MockClientListAdapter: ClientListAdapter {
    func getAllClientListMembers(listID: String) -> AnyPublisher<Result<[ClientMemberDisplayable], MaisonKit.ErrorDisplayable>, Error> {
        return Just(.success(ClientMemberDisplayable.fromClientsJSONExample(isFeatured: false, cursor: nil, sortBy: nil, fetchAll: true).0))
            .setFailureType(to: Error.self)
            .delay(for: 1.5, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
    
    func upsertClientList(listId: String?, listName: String, listMemberIds: [String]) -> ClientListDisplayableResultPublisher {
        return Just(.success(self.createClassicPersonalList(listID: listId ?? UUID().uuidString, listName: listName, cursor: nil)))
            .setFailureType(to: Error.self)
            .delay(for: 0.2, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
    
    func getClientListMembers(listID: String, tabID: String?, sortBy: SelectedSortValue?, cursor: String?) -> ClientListDisplayableResultPublisher {
        return Just(.success(self.getClientListMembers(listID: listID, tabID: tabID, sortBy: sortBy, cursor: cursor)))
            .setFailureType(to: Error.self)
            .delay(for: 2.5, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
    
    func getClientLists() -> AnyPublisher<Result<ClientListSection, ErrorDisplayable>, Error> {
        let featuredLists: [ClientListDisplayable] = [
            createClassicFeaturedList(cursor: nil, includeMembers: false), createTabbedFeaturedList(cursor: nil, includeMembers: false)
        ]
        let personalLists: [ClientListDisplayable] = [
            createClassicPersonalList(cursor: nil, includeMembers: false), createTabbedPersonalList(cursor: nil, includeMembers: false),
            createClassicPersonalList(listID: UUID().uuidString, listName: "List \(UUID().uuidString.suffix(6))", cursor: nil, sortBy: nil, includeMembers: false),
            createClassicPersonalList(listID: UUID().uuidString, listName: "List \(UUID().uuidString.suffix(6))", cursor: nil, sortBy: nil, includeMembers: false),
            createClassicPersonalList(listID: UUID().uuidString, listName: "List \(UUID().uuidString.suffix(6))", cursor: nil, sortBy: nil, includeMembers: false),
            createClassicPersonalList(listID: UUID().uuidString, listName: "List \(UUID().uuidString.suffix(6))", cursor: nil, sortBy: nil, includeMembers: false),
            createClassicPersonalList(listID: UUID().uuidString, listName: "List \(UUID().uuidString.suffix(6))", cursor: nil, sortBy: nil, includeMembers: false)
        ]
        return Just(.success(ClientListSection(featured: ClientListSectionDisplayable(title: "Featured lists",
                                                                                      listTypeIdentifier: "identifier",
                                                                                      clientLists: featuredLists),
                                               personal: ClientListSectionDisplayable(title: "Personal lists",
                                                                                      listTypeIdentifier: "identifier2",
                                                                                      clientLists: personalLists))))
        .setFailureType(to: Error.self)
        .delay(for: 0.2, scheduler: DispatchQueue.main)
        .eraseToAnyPublisher()
    }
    
    func deleteClientList(listId: String) -> VoidResultPublisher {
        return Just(.success(()))
            .setFailureType(to: Error.self)
            .delay(for: 0.2, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
    
    func deleteClientListMember(memberId: String) -> VoidResultPublisher {
        return Just(.success(()))
            .setFailureType(to: Error.self)
            .delay(for: 0.2, scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
    
//    func getClientListCreateFields() -> AnyPublisher<Result<CreateClientListFormDisplayable, ErrorDisplayable>, Error> {
//        let criteriaForm: [FormSection<ClientListFormData>] = [
//            FormSection(title: "General",
//                        fields: [
//                            .bestFitMultipleSelection(title: "Segment", items: [SelectionListItem(id: UUID().uuidString, title: "VIP")], keyPath: \.additionalData[dynamicMember: "segments"]),
//                            .toggle(title: "Is Contactable", keyPath: \.additionalData[dynamicMember: "contactable"])
//                        ])
//        ]
//        return Just(.success(CreateClientListFormDisplayable(criteriaForm: criteriaForm, data: ClientListFormData(listName: "Some Name"))))
//            .setFailureType(to: Error.self)
//            .delay(for: .seconds(1), scheduler: DispatchQueue.main)
//            .eraseToAnyPublisher()
//    }
}

extension MockClientListAdapter {

    private var subtitle: String {
        return """
Ed ut perspiciatis, unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam eaque ipsa,
quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt, explicabo.
"""
    }

    private func createClassicFeaturedList(cursor: String?, sortBy: SelectedSortValue? = nil, includeMembers: Bool = true) -> ClientListDisplayable {
        let backgroundImage = ImageSource.url(URL(string: "https://source.unsplash.com/random")!)
        var (members, newCursor) = ClientMemberDisplayable.fromClientsJSONExample(isFeatured: true, cursor: cursor, sortBy: sortBy)

        // Initial load, so we add the two examples at the top
        if cursor == nil {
            members = [ .defaultExample, .custom ] + members
        }

        return ClientListDisplayable(id: "classic-featured",
                                     listInfo: ClientListDisplayable.ListInfo(title: "Classic featured",
                                                                              subtitle: subtitle,
                                                                              backgroundImage: backgroundImage,
                                                                              tag: nil),
                                     members: includeMembers ? members : nil,
                                     totalNumberOfClients: 68,
                                     sortItems: .alphabetic,
                                     selectedSortValue: sortBy,
                                     currentListCursor: newCursor)
    }

    private func createTabbedFeaturedList(cursor: String?, sortBy: SelectedSortValue? = nil, includeMembers: Bool = true) -> ClientListDisplayable {
        let backgroundImage = ImageSource.url(URL(string: "https://source.unsplash.com/random")!)
        var (members, newCursor) = ClientMemberDisplayable.fromClientsJSONExample(isFeatured: true, cursor: cursor, sortBy: sortBy)

        // Initial load, so we add the two examples at the top
        if cursor == nil {
            members = [ .defaultExample, .custom ] + members
        }

        return ClientListDisplayable(id: "tabbed-featured",
                                     listInfo: ClientListDisplayable.ListInfo(title: "Tabbed featured",
                                                                              subtitle: subtitle,
                                                                              backgroundImage: backgroundImage,
                                                                              tag: nil),
                                     tabs: includeMembers ? .tabsDisplayable(members: members, newCursor: newCursor) : nil,
                                     sortItems: .alphabetic,
                                     selectedSortValue: sortBy)
    }

    private func createClassicPersonalList(listID: String? = nil,
                                           listName: String? = nil,
                                           cursor: String?,
                                           sortBy: SelectedSortValue? = nil,
                                           includeMembers: Bool = true) -> ClientListDisplayable {
        var (members, newCursor) = ClientMemberDisplayable.fromClientsJSONExample(isFeatured: false, cursor: cursor, sortBy: sortBy)

        // Initial load, so we add the two examples at the top
        if cursor == nil {
            members = [ .defaultExample, .custom ] + members
        }

        return ClientListDisplayable(id: listID ?? "classic-personal",
                                     listInfo: ClientListDisplayable.ListInfo(title: listName ?? "Classic personal",
                                                                              subtitle: nil,
                                                                              backgroundImage: nil,
                                                                              tag: nil,
                                                                              isEditable: true),
                                     members: includeMembers ? members : nil,
                                     totalNumberOfClients: 68,
                                     sortItems: .alphabetic,
                                     selectedSortValue: sortBy,
                                     currentListCursor: newCursor)
    }

    private func createTabbedPersonalList(cursor: String?, sortBy: SelectedSortValue? = nil, includeMembers: Bool = true) -> ClientListDisplayable {
        var (members, newCursor) = ClientMemberDisplayable.fromClientsJSONExample(isFeatured: false, cursor: cursor, sortBy: sortBy)

        // Initial load, so we add the two examples at the top
        if cursor == nil {
            members = [ .defaultExample, .custom ] + members
        }

        return ClientListDisplayable(id: "tabbed-personal",
                                     listInfo: ClientListDisplayable.ListInfo(title: "Tabbed personal",
                                                                              subtitle: nil,
                                                                              backgroundImage: nil,
                                                                              tag: nil,
                                                                              isEditable: true),
                                     tabs: includeMembers ? .tabsDisplayable(members: members, newCursor: newCursor) : nil,
                                     sortItems: .alphabetic,
                                     selectedSortValue: sortBy)
    }

    private func getClientListMembers(listID: String, tabID: String?, sortBy: SelectedSortValue?, cursor: String?) -> ClientListDisplayable {
        switch listID {
        case "classic-featured":
            return self.createClassicFeaturedList(cursor: cursor, sortBy: sortBy)
        case "tabbed-featured":
            return self.createTabbedFeaturedList(cursor: cursor, sortBy: sortBy)
        case "classic-personal":
            return createClassicPersonalList(cursor: cursor, sortBy: sortBy)
        default: // "tabbed-personal"
            return createTabbedPersonalList(cursor: cursor, sortBy: sortBy)
        }
    }
}

private extension Array where Element == ClientMemberListTab {
    static func tabsDisplayable(members: [ClientMemberDisplayable], newCursor: String?) -> Self {
        return [
            ClientMemberListTab(id: "tab-1",
                                name: "To contact",
                                members: members,
                                currentTabCursor: newCursor,
                                totalNumberOfClients: 68),
            ClientMemberListTab(id: "tab-2",
                                name: "Contacted",
                                members: [ .defaultExample, .custom],
                                currentTabCursor: nil,
                                totalNumberOfClients: 2)
        ]
    }
}
