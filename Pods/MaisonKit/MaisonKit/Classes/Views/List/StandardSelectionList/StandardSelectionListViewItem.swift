//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
/// A view representing a list selection item.
public struct StandardSelectionListViewItem: View {

    @ObservedObject private var viewModel: StandardSelectionListViewModel

    /// Creates new `ListSelectViewItem`
    /// - Parameter viewModel: Provides the necessary data and behavior for the selection list.
    init(viewModel: StandardSelectionListViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        Group {
            if self.viewModel.selectionMode == .multiple {
                StandardSelectionListView(items: self.viewModel.items,
                                          selection: self.$viewModel.selectedItems,
                                          shouldShowToolbar: self.viewModel.shouldShowToolbar,
                                          isRequired: self.viewModel.isRequired,
                                          totalItems: self.viewModel.totalItems,
                                          isRowEnabled: { item in
                    return item.isEnabled
                })
                .style("background")
            } else {
                StandardSelectionListView(items: self.viewModel.items,
                                          selection: self.$viewModel.selectedItem,
                                          shouldShowToolbar: self.viewModel.shouldShowToolbar,
                                          isRequired: self.viewModel.isRequired,
                                          totalItems: self.viewModel.totalItems,
                                          isRowEnabled: { item in
                    return item.isEnabled
                })
                .style("background")
            }
        }
        .environment(\.editMode, .constant(.active))
    }
}
