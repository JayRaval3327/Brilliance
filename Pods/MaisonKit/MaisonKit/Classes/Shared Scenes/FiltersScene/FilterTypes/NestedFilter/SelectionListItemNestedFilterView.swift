// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct SelectionListItemNestedFilterView: View {

    private enum Labels {
        static let defaultEmptySelectedItemsTitle = MKLocalizedString("nested-filter.selectedItems.empty",
                                                                      comment: "The empty title of the selected items on nested filter")
    }

    /// The items to use as filtering values.
    private let filterItems: [SelectionListItem]
    /// The title of the nested selection list page
    private let nestedListTitle: String
    /// A closure to evaluate to get the title for the selected items
    private let selectedItemsTitle: (_ selectedItemIds: [SelectionListItem]) -> String?
    /// A closure to evaluate to get the subtitle for the selected items
    private let selectedItemsSubtitle: (_ selectedItemIds: [SelectionListItem]) -> String?
    /// Whether the text filter allows for more than one item to be selected at a time
    private let selectionMode: SelectionMode
    /// The method to present the selection list
    private let presentNestedSelectionList: () -> Void
    /// The array of selected items
    @Binding private var selectedItems: [SelectionListItem]
    /// Wherher to show the nested list by activating the navigation link
    @State private var showSelectionList: Bool = false

    /// Creates a new `SelectionListItemNestedFilterView` with the given parameters.
    /// - Parameter filterItems: the items to use as filtering values.
    /// - Parameter selectedItems: the array of selected items.
    /// - Parameter nestedListTitle: the title of the nested selection list page.
    /// - Parameter selectedItemsTitle: A closure to evaluate to get the title for the selected items
    /// - Parameter selectedItemsSubtitle: A closure to evaluate to get the subtitle for the selected items
    /// - Parameter selectionMode: whether the text filter allows for more than one item to be selected at a time.
    /// - Parameter presentNestedSelectionList: the method to present the selection list.
    init(filterItems: [SelectionListItem],
         selectedItems: Binding<[SelectionListItem]>,
         nestedListTitle: String,
         selectedItemsTitle: @escaping (_ selectedItemIds: [SelectionListItem]) -> String?,
         selectedItemsSubtitle: @escaping (_ selectedItemIds: [SelectionListItem]) -> String?,
         selectionMode: SelectionMode,
         presentNestedSelectionList: @escaping () -> Void) {
        self.filterItems = filterItems
        self._selectedItems = selectedItems
        self.nestedListTitle = nestedListTitle
        self.selectedItemsTitle = selectedItemsTitle
        self.selectedItemsSubtitle = selectedItemsSubtitle
        self.selectionMode = selectionMode
        self.presentNestedSelectionList = presentNestedSelectionList
    }

    var body: some View {
        self.buildPicklist()
            .formTypePicklistStyle(.stacked)
            .padding(.top, 5)
            .padding(.horizontal, 10)
            .onPicklistTapped(self.presentNestedSelectionList)
    }

    @ViewBuilder
    private func buildPicklist() -> some View {
        switch self.selectionMode {
        case .single:
            FormTypePicklist(selection: self.$selectedItems.getFirstItem(),
                             options: self.filterItems,
                             titleForOption: { $0.title },
                             titleForSelection: { selection in
                guard let selection else { return nil }
                return self.selectedItemsSubtitle([selection])
            },
                             title: self.selectedItemsTitle(self.selectedItems) ?? Labels.defaultEmptySelectedItemsTitle,
                             trailingIcon: .styledImage(identifier: "icon-right"))
        case .multiple:
            FormTypePicklist(selection: self.$selectedItems,
                             options: self.filterItems,
                             titleForOption: { $0.title },
                             titleForSelection: self.selectedItemsSubtitle,
                             title: self.selectedItemsTitle(self.selectedItems) ?? Labels.defaultEmptySelectedItemsTitle,
                             trailingIcon: .styledImage(identifier: "icon-right"))
        }
    }
}

private extension Binding where Value == [SelectionListItem] {
    func getFirstItem() -> Binding<SelectionListItem?> {
        return Binding<SelectionListItem?> { () -> SelectionListItem? in
            return self.wrappedValue.first
        } set: { (newValue: SelectionListItem?) in
            self.wrappedValue = newValue.map { [$0] } ?? []
        }
    }
}
