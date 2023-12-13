//
//  SortItem+Extensions.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 13/12/2023.
//

import Foundation
import MaisonKit

extension SortItem {
    private enum Labels {
        static let ascendingTitle = MKLocalizedString("sort.ascending.title", comment: "Sort ascending title")
        static let descendingTitle = MKLocalizedString("sort.descending.title", comment: "Sort descending title")
        static let dateAscendingTitle = MKLocalizedString("sort.date.ascending.title", comment: "Date Sort ascending title")
        static let dateDescendingTitle = MKLocalizedString("sort.date.descending.title", comment: "Date Sort descending title")
        static let alphabeticalAscendingTitle = MKLocalizedString("sort.alphabetical.ascending.title", comment: "Alphabetical Sort ascending title")
        static let alphabeticalDescendingTitle = MKLocalizedString("sort.alphabetical.descending.title", comment: "Alphabetical Sort descending title")
    }
    
    init(from sortItem: AvailableSort, order: SortDirection) {
        let value = sortItem.key
        let format = order == .asc ? Labels.ascendingTitle : Labels.descendingTitle
        let title = String(format: format, MKLocalizedString(sortItem.display, comment: "The translated sort"))
        self.init(id: SortID(from: value, order: order), title: title)
    }
    
    init(from sortItem: AvailableSortOpportunity, order: SortDirection) {
        let value = sortItem.key
        let format = {
            switch sortItem.order {
            case .alphabetical:
                return order == .asc ? Labels.alphabeticalAscendingTitle : Labels.alphabeticalDescendingTitle
            case .date:
                return order == .asc ? Labels.dateAscendingTitle : Labels.dateDescendingTitle
            case .number:
                return order == .asc ? Labels.ascendingTitle : Labels.descendingTitle
            }
        }()
        let title = String(format: format, MKLocalizedString(sortItem.display, comment: "The translated sort"))
        self.init(id: SortID(from: value, order: order), title: title)
    }
}

extension SortID {
    init(from sortValue: String, order: SortDirection) {
        self = "\(sortValue)_\(order.rawValue)"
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
