// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit
import MaisonKitUI

extension NetworkAdapter: ClientListAdapter {
    
    func upsertClientList(listId: String?, listName: String, listMemberIds: [String]) -> MaisonKit.ClientListDisplayableResultPublisher {
        Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }
    
    func upsertClientList(listId: String?, sectionID: String?, context: ClientListCreationContext) -> ClientListDisplayableResultPublisher {
        let createListInterface = {
            let listLevel = sectionID.map { ListLevel(rawValue: $0)! } ?? .personal
            switch context {
            case .static(let listName, let listMembersIds):
                return CreateClientList(listlevel: listLevel,
                                        memberIds: listMembersIds,
                                        name: listName)
            case .dynamic(let data):
                let listName: String = data.listName
                var data = data.data
                data.removeValue(forKey: "listName")
                return CreateClientList(criteria: ResourceFieldChange.createChanges(from: data),
                                        listlevel: listLevel,
                                        name: listName)
            }
        }()
        return self.upsertClientList(listId: listId, createListInterface: createListInterface)
    }
    
    func upsertClientList(listId: String?, createListInterface: CreateClientList) -> ClientListDisplayableResultPublisher {
        if let listId = listId {
            return self.networking.clientListsControllerPut(listId: listId, body: createListInterface)
                .flatMap { [networking] _ in
                    // Refresh the whole list
                    return networking.clientListsControllerFindOne(listId: listId,
                                                                   pageSize: nil,
                                                                   cursor: nil,
                                                                   sort: nil,
                                                                   viewType: nil,
                                                                   tabId: nil,
                                                                   pageIndex: nil)
                }
                .unwrapDefaultSuccessResponse()
                .mapToResultViewModel { list in
                    return ClientListDisplayable(list.data.result)
                }
            }

        return self.networking.clientListsControllerCreate(body: createListInterface)
            .unwrapDefaultSuccessResponse()
            .flatMap { [networking] list in
                return networking.clientListsControllerFindOne(listId: list.data.result.id,
                                                               pageSize: nil,
                                                               cursor: nil,
                                                               sort: nil,
                                                               viewType: nil,
                                                               tabId: nil,
                                                               pageIndex: nil)
                .unwrapDefaultSuccessResponse()
            }
            .mapToResultViewModel { list in
                return ClientListDisplayable(list.data.result)
            }
    }

    func getClientListMembers(listID: String, tabID: String?, sortBy: SelectedSortValue?, cursor: String?) -> ClientListDisplayableResultPublisher {
        let apiSort: SortKeyValue? = sortBy.map { return SortKeyValue(string: $0) }
        return self.networking.clientListsControllerFindOne(listId: listID,
                                                            pageSize: 200,
                                                            cursor: cursor,
                                                            sort: apiSort,
                                                            viewType: nil,
                                                            tabId: tabID,
                                                            pageIndex: nil)
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { client in
            return ClientListDisplayable(client.data.result)
        }
    }

    func getAllClientListMembers(listID: String) -> AnyPublisher<Result<[ClientMemberDisplayable], ErrorDisplayable>, Error> {
        // TODO: Create a better way to fetch all clients in a list
        return self.networking.clientListsControllerFindOne(listId: listID,
                                                            pageSize: 500,
                                                            cursor: nil,
                                                            sort: nil,
                                                            viewType: nil,
                                                            tabId: nil,
                                                            pageIndex: nil)
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { client in
            return client.data.result.items.members?.map { ClientMemberDisplayable(from: $0 )} ?? []
        }
    }

    func getClientLists() -> AnyPublisher<Result<ClientListSections, ErrorDisplayable>, Error> {
        self.networking.clientListsControllerFindAll()
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { client in
                return ClientListSections(from: client.data.result)
        }
    }

    func deleteClientList(listId: String) -> VoidResultPublisher {
        self.networking.clientListsControllerDelete(listId: listId)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { _ in }
    }

    func deleteClientListMember(memberId: String) -> VoidResultPublisher {
        self.networking.clientListsMembersControllerDelete(memberId: memberId)
            .unwrapDefaultSuccessResponse()
            .mapToResultViewModel { _ in }
    }
    
    func getDynamicClientListFormFields(listId: ListID?) -> AnyPublisher<Result<DynamicClientListFormDisplayable, ErrorDisplayable>, Error> {
        let request = {
            if let listId {
                return networking.clientListsControllerGetFormClientlist(clientlistId: listId)
                    .unwrapDefaultSuccessResponse()
                    .eraseToAnyPublisher()
            }

            return updateClientListFormSchema(for: MaisonKitUser.currentLoggedInUser?.id ?? "")
                .tryMap { result in
                    switch result {
                    case .success(let success):
                        return success
                    case .failure(let failure):
                        throw failure
                    }
                }
                .eraseToAnyPublisher()
                
        }()
        
        return request.mapToResultViewModel { DynamicClientListFormDisplayable(response: $0) }
    }
}

// MARK: - Client List Form
extension DynamicClientListFormDisplayable {
    init(response: ClientListsFormsJSendSuccess) {
        let sections = response.result
        self.init(
            page: GenericForm.Page(id: "dynamic", sections: [Self.clientListNameSection] + sections.map(GenericForm.Section.init)),
            rules: .create(sections: sections),
            data: AnyFormData(data: sections.formFieldAsDynamicData)
        )
    }
    
    static var clientListNameSection: GenericForm.Section<AnyFormData> {
        GenericForm.Section(title: "General", fields: [
        .text(id: Constants.listNameKey,
              title: Labels.listNameFieldTitle,
              placeHolder: Labels.listNamePlaceholder,
              validator: .required,
              keyPath: \AnyFormData.listName)
        ])
    }
    private enum Labels {
        static let listNameFieldTitle = MKLocalizedString("list.form-field.list-name.title", comment: "Title for the name field in the form")
        static let listNamePlaceholder = MKLocalizedString("list.form-field.list-name.placeholder", comment: "Placeholder for title for creating a new list")
        static let selectedClientsFieldTitle = MKLocalizedString("list.form-field.selected-clients.title", comment: "Title for the selected clients field in the form")
    }
    private enum Constants {
        static let listNameKey = "listName"
    }
}

extension Array where Element == FormSchemaSection {
    var formFieldAsDynamicData: [String: Any] {
        return FormSchema(pages: [FormSchemaPage(pageId: 0, sections: self)]).formFieldsAsDynamicData
    }
}

// MARK: - Client List
extension ClientMemberDisplayable {
    init(from iClientListMember: ClientListMember) {
        let memberId = iClientListMember.clientListMemberId
        let clientId = iClientListMember.clientId
        let client = MemberRowDisplayable(id: clientId, from: iClientListMember)
        self.init(listMemberID: memberId ?? clientId, client: client, quickActions: [
            .outreachMenuAction(clientId: clientId)
        ])
    }
}

extension ClientListSections {
    init(from result: ClientListsResult) {
        let clientListSections = result.clientLists.filter { $0.listLevel != .personal}.map { section in
            let clientListSection = ClientListSectionDisplayable(title: section.listLevel.rawValue,
                                                                 actions: section.isEditable ? [.createStaticAndDynamicListsMenuAction()] : [],
                                                                 listTypeIdentifier: section.listLevel.rawValue,
                                                                 clientLists: section.clientLists.map {
                ClientListDisplayable($0, isEditable: section.isEditable)
            })
            return ClientListSectionPresentable(clientListSectionDisplayable: clientListSection,
                                                builder: section.listLevel == .hq ? .paged() : .featured)
        }
        let personalLists = result.clientLists.first { $0.listLevel == .personal }?.clientLists.map { list in
            ClientListDisplayable(list, isEditable: true)
        } ?? []
        self.init(
            personal: ClientListSectionDisplayable(title: "My Lists",
                                                   listTypeIdentifier: "personal",
                                                   clientLists: personalLists),
            allSections: clientListSections
        )
    }
}

protocol ClientListDisplayableInitializable {
    var id: String { get }
    var title: String { get }
    var subtitle: String? { get }
    var heroImageURL: URL? { get }
    var tag: String? { get }
    var isEditable: Bool { get }
}

extension PersonalList: ClientListDisplayableInitializable {
    var heroImageURL: URL? {
        return nil
    }

    var tag: String? {
        return nil
    }

    var isEditable: Bool {
        return true
    }
}

extension FeaturedList: ClientListDisplayableInitializable {
    var heroImageURL: URL? {
        return self.imageURL
    }

    var tag: String? {
        return nil
    }

    var isEditable: Bool {
        return false
    }
}

extension ClientListDisplayable {
    init(
        _ result: ClientListJSendSuccessClientListJSendSuccessPluginResponseClientListJSendSuccessPluginResponseCommonQueryResult,
        listType: ListType? = nil
    ) {
        let iClientList = result.items
        let id = iClientList.id
        let title = iClientList.header.title
        let subtitle = iClientList.header.description
        let imageURL = iClientList.header.imageURL
        let listType = listType ?? iClientList.header.listType
        let isEditable = [.manager, .personal].contains(iClientList.header.listLevel)
        let backgroundImage = imageURL.map { ImageSource.url($0) } ?? .url(URL(string: "https://i.postimg.cc/K8ptqnTn/Rectangle-21.png")!)
        let listInfo = ListInfo(title: title,
                                subtitle: subtitle,
                                backgroundImage: iClientList.listLevel == .personal ? nil : backgroundImage,
                                context: listType == ._static ? .static : .dynamic,
                                variant:  iClientList.listLevel == .personal ? "mylist" : "featured",
                                isEditable: isEditable)
        let sortItems: [SortItem]? = result.sort.map { $0.availableSorts.reduce(into: []) {
            $0.append(.init(from: $1, order: .asc))
            $0.append(.init(from: $1, order: .desc))
        }}
        let selectedSortValue = result.sort.map { SelectedSortValue(from: $0.selectedSort.key,
                                                                    order: $0.selectedSort.order) }
        if let tabs = result.items.tabs {
            let tabs = tabs.map { ClientMemberListTab(id: $0.id,
                                                      name: MKLocalizedString($0.title, comment: "The title of the list tab"),
                                                      members: $0.members.map { ClientMemberDisplayable(from: $0) },
                                                      currentTabCursor: $0.nextCursor,
                                                      totalNumberOfClients: $0.totalMembers ?? $0.members.count) }
            self.init(id: id,
                      listInfo: listInfo,
                      tabs: tabs,
                      sortItems: sortItems,
                      selectedSortValue: selectedSortValue)
        } else {
            let members = iClientList.members?.map(ClientMemberDisplayable.init) ?? []
            self.init(id: id,
                      listInfo: listInfo,
                      members: members,
                      totalNumberOfClients: iClientList.totalMembers ?? members.count,
                      sortItems: sortItems,
                      selectedSortValue: selectedSortValue,
                      currentListCursor: iClientList.nextCursor)
        }
    }
}
extension ClientListDisplayable {
    init(_ list: ClientListDisplayableInitializable, listType: ListType, totalMembers: Int?) {
        let info = ListInfo(title: list.title,
                            subtitle: list.subtitle,
                            backgroundImage: list.heroImageURL.map { .url($0) },
                            variant: listType == .personal ? "mylist" : "featured",
                            isEditable: list.isEditable)
        self.init(id: list.id, listInfo: info, totalNumberOfClients: totalMembers)
    }
}

extension ClientListDisplayable {
    init(_ clientList: ClientList, isEditable: Bool, listType: ListType? = nil) {
        let id = clientList.id
        let title = clientList.header.title
        let subtitle = clientList.header.description
        let imageURL = clientList.header.imageURL
        let backgroundImage = clientList.header.imageURL.map { ImageSource.url($0) } ?? .url(URL(string: "https://i.postimg.cc/K8ptqnTn/Rectangle-21.png")!)
        let listInfo = ListInfo(title: title,
                                subtitle: subtitle,
                                backgroundImage: clientList.listLevel == .personal ? nil : backgroundImage,
                                context: listType == ._static ? .static : .dynamic,
                                variant: clientList.listLevel == .personal ? "mylist" : "featured",
                                isEditable: isEditable)
        if let tabs = clientList.tabs {
            let tabs = tabs.map { ClientMemberListTab(id: $0.id,
                                                      name: MKLocalizedString($0.title, comment: "The title of the list tab"),
                                                      members: $0.members.map { ClientMemberDisplayable(from: $0) },
                                                      currentTabCursor: $0.nextCursor,
                                                      totalNumberOfClients: $0.totalMembers ?? $0.members.count) }
            self.init(id: id,
                      listInfo: listInfo,
                      tabs: tabs,
                      sortItems: nil,
                      selectedSortValue: nil)
        } else {
            let members = clientList.members?.map(ClientMemberDisplayable.init)
            self.init(id: id,
                      listInfo: listInfo,
                      members: members,
                      totalNumberOfClients: members?.count,
                      sortItems: nil,
                      selectedSortValue: nil,
                      currentListCursor: nil)
        }
    }
}

private extension SortKeyValue {
    init(string: String) {
        let parts = string.split(separator: "_")
        let key = parts.first.map { String($0) }
        let order: SortDirection? = parts.last.map { $0 == "asc" ? .asc : .desc}
        self.init(key: key, order: order)
    }
}

private extension SortItem {
     private enum Labels {
         static let ascendingTitle =  MKLocalizedString("sort.ascending.title", comment: "Sort ascending title")
         static let descendingTitle =  MKLocalizedString("sort.descending.title", comment: "Sort descending title")
     }

     init(from sortItem: AvailableSort, order: SortDirection) {
         let value = sortItem.key
         let format = order == .asc ? Labels.ascendingTitle : Labels.descendingTitle
         let title = String(format: format, MKLocalizedString(sortItem.display, comment: "The translated sort"))
         self.init(id: SortID(from: value, order: order), title: title)
     }
 }

 private extension SortID {
     init(from sortValue: String, order: SortDirection) {
         self = "\(sortValue)_\(order.rawValue)"
     }
 }

extension MemberRowDisplayable {
    init(id: String, from listMember: ClientRowDisplayableInitializable) {
        let title: String = {
            if let clientName = listMember.clientName {
                return clientName
            }
            return MKLocalizedString("No name",
                                     comment: "The string to display when there is not client name")
        }()
        let memberFields = listMember.detailsFields.map { fields in
            return fields.compactMap { subtitle in
                return titleByFieldApiName[subtitle.apiName].map { format -> LabeledValue in
                    return LabeledValue(label: format, value: MaisonKit.TypedValue(from: subtitle).toString())
                }
            }
        } ?? []

        self.init(id: id,
                  title: title,
                  subtitles: memberFields,
                  tags: listMember.labels.map { TagFactory(title: MKLocalizedString($0.translationKey,
                                                                                    comment: "The translation key for the badge"),
                                                           style: .primary)})
    }
}

extension ClientLabel.ClientLabelType {
    var tagStyle: any TagStyle {
        switch self {
        case .primary:
            return .primary
        case .secondary:
            return .secondary
        case .tertiary:
            return .secondary
        case .quarternary:
            return .secondary
        }
    }
}

extension ResourceFieldChange {

    static let defaultBirthdayYear = 1901

    static func createChanges(from data: [String: Any?]) -> [ResourceFieldChange] {
        data.compactMap { key, value in
            Self.createChange(key: key, value: value)
        }
    }
    // swiftlint:disable:next cyclomatic_complexity
    private static func createChange(key: String, value: Any?) -> ResourceFieldChange? {
        switch value {
        case .none:
            // If the value is nil, it's a deletion
            return ResourceFieldChange(fieldId: key)

        case let bool as Bool:
            return ResourceFieldChange(fieldId: key, value: .bool(bool))

        case let date as DateContext:
            let formatter = date.isDateOnly ? DateFormatter.utcDateOnly : DateFormatter.iso8601Full
            return ResourceFieldChange(fieldId: key, value: .string(formatter.string(from: date.date)))

        case let birthday as Birthday:
            let dateComponents = DateComponents(calendar: .gregorian,
                                                timeZone: TimeZone(secondsFromGMT: 0),
                                                year: birthday.year ?? Self.defaultBirthdayYear,
                                                month: birthday.month,
                                                day: birthday.day)
            guard let date = dateComponents.date else { return nil }
            return ResourceFieldChange(fieldId: key, value: .string(DateFormatter.utcDateOnly.string(from: date)))

        case let carousel as [ImageCarouselData]:
            return ResourceFieldChange(fieldId: key, value: .stringArray(carousel.map { $0.id }))

        case let singleCarousel as ImageCarouselData:
            return ResourceFieldChange(fieldId: key, value: .string(singleCarousel.id))

        case let multiPicklist as [SelectionListItem]:
            return ResourceFieldChange(fieldId: key, value: .stringArray(multiPicklist.map { $0.id }))

        case let singlePicklist as SelectionListItem:
            return ResourceFieldChange(fieldId: key, value: .string(singlePicklist.id))

        case let text as String:
            return ResourceFieldChange(fieldId: key, value: .string(text))

        case let number as Double:
            return ResourceFieldChange(fieldId: key, value: .double(number))

        case let data as Data:
            return ResourceFieldChange(fieldId: key, value: .string(data.base64EncodedString()))

        default:
            return nil
        }
    }
}
