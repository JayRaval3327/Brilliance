// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI
import MaisonKitUI

/// A view that shows a title and a "tag cloud" style set of text items used to filter. The "tag cloud" expands horizontally until there is no
/// more space to do so and then grows vertically.
public struct TextFilterView: View {

    /// Defines an item that can be shown in a `TextFilterView`
    public struct Item: Equatable {

        // swiftlint:disable:next operator_whitespace
        public static func ==(lhs: Self, rhs: Self) -> Bool {
            return lhs.value == rhs.value
        }

        /// The item's display value
        public let displayName: String
        /// The item's identifier, usually used to send back to the filtering service. Must be unique.
        public let value: FilterValue
        /// Whether this filter is enabled or not
        public let isEnabled: Bool
        /// The total matched items if the user will choose this filter item. In case of zero this item will be disabled.
        public let totalItems: Int?

        /// Creates a new `TextFilterView.Item`
        /// - Parameters:
        ///   - displayName: The item's display value.
        ///   - value: The item's identifier, usually used to send back to the filtering service. Must be unique.
        ///   - isEnabled: Whether this filter is enabled or not.
        ///   This allows the implementer to show some filters as disabled if they are not available or if they would produce no results.
        public init(displayName: String, value: FilterValue, isEnabled: Bool = true) {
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
        public init(displayName: String, value: FilterValue, totalItems: Int) {
            self.displayName = displayName
            self.value = value
            self.isEnabled = totalItems > 0
            self.totalItems = totalItems
        }
    }

    /// The items to use as filtering values.
    public let filterItems: [Item]
    /// The selected items in this "tag cloud"
    public let selectedItemIds: [FilterValue]
    /// The type of how to display the items
    private let selectionMode: SelectionMode
    /// The closure to invoke when a filter item is selected (or deselected!)
    private let onSelect: (Item) -> Void

    /// Creates a new `TextFilterView` with the given parameters.
    /// - Parameters:
    ///   - filterItems: the items to use as filtering values.
    ///   - selectedItemIds: the array of selected items.
    ///   - selectionMode: Whether it's a single selection or multiple selection
    ///   - onSelect: The closure to invoke when a filter item is selected (or deselected!)
    public init(filterItems: [Item],
                selectedItemIds: [FilterValue],
                selectionMode: SelectionMode,
                onSelect: @escaping (Item) -> Void) {
        self.filterItems = filterItems
        self.selectedItemIds = selectedItemIds
        self.selectionMode = selectionMode
        self.onSelect = onSelect
    }

    public var body: some View {
        FormTypeGroupCloud(items: self.filterItems.map { item in
            self.buildItem(item: item)
                .disabled(!item.isEnabled)
        })
        .padding(.top, 5)
        .padding(.horizontal, 10)
    }

    @ViewBuilder
    private func buildItem(item: Item) -> some View {
        switch self.selectionMode {
        case .single:
            FormTypeButton(title: item.displayName,
                           isSelected: self.selectedItemIds.contains(item.value),
                           badge: item.totalItems.map { FilterLabels.filterItemTotalItemsBadge(value: $0) },
                           onTap: { self.onSelect(item) })
        case .multiple:
            FormTypeButton(multiSelectTitle: item.displayName,
                           isSelected: self.selectedItemIds.contains(item.value),
                           badge: item.totalItems.map { FilterLabels.filterItemTotalItemsBadge(value: $0) },
                           onTap: { self.onSelect(item) })
        }
    }
}
