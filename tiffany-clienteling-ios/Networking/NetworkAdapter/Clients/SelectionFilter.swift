//
//  SelectionFilter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 05/07/2023.
//

import Foundation
import MaisonKit
import Combine
import SwiftUI

typealias MKSelectedFilters = MaisonKit.SelectedFilters

/// An implementation of `FilterDisplayView` that creates a `TextFilterView`
struct SelectionFilter: FilterDisplayView {
    /// The ID for the filter
    let filterId: FilterID
    /// The items to be filtered
    let filterItems: [SelectionTextFilterView.Item]
    /// Whether the text filter allows for more than one item to be selected at a time
    let selectionMode: SelectionMode
    /// Whether the selection is required or not
    let required: Bool

    /// Creates a new `TextFilter` with the given ID and array of filter options.
    /// - Parameters:
    ///   - id: The ID for the filter
    ///   - filterItems: The items to be filtered
    ///   - selectionMode: Whether the text filter allows for more than one item to be selected at a time
    ///   - required: Whether the selection is required or not
    init(id: FilterID,
         filterItems: [SelectionTextFilterView.Item],
         selectionMode: SelectionMode = .single,
         required: Bool = false) {
        self.filterItems = filterItems
        self.filterId = id
        self.selectionMode = selectionMode
        self.required = required
    }

    @ViewBuilder
    func makeBody(selectedItems: Binding<MKSelectedFilters>,
                  totalItems: AnyPublisher<ResultState<String, ErrorDisplayable>, Never>?,
                  stylistHostingPath: String?,
                  onSelectedPresent: @escaping (Never) -> Void) -> some View {
        SelectionTextFilterView(
            filterItems: self.filterItems,
            selectedItemIds: selectedItems.wrappedValue[self.filterId] ?? [],
            selectionMode: self.selectionMode,
            onSelect: { item in
                selectedItems.updateValueIfNecessary(self.filterId,
                                                     withItem: item.value,
                                                     isRequired: self.required,
                                                     selectionMode: self.selectionMode)
            }
        )
    }

    func getFilterItemTitle(value: FilterValue) -> String? {
        return self.filterItems.filter { value.contains($0.value) }.map(\.displayName).first
    }
    
    func getSelectedBinding(selected: Binding<MKSelectedFilters>) -> Binding<Set<FilterValue>> {
        return Binding {
            Set(selected.wrappedValue[self.filterId] ?? [])
        } set: { newValue in
            selected.wrappedValue[self.filterId] = Array(newValue)
        }
    }
}

extension AnyFilterDisplayView {
    static func selectionFilter(_ filter: SelectionFilter) -> AnyFilterDisplayView {
        return AnyFilterDisplayView(filterDisplay: filter)
    }
}

extension Binding where Value == MKSelectedFilters {
    func updateValueIfNecessary(_ filterId: FilterID,
                                withItem itemValue: FilterValue,
                                isRequired: Bool,
                                selectionMode: SelectionMode) {
        var filters = self.wrappedValue[filterId] ?? []
        if isRequired, filters.contains(itemValue), filters.count == 1 {
            return // no option to remove the selection when the filter is required and it's the only selection
        }
        switch selectionMode {
        case .multiple:
            filters.appendOrRemove(element: itemValue)
        case .single:
            filters = filters.contains(itemValue) ? [] : [itemValue]
        }
        if filters.isEmpty {
            self.wrappedValue.removeValue(forKey: filterId)
        } else {
            self.wrappedValue[filterId] = filters
        }
    }
}

extension Array where Element: Equatable {
    mutating func appendOrRemove(element: Element) {
        if let index = self.firstIndex(of: element) {
            self.remove(at: index)
        } else {
            self.append(element)
        }
    }
}
