// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import Combine
import MaisonKitUI

/// An implementation of `FilterDisplayView` that creates an `ImageFilterView`
public struct ImageFilter: FilterDisplayView {

    /// The ID for the filter
    public let filterId: FilterID
    /// The items to be filtered
    public let filterItems: [ImageFilterItem]
    /// The type of how to display the items
    public let displayType: ImageFilterView.DisplayType
    /// Whether the text filter allows for more than one item to be selected at a time
    public let selectionMode: SelectionMode
    /// Whether the selection is required or not
    public let required: Bool

    /// Creates a new `ImageFilterView` with the given ID and array of items
    /// - Parameters:
    ///   - id: The ID for the filter
    ///   - filterItems: The items to be filtered
    ///   - displayType: The type of how to display the items
    ///   - selectionMode: Whether the text filter allows for more than one item to be selected at a time
    ///   - required: Whether the selection is required or not
    public init(id: FilterID,
                filterItems: [ImageFilterItem],
                displayType: ImageFilterView.DisplayType,
                selectionMode: SelectionMode = .multiple,
                required: Bool = false) {
        self.filterId = id
        self.filterItems = filterItems
        self.displayType = displayType
        self.selectionMode = selectionMode
        self.required = required
    }

    @ViewBuilder
    public func makeBody(selectedItems: Binding<SelectedFilters>,
                         totalItems: AnyPublisher<ResultState<String, ErrorDisplayable>, Never>?,
                         stylistHostingPath: String?,
                         onSelectedPresent: @escaping (Never) -> Void) -> some View {
        ImageFilterBody(filterId: self.filterId,
                        filterItems: self.filterItems,
                        displayType: self.displayType,
                        selectionMode: self.selectionMode,
                        required: self.required,
                        selectedItems: selectedItems)
    }

    public func getFilterItemTitle(value: FilterValue) -> String? {
        return self.filterItems.filter { value.contains($0.id) }.compactMap(\.title).first
    }
}

struct ImageFilterBody: View {

    /// The ID for the filter
    let filterId: FilterID
    /// The items to be filtered
    let filterItems: [ImageFilterItem]
    /// The type of how to display the items
    let displayType: ImageFilterView.DisplayType
    /// Whether the text filter allows for more than one item to be selected at a time
    let selectionMode: SelectionMode
    /// Whether the selection is required or not
    let required: Bool
    /// Items that are actually selected
    @Binding var selectedItems: SelectedFilters

    enum Labels {
        static let selectAllTitle = MKLocalizedString("image-filter.select-all.title",
                                                      comment: "this is the title the user will tap to trigger the selection or deselection of every elements in the list")
    }

    var body: some View {
        if self.selectionMode == .multiple {
            FormTypeGroupList(variant: .multi) {
                FormTypeSelect(title: Labels.selectAllTitle,
                               isSelected: self.selectedItems[self.filterId]?.count == self.filterItems.count,
                               onTap: {
                                   self.selectAllItems()
                               })
            }.padding(.horizontal, 10)
        }
        ImageFilterView(
            filterItems: self.filterItems,
            displayType: self.displayType,
            selectedItemIds: self.selectedItems[self.filterId] ?? [],
            onSelect: { item in
                self.$selectedItems.updateValueIfNecessary(self.filterId,
                                                           withItem: item.id,
                                                           isRequired: self.required,
                                                           selectionMode: self.selectionMode)
            }
        )
    }

    private func selectAllItems() {
        if self.selectedItems[self.filterId]?.isEmpty == false && self.selectedItems[self.filterId]?.count != self.filterItems.count {
            self.selectedItems[self.filterId] = []
        }
        for item in self.filterItems {
            self.$selectedItems.updateValueIfNecessary(self.filterId,
                                                       withItem: item.id,
                                                       isRequired: self.required,
                                                       selectionMode: self.selectionMode)
        }
    }
}
