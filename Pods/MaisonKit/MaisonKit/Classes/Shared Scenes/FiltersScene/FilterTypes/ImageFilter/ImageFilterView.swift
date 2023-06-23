// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI
import MaisonKitUI

/// A rich filter view that displays the options as a vertical stack of content and text.
/// The content can be either an image, a color, or text (usually 1-2 characters).
public struct ImageFilterView: View {

    public enum DisplayType {
        case rows
        case carrousel
    }

    /// The items to use as filtering values.
    public let filterItems: [ImageFilterItem]
    /// The type of how to display the items
    private let displayType: DisplayType
    /// The array of selected items
    public let selectedItemIds: [FilterValue]
    /// The closure to invoke when a filter item is selected (or deselected!)
    private let onSelect: (ImageFilterItem) -> Void

    /// Creates a new `ImageFilterView` with the given parameters.
    /// - Parameters:
    ///   - filterItems: the items to use as filtering values.
    ///   - displayType: how the image filter should be displayed.
    ///   - selectedItemIds: the array of selected items.
    ///   - onSelect: the closure to invoke when a filter item is tapped.
    public init(filterItems: [ImageFilterItem],
                displayType: DisplayType,
                selectedItemIds: [FilterValue],
                onSelect: @escaping (ImageFilterItem) -> Void) {
        self.filterItems = filterItems
        self.displayType = displayType
        self.selectedItemIds = selectedItemIds
        self.onSelect = onSelect
    }

    public var body: some View {
        Group {
            switch self.displayType {
            case .rows:
                self.buildRows()
            case .carrousel:
                self.buildCarrousel()
            }
        }
        .padding(.top, 3)
    }

    private func buildRows() -> some View {
        FormTypeGroupGrid(numberOfColumns: 4, variant: .multi) {
            ForEach(self.filterItems) { item in
                self.buildItem(item: item)
            }
        }
        .padding(.horizontal, 5)
    }

    private func buildCarrousel() -> some View {
        FormTypeGroupCarousel(scrollInset: 3, variant: .multi) {
            ForEach(self.filterItems) { item in
                self.buildItem(item: item)
                    .padding(.horizontal, 2)
            }
        }
    }

    private func groupIdentifier(for item: ImageFilterItem) -> String {
        let isSelected = self.selectedItemIds.contains(item.id)
        let variant: String? = {
            guard item.isEnabled else { return "disabled" }
            return isSelected ? "selected" : nil
        }()
        return StylistIdentifier.buildFullIdentifier(for: "button-filters-avatar", variant: variant)
    }

    private func buildItem(item: ImageFilterItem) -> some View {
        Group {
            switch item.content {
            case .color(let color):
                FormTypeImage(color: color,
                              subtitle: item.title,
                              badge: item.totalItems.map { FilterLabels.filterItemTotalItemsBadge(value: $0) },
                              isSelected: self.selectedItemIds.contains(item.id),
                              onTap: { self.onSelect(item) })
            case .image(let image):
                FormTypeImage(image: image,
                              subtitle: item.title,
                              badge: item.totalItems.map { FilterLabels.filterItemTotalItemsBadge(value: $0) },
                              isSelected: self.selectedItemIds.contains(item.id),
                              onTap: { self.onSelect(item) })
            case .text(let text):
                FormTypeImage(title: text,
                              subtitle: item.title,
                              badge: item.totalItems.map { FilterLabels.filterItemTotalItemsBadge(value: $0) },
                              isSelected: self.selectedItemIds.contains(item.id),
                              onTap: { self.onSelect(item) })
            }
        }
        .padding(5)
        .disabled(!item.isEnabled)
    }
}
