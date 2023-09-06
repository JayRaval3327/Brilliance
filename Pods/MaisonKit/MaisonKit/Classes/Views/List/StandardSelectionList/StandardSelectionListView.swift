// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

/// The container of the selection items
struct StandardSelectionListView: View {
    /// These two bindings make the decision on whether we are `.single` or `.multiple`
    /// selection. When using one of the initializers that takes one of these as parameters, the
    /// selection style is set up.
    @Binding private var selectedItems: Set<SelectionListItem.ID>
    @Binding private var selectedItem: SelectionListItem.ID?
    private let totalItems: ResultState<String, ErrorDisplayable>

    /// The items in the list
    private let items: [SelectionListItem]
    /// A closure that will be invoked for each of the items in the list to get the content for that item.
    private let isRowEnabled: (SelectionListItem) -> Bool
    /// The selection style
    private let selectionStyle: SelectionStyle
    /// The  view model to controll AuxiliaryView when there are no items
    private let emptyViewModel: AuxiliaryViewModel?
    /// Whether to show a bottom toolbar with a clear button or not
    private let shouldShowToolbar: Bool
    /// Whether the selection is required or not.
    private let isRequired: Bool

    /// Creates a new *multi-select* SelectionList with the given items and a header.
    /// - Parameters:
    ///   - items: the array of items to pass use when creating each of the views in the list
    ///   - selection: a `Binding` to a set of `Item.ID`.
    ///   - emptyViewModel: a view model to controll AuxiliaryView when there are no items
    ///   - shouldShowToolbar: whether to show a bottom toolbar with a clear button or not
    ///   - isRequired: whether the selection is required or not.
    ///   - totalItems: the result state total items title to present in the footer toolbar
    ///   - isRowEnabled: A closure that given an `Item` will return whether or not the row is enabled
    init(items: [SelectionListItem],
         selection: Binding<Set<SelectionListItem.ID>>,
         emptyViewModel: AuxiliaryViewModel? = nil,
         shouldShowToolbar: Bool = false,
         isRequired: Bool = false,
         totalItems: ResultState<String, ErrorDisplayable> = .waiting,
         isRowEnabled: @escaping (SelectionListItem) -> Bool = { _ in true }) {
        self.items = items
        self._selectedItems = selection
        self._selectedItem = .constant(nil)
        self.selectionStyle = .multiple
        self.emptyViewModel = emptyViewModel
        self.shouldShowToolbar = shouldShowToolbar
        self.isRequired = isRequired
        self.isRowEnabled = isRowEnabled
        self.totalItems = totalItems
    }
    /// Creates a new *single-select* SelectionList with the given items and a header.
    /// - Parameters:
    ///   - items: the array of items to pass use when creating each of the views in the list
    ///   - selection: a `Binding` to an `Item.ID?`.
    ///   - emptyViewModel: a view model to controll AuxiliaryView when there are no items
    ///   - shouldShowToolbar: whether to show a bottom toolbar with a clear button or not
    ///   - isRequired: whether the selection is required or not.
    ///   - totalItems: the result state total items title to present in the footer toolbar
    ///   - isRowEnabled: A closure that given an `Item` will return whether or not the row is enabled
    init(items: [SelectionListItem],
         selection: Binding<SelectionListItem.ID?>,
         emptyViewModel: AuxiliaryViewModel? = nil,
         shouldShowToolbar: Bool = false,
         isRequired: Bool = false,
         totalItems: ResultState<String, ErrorDisplayable> = .waiting,
         isRowEnabled: @escaping (SelectionListItem) -> Bool = { _ in true }) {
        self.items = items
        self._selectedItems = .constant([])
        self._selectedItem = selection
        self.selectionStyle = .single
        self.emptyViewModel = emptyViewModel
        self.shouldShowToolbar = shouldShowToolbar
        self.isRequired = isRequired
        self.isRowEnabled = isRowEnabled
        self.totalItems = totalItems
    }

    var body: some View {
        MKList {
            VStack(spacing: 0) {
                if self.items.isEmpty, let emptyViewModel = self.emptyViewModel {
                    AuxiliaryView(viewModel: emptyViewModel)
                        .padding(.vertical)
                } else {
                    FormGroup {
                        FormField(showDivider: false) {
                            FormTypeGroupList(variant: self.selectionStyle == .multiple ? .multi : nil) {
                                let lastItem = self.items.last
                                ForEach(self.items) { item in
                                    self.createEntry(for: item, isLast: item == lastItem)
                                        .padding(.horizontal, 12)
                                        .disabled(!self.isRowEnabled(item))
                                }
                            }
                        }.style("background")
                    }
                }
            }
            .padding(10)
        }
        .addToolbar(shouldShow: self.shouldShowToolbar, toolbarVariant: nil, clearTitle: SelectionListLabels.clearButtonTitle, onClear: {
            switch self.selectionStyle {
            case .multiple:
                if !self.isRequired || self.selectedItems.count > 1 {
                    self.selectedItems = []
                }
            case .single:
                if !self.isRequired {
                    self.selectedItem = nil
                }
            }
        }, trailingTitle: self.totalItems)
        .style("background")
    }

    @ViewBuilder
    private func createEntry(for item: SelectionListItem, isLast: Bool) -> some View {
        if let color = item.color {
            FormTypeSelect(title: item.title,
                           isSelected: isItemSelected(item),
                           subtitle: item.subtitle,
                           color: color,
                           badge: item.badge,
                           tag: item.tag,
                           showDivider: !isLast,
                           onTap: {
                self.handleSelection(with: item)
            })
        } else {
            FormTypeSelect(title: item.title,
                           isSelected: isItemSelected(item),
                           subtitle: item.subtitle,
                           image: item.image,
                           badge: item.badge,
                           tag: item.tag,
                           showDivider: !isLast,
                           onTap: {
                self.handleSelection(with: item)
            })
        }
    }

    // Returns whether an item is selected
    private func isItemSelected(_ item: SelectionListItem) -> Bool {
        switch self.selectionStyle {
        case .multiple:
            return self.selectedItems.contains(item.id)
        case .single:
            return self.selectedItem == item.id
        }
    }

    // Handles taps on an item to select or un-select it.
    private func handleSelection(with item: SelectionListItem) {
        switch self.selectionStyle {
        case .multiple:
            if self.selectedItems.contains(item.id) {
                if !self.isRequired || self.selectedItems.count > 1 {
                    self.selectedItems.remove(item.id)
                }
            } else {
                self.selectedItems.insert(item.id)
            }
        case .single:
            self.selectedItem = item.id
        }
    }
}
