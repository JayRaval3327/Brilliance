//
//  SelectionTextFilterView.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 05/07/2023.
//

import SwiftUI
import MaisonKitUI
import MaisonKit
import StylableSwiftUI
import Combine

struct SelectionTextFilterView: View {
    /// Defines an item that can be shown in a `SelectionTextFilterView`
    struct Item: Equatable, Identifiable {
        // swiftlint:disable:next operator_whitespace
        static func ==(lhs: Self, rhs: Self) -> Bool {
            return lhs.value == rhs.value
        }
        
        var id: String { self.value }
        /// The item's display value
        let displayName: String
        /// The item's identifier, usually used to send back to the filtering service. Must be unique.
        let value: FilterValue
        /// Whether this filter is enabled or not
        let isEnabled: Bool
        /// The total matched items if the user will choose this filter item. In case of zero this item will be disabled.
        let totalItems: Int?
        
        /// Creates a new `TextFilterView.Item`
        /// - Parameters:
        ///   - displayName: The item's display value.
        ///   - value: The item's identifier, usually used to send back to the filtering service. Must be unique.
        ///   - isEnabled: Whether this filter is enabled or not.
        ///   This allows the implementer to show some filters as disabled if they are not available or if they would produce no results.
        init(displayName: String, value: FilterValue, isEnabled: Bool = true) {
            self.displayName = displayName
            self.value = value
            self.isEnabled = isEnabled
            self.totalItems = nil
        }
        
        /// Creates a new `TextFilterView.Item`
        /// - Parameters:
        ///   - displayName: The item's display value.
        ///   - value: The item's identifier, usually used to send back to the filtering service. Must be unique.
        ///   - totalItems: The total matched items if the user will choose this filter item. In case of zero this item will be disabled.
        init(displayName: String, value: FilterValue, totalItems: Int) {
            self.displayName = displayName
            self.value = value
            self.isEnabled = totalItems > 0
            self.totalItems = totalItems
        }
    }
    
    /// The items to use as filtering values.
    let filterItems: [Item]
    /// The selected items in this "tag cloud"
    private let selectedItemIds: [FilterValue]
    /// The type of how to display the items
    private let selectionMode: SelectionMode
    /// The closure to invoke when a filter item is selected (or deselected!)
    private let onSelect: (Item) -> Void
    
    init(filterItems: [Item],
         selectedItemIds: [FilterValue],
         selectionMode: SelectionMode,
         onSelect: @escaping (Item) -> Void) {
        self.filterItems = filterItems
        self.selectedItemIds = selectedItemIds
        self.selectionMode = selectionMode
        self.onSelect = onSelect
    }
    
    var body: some View {
        switch self.selectionMode {
        case .single:
            SelectionListView(
                items: self.filterItems,
                selection: self.singleItemSelectionBinding,
                rowStylistIdentifier: "form-type-select",
                rowContent: self.buildItemView
            )
            .environment(\.editMode, .constant(.active))
        case .multiple:
            SelectionListView(
                items: self.filterItems,
                selection: self.multipleItemSelectionBinding,
                rowStylistIdentifier: "form-type-select",
                rowContent: self.buildItemView
            )
            .environment(\.editMode, .constant(.active))
        }
    }
    
    private var singleItemSelectionBinding: Binding<FilterValue?> {
        return Binding {
            return self.selectedItemIds.first
        } set: { _ in }
    }

    private var multipleItemSelectionBinding: Binding<Set<FilterValue>> {
        return Binding {
            return (Set(self.selectedItemIds))
        } set: { _ in  }
    }

    private func buildItemView(item: Item) -> some View {
        Button {
            self.onSelect(item)
        } label: {
            Text(item.displayName)
                .style("title")
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
