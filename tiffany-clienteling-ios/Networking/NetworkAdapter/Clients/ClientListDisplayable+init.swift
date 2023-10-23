//
//  ClientListDisplayable+init.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 20/06/2023.
//

import Foundation
import MaisonKit
import MaisonKitUI

protocol ClientListDisplayableInitializable {
    var id: String { get }
    var title: String { get }
    var subtitle: String? { get }
    var heroImageURL: URL? { get }
    var tag: String? { get }
    var isEditable: Bool { get }
}

extension ClientListDisplayable {
    init(_ result: ClientListJSendSuccessClientListJSendSuccessPluginResponseClientListJSendSuccessPluginResponseCommonQueryResult,
         listType: ListType? = nil) {
        let iClientList = result.items
        let id = iClientList.id
        let header: String? = {
            if let status = iClientList.status, status != .generated {
                return Labels.listIsBeingGeneratedErrorTitle
            }
            let header = iClientList.header.localizedDescription
            let dateModifiedText = iClientList.header.lastModified.map { String(format: Labels.lastModifiedDateString, $0.value.formatted(date: .abbreviated, time: .omitted)) }
            if let dateModifiedText {
                if let header {
                    return header + "\n" + dateModifiedText
                }
                return dateModifiedText
            }
            return header
        }()
        let imageURL = iClientList.header.imageURL
        let listType = listType ?? iClientList.header.listType
        let isEditable = iClientList.isEditable
        let backgroundImage = imageURL.map { ImageSource.url($0) } ?? .disk(name: "list-placeholder")
        let listInfo = ListInfo(title: iClientList.header.localizedTitle,
                                subtitle: header,
                                backgroundImage: iClientList.listLevel == .personal ? nil : backgroundImage,
                                context: listType == ._static ? .static : .dynamic,
                                variant: iClientList.listLevel == .personal ? "mylist" : "featured",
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
                      filters: result.filters.map { [FilterData(from: $0.availableClientlistFilters)] } ?? [],
                      selectedFilters: ["selectedFilter": result.filters?.selectedClientlistFilters ?? []],
                      totalNumberOfClients: iClientList.totalMembers ?? members.count,
                      sortItems: sortItems,
                      selectedSortValue: selectedSortValue,
                      currentListCursor: iClientList.nextCursor)
        }
    }
}
extension FilterData {
    init(from clientListFilters: [AvailableClientlistFilter]) {
        self.init(
            title: "",
            pluralTitleFormat: "",
            viewBuilder: .selectionFilter(
                SelectionFilter(id: "selectedFilter",
                                filterItems: clientListFilters.map {
                                    SelectionTextFilterView.Item(from: $0)
                                },
                                selectionMode: .multiple,
                                required: false)
            ) 
        )
    }
}

extension SelectionTextFilterView.Item {
    init(from filter: AvailableClientlistFilter) {
        let localizedString = Bundle.main.localizedString(forKey: filter.display, value: nil, table: nil)
//        self.init(displayName: MKLocalizedString(filter.display, comment: "The text translation key"), value: filter.key)
        self.init(displayName: localizedString, value: filter.key)
    }
}

extension ClientListDisplayable {
    enum Labels {
        static let lastModifiedDateString = MKLocalizedString("client-list.header.description.last-modified", comment: "The last modified date description for a client list header")
        static let listIsBeingGeneratedErrorTitle = MKLocalizedString("client-list.header.description.being-generated", comment: "The message to show when the list is still being generated")
    }
    
    init(_ clientList: ClientList, listType: ListType? = nil) {
        let id = clientList.id
        let backgroundImage = clientList.header.imageURL.map { ImageSource.url($0) } ?? .disk(name: "list-placeholder")
        let listInfo = ListInfo(title: clientList.header.localizedTitle,
                                subtitle: nil,
                                backgroundImage: clientList.listLevel == .personal ? nil : backgroundImage,
                                context: clientList.header.listType == ._static ? .static : .dynamic,
                                variant: clientList.listLevel == .personal ? "mylist" : "featured",
                                isEditable: clientList.isEditable)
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

extension SortKeyValue {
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
        let tags = listMember.labels.map(TagFactory.init) + [listMember.unassignedTag].compactMap { $0 }
        self.init(id: id,
                  title: title,
                  subtitles: memberFields,
                  tags: tags,
                  isContactable: listMember.contactable)
    }
}

extension TagFactory {
    static var mine: Self {
        return TagFactory { Tag.mine }
    }
}

func MKLocalizedStringOptional(_ key: String?, defaultValue: String? = nil, comment: String) -> String? {
    return key.map { MKLocalizedString($0, defaultValue: defaultValue, comment: comment) }
}

extension ClientListHeader {
    var localizedTitle: String {
        return MKLocalizedString(self.title, comment: "")
    }
    
    var localizedDescription: String? {
        return MKLocalizedStringOptional(self.description, comment: "")
    }
}
