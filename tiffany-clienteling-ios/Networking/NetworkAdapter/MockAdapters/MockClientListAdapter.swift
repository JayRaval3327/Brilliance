// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import SwiftUI
import StylableSwiftUI

struct MockClientListAdapter: ClientListAdapter {
    
    static var clientLists = [ClientListDisplayable]()
    
    func getDynamicClientListFormFields(listId: ListID?) -> AnyPublisher<Result<DynamicClientListFormDisplayable, ErrorDisplayable>, Error> {
        var data = AnyFormData(data: [:])
        if let listId, let clientList = Self.clientLists.first(where: { $0.id == listId }) {
            data.listName = clientList.listInfo.title
        }
        let form = DynamicClientListFormDisplayable(
            page: self.getFormPage(),
            data: data
        )
        return Just(.success(form))
            .delay(for: .milliseconds(10), scheduler: DispatchQueue.main)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
    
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
    
    func getClientLists() -> AnyPublisher<Result<ClientListSections, ErrorDisplayable>, Error> {
        let featuredLists: [ClientListDisplayable] = [
            createClassicFeaturedList(id: UUID().uuidString, cursor: nil, includeMembers: true),
            createClassicFeaturedList(id: UUID().uuidString, cursor: nil, includeMembers: true),
            createClassicFeaturedList(id: UUID().uuidString, cursor: nil, includeMembers: true),
            createClassicFeaturedList(id: UUID().uuidString, cursor: nil, includeMembers: true),
            createClassicFeaturedList(id: UUID().uuidString, cursor: nil, includeMembers: true)
        ]
        let personalLists: [ClientListDisplayable] = [
            createClassicPersonalList(cursor: nil),
            createClassicPersonalList(listID: UUID().uuidString, listName: "List \(UUID().uuidString.suffix(6))", cursor: nil, sortBy: nil),
            createClassicPersonalList(listID: UUID().uuidString, listName: "List \(UUID().uuidString.suffix(6))", cursor: nil, sortBy: nil),
            createClassicPersonalList(listID: UUID().uuidString, listName: "List \(UUID().uuidString.suffix(6))", cursor: nil, sortBy: nil),
            createClassicPersonalList(listID: UUID().uuidString, listName: "List \(UUID().uuidString.suffix(6))", cursor: nil, sortBy: nil),
            createClassicPersonalList(listID: UUID().uuidString, listName: "List \(UUID().uuidString.suffix(6))", cursor: nil, sortBy: nil)
        ]
        
        let storeLists: [ClientListDisplayable] = [
            self.createClassicFeaturedList(id: UUID().uuidString,
                                           cursor: nil,
                                           context: .dynamic,
                                           isEditable: true,
                                           includeMembers: true),
            self.createClassicFeaturedList(id: UUID().uuidString,
                                           cursor: nil,
                                           context: .dynamic,
                                           isEditable: true,
                                           includeMembers: true),
            self.createClassicFeaturedList(id: UUID().uuidString,
                                           cursor: nil,
                                           context: .dynamic,
                                           isEditable: true,
                                           includeMembers: true),
        ]
        
        let personal = ClientListSectionDisplayable(title: "Personal lists",
                                                    listTypeIdentifier: "identifier2",
                                                    clientLists: personalLists)
        let storeSection = ClientListSectionDisplayable(title: "Store lists",
                                                    actions: [.createStaticAndDynamicListsMenuAction()],
                                                    listTypeIdentifier: "identifier",
                                                    clientLists: storeLists)
        let store = ClientListSectionPresentable(clientListSectionDisplayable: storeSection, builder: .featured)

        let globalSection = ClientListSectionDisplayable(title: "Global Lists", listTypeIdentifier: "identifier3", clientLists: featuredLists)
        let global = ClientListSectionPresentable(clientListSectionDisplayable: globalSection, builder: .paged())
        Self.clientLists = personalLists + storeLists + featuredLists
        return Just(.success(ClientListSections(personal: personal,
                                                allSections: [global, store])))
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
}

extension MockClientListAdapter {

    private func createClassicFeaturedList(id: String? = nil,
                                           cursor: String?,
                                           context: ClientListFormContext = .static,
                                           tag: String = "featured",
                                           sortBy: SelectedSortValue? = nil,
                                           isEditable: Bool = false,
                                           includeMembers: Bool = true) -> ClientListDisplayable {
        let backgroundImage: ImageSource = {
            if let randomUrl = MockData.getMockAssets().randomElement() {
                return .url(randomUrl)
            }
            return .url(URL(string: "https://picsum.photos/200")!)
        }()
        var (members, newCursor) = ClientMemberDisplayable.fromClientsJSONExample(isFeatured: true, cursor: cursor, sortBy: sortBy)

        // Initial load, so we add the two examples at the top
        if cursor == nil {
            members = [ .defaultExample, .custom ] + members
        }
        return ClientListDisplayable(id: "classic-featured" + (id ?? ""),
                                     listInfo: ClientListDisplayable.ListInfo(title: "Classic featured",
                                                                              subtitle: nil,
                                                                              backgroundImage: backgroundImage,
                                                                              context: context,
                                                                              tag: tag,
                                                                              isEditable: isEditable),
                                     members: includeMembers ? members : nil,
                                     totalNumberOfClients: 68,
                                     sortItems: .alphabetic,
                                     selectedSortValue: sortBy,
                                     currentListCursor: newCursor)
    }
    
    private func createClassicPersonalList(listID: String? = nil,
                                           listName: String? = nil,
                                           tag: String = "mylist",
                                           cursor: String?,
                                           sortBy: SelectedSortValue? = nil) -> ClientListDisplayable {
        var (members, newCursor) = ClientMemberDisplayable.fromClientsJSONExample(isFeatured: false, cursor: cursor, sortBy: sortBy)

        // Initial load, so we add the two examples at the top
        if cursor == nil {
            members = [ .defaultExample, .custom ] + members
        }

        return ClientListDisplayable(id: "classic-personal" + (listID ?? ""),
                                     listInfo: ClientListDisplayable.ListInfo(title: listName ?? "Classic personal",
                                                                              subtitle: nil,
                                                                              backgroundImage: nil,
                                                                              tag: tag,
                                                                              isEditable: true),
                                     
                                     members: members,
                                     totalNumberOfClients: 68,
                                     sortItems: .alphabetic,
                                     selectedSortValue: sortBy,
                                     currentListCursor: newCursor)
    }

    private func getClientListMembers(listID: String, tabID: String?, sortBy: SelectedSortValue?, cursor: String?) -> ClientListDisplayable {
        let clientList = {
            if listID.contains("classic-featured") {
                return self.createClassicFeaturedList(id: listID, cursor: cursor, sortBy: sortBy)
            } else {
                return self.createClassicPersonalList(listID: listID, cursor: cursor, sortBy: sortBy)
            }
        }()
        
        if let savedClientList = Self.clientLists.first(where: { $0.id == listID }) {
            return ClientListDisplayable(id: listID,
                                         listInfo: savedClientList.listInfo,
                                         members: clientList.members,
                                         totalNumberOfClients: clientList.total,
                                         sortItems: clientList.sortItems,
                                         selectedSortValue: sortBy,
                                         summaryDisplayable: clientList.summaryDisplayable,
                                         currentListCursor: cursor)
        }
        return clientList
    }
    
    private func getFormPage() -> GenericForm.Page<AnyFormData> {
        GenericForm.Page(
            id: UUID().uuidString,
            sections: [
                GenericForm.Section(title: "General", fields: [
                    .text(id: "listName", title: "List Name", validator: .required,  keyPath: \AnyFormData.listName),
                    .toggle(id: "liveUpdated", title: "Live Updated", keyPath: \.liveUpdated)
                    
                ]),
                GenericForm.Section(title: "10K Segment", fields: [
                    .multiSelectionCloudFormField(id: "segment",
                                                  title: nil,
                                                  items: ["CY", "PY", "Potential"].map { SelectionListItem(id: $0, title: $0) },
                                                  keyPath: \.segments)
                ]),
                
                GenericForm.Section(title: "Transactional", fields: [
                    .toggle(id: "transactedWith", title: "Clients I transacted with", keyPath: \.transactedWith)
                ]),
                GenericForm.Section(title: "Contactable", fields: [
                    .singleSelectionCloudFormField(id: "contactable", title: nil, items: [
                        .init(id: "Yes", title: "Yes"),
                        .init(id: "no", title: "No")
                    ], keyPath: \.contactable),
                ]),
                GenericForm.Section(title: "Purchase History", fields: [
                    .date(id: "fromDate", title: "From Date", keyPath: \.fromDate),
                    .date(id: "toDate", title: "To Date", keyPath: \.fromDate),
                    .nestedSingleSelection(id: "department", title: "Department", items: [.init(id: "abc", title: "abc")], keyPath: \.department),
                    .text(id: "fromAmount", title: "From Amount ($)", placeHolder: "Enter amount", keyboardType: .numberPad, keyPath: \.fromAmount),
                    .text(id: "toAmount", title: "To Amount ($)", placeHolder: "Enter amount", keyboardType: .numberPad, keyPath: \.toAmount),
                ]),
                GenericForm.Section(title: "Special Dates", fields: [
                    .multiSelectionCloudFormField(id: "segment",
                                                  title: "Select one or more values",
                                                  items: ["Birhday",
                                                          "Anniversary",
                                                          "Spouce's Birthday",
                                                          "Daughter's Birthday",
                                                          "Son's Birthday",
                                                          "Mother's Birthday",
                                                          "Father's Birthday"].map { SelectionListItem(id: $0, title: $0) },
                                                  keyPath: \.segments),
                    .date(id: "fromDate", title: "From Date", placeholder: "Enter Date", keyPath: \.fromDate),
                    .date(id: "toDate", title: "To Date", placeholder: "Enter Date", keyPath: \.fromDate),
                ]),
                GenericForm.Section(title: "Merchandise Preference", fields: [
                    .nestedSingleSelection(id: "type", title: "Type", items: [.init(id: "abc", title: "abc")], keyPath: \.type),
                    .nestedSingleSelection(id: "subType", title: "Sub Type", items: [.init(id: "abc", title: "abc")], keyPath: \.subType)
                ]),
                GenericForm.Section(title: "Location", fields: [
                    .nestedSingleSelection(id: "country", title: "Country", items: [.init(id: "USA", title: "USA")], placeholder: "Select", keyPath: \.country),
                    .text(id: "city", title: "City", placeHolder: "Enter City", keyPath: \.city),
                ])
            ])
    }
    
}

extension ClientListDisplayable {
    var members: [ClientMemberDisplayable]? {
        switch mode {
        case .classic(let members, _, _):
            return members
        default:
            return nil
        }
    }
    
    var total: Int? {
        switch mode {
        case .classic(_, _, let total):
            return total
        default:
            return nil
        }
    }
}
