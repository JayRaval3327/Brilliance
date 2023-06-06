// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import MaisonKit

extension NetworkAdapter: ClientListAdapter {

    func upsertClientList(listId: String?, context: ClientListCreationContext) -> ClientListDisplayableResultPublisher {
        let createListInterface = {
            switch context {
            case .static(let listName, let listMembersIds):
                return CreateClientList(listType: .personal, memberIds: listMembersIds, name: listName)
            case .dynamic(let data):
                return CreateClientList(criteria: JSON(data), listType: .campaign, name: data.listName)
            }
        }()
        
        if let listId = listId {
            return self.networking.clientListsControllerPut(listId: listId, body: createListInterface)
                .flatMap { [networking] _ in
                    // Refresh the whole list
                    return networking.clientListsControllerFindOne(listId: listId,
                                                                   pageSize: createListInterface.memberIds?.count ?? 0,
                                                                   cursor: nil,
                                                                   sort: nil,
                                                                   viewType: nil,
                                                                   tabId: nil)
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
                                                               tabId: nil)
                .unwrapDefaultSuccessResponse()
            }
            .mapToResultViewModel { list in
                return ClientListDisplayable(list.data.result)
            }
    }

    func upsertClientList(listId: String?, listName: String, listMemberIds: [String]) -> ClientListDisplayableResultPublisher {
        let createListInterface = CreateClientList(listType: .personal, memberIds: listMemberIds, name: listName)
        if let listId = listId {
            return self.networking.clientListsControllerPut(listId: listId, body: createListInterface)
                .flatMap { [networking] _ in
                    // Refresh the whole list
                    return networking.clientListsControllerFindOne(listId: listId,
                                                                   pageSize: listMemberIds.count,
                                                                   cursor: nil,
                                                                   sort: nil,
                                                                   viewType: nil,
                                                                   tabId: nil)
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
                                                               tabId: nil)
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
                                                            viewType: .tabs,
                                                            tabId: tabID)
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
                                                            viewType: .classic,
                                                            tabId: nil)
        .unwrapDefaultSuccessResponse()
        .mapToResultViewModel { client in
            return client.data.result.items.members.map { ClientMemberDisplayable(from: $0 )}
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
        let form = DynamicClientListFormDisplayable(page: GenericForm.Page(id: UUID().uuidString, sections: [
            GenericForm.Section(fields: [
                .multiSelectCarousel(id: "segment", title: "Segments", items: [
                    .init(id: "vip", content: .string("VIP"), subtitle: "", badge: nil),
                    .init(id: "VIC", content: .string("VIC"), subtitle: "", badge: nil),
                    .init(id: "Sleeper", content: .string("Sleeper"), subtitle: "", badge: nil),
                ], keyPath: \.segments)
            ])
        ]),
                                             data: .init(data: [:]))
        
        return Just(.success(form))
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}

// MARK: - Client List
extension ClientMemberDisplayable {
    init(from iClientListMember: ClientListMember) {
        let memberId = iClientListMember.clientListMemberId
        let clientId = iClientListMember.clientId
        let client = MemberRowDisplayable(id: clientId, from: iClientListMember)
        self.init(listMemberID: memberId ?? clientId, client: client, quickActions: [
            .outreachMenuAction(clientId: clientId),
            MenuAction(localizedTitle: "Present any Route",
                       preferredPresentationStyle: .modal(detents: [.medium(), .large()]),
                       routeDescriptorFactory: { _ in
                EmptyRouteDescriptor()
            }),
            MenuAction(localizedTitle: "Do any action", action: {
                ToastView.show(text: "Action performed!", style: .success)
            }),
            MenuAction(localizedTitle: "Present any Scene", sceneFactory: { _ in
                EmptyScene()
            })
        ])
    }
}

extension ClientListSection {
    init(from iClientLists: ClientLists) {
        let personalLists = iClientLists.personal?.map { ClientListDisplayable($0, listType: .personal, totalMembers: nil) }
        let featuredLists = iClientLists.featured?.map { ClientListDisplayable($0, listType: .featured, totalMembers: nil) }

        let featured = ClientListSectionDisplayable(title: MKLocalizedString("Featured lists",
                                                                             comment: "The title for featured lists"),
                                                    listTypeIdentifier: "featured", clientLists: featuredLists ?? [])
        let personal = ClientListSectionDisplayable(title: MKLocalizedString("My lists",
                                                                             comment: "The title for personal lists"),
                                                    listTypeIdentifier: "personal", clientLists: personalLists ?? [])
        self.init(featured: featured, personal: personal)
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
    init(_ list: ClientListDisplayableInitializable, listType: ListType, totalMembers: Int?) {
        let info = ListInfo(title: list.title,
                            subtitle: list.subtitle,
                            backgroundImage: list.heroImageURL.map { .url($0) },
                            tag: list.tag,
                            isEditable: list.isEditable)
        self.init(id: list.id, listInfo: info, totalNumberOfClients: totalMembers)
    }
}

extension ClientListDisplayable {
    init(_ result: ClientListJSendSuccessPluginResponseCommonQueryResult, listType: ListType? = nil) {
        let iClientList = result.items
        let id = iClientList.id
        let title = iClientList.header.title
        let subtitle = iClientList.header.description
        let imageURL = iClientList.header.imageURL
        let tag = iClientList.header.tag
        let listType = listType ?? iClientList.header.listType
        let isEditable = listType == .personal
        let listInfo = ListInfo(title: title,
                                subtitle: subtitle,
                                backgroundImage: imageURL.map { .url($0) },
                                tag: tag,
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
            let members = iClientList.members.map(ClientMemberDisplayable.init)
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
                  segments: listMember.segments,
                  isMyCustomer: MaisonKitUser.currentLoggedInUser?.id == listMember.advisorId)
    }
}
