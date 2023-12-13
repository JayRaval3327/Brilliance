// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// The item to use in the nested filter list items. This item can use all the `SelectionListItem` constructors.
public typealias NestedFilterListItem = SelectionListItem

public extension NestedFilterListItem {

    /// Creates a new `NestedFilterListItem`
    /// - Parameters:
    ///   - id: The ID for this filter list item.
    ///   - title: The item title to display.
    ///   - totalItems: The total matched items if the user will choose this filter item. In case of zero this item will be disabled.
    init(id: String, title: String, totalItems: Int) {
        self = SelectionListItem(id: id,
                                 title: title,
                                 subtitle: NumberFormatter.default.string(from: totalItems as NSNumber).map { "(\($0))" },
                                 color: nil,
                                 isEnabled: totalItems > 0)
    }

    /// Creates a new `NestedFilterListItem`
    /// - Parameters:
    ///   - id: The ID for this filter list item.
    ///   - title: The item title to display.
    ///   - color: The item color to display..
    ///   - totalItems: The total matched items if the user will choose this filter item. In case of zero this item will be disabled.
    init(id: String, title: String, color: Color, totalItems: Int) {
        self = SelectionListItem(id: id,
                                 title: title,
                                 subtitle: NumberFormatter.default.string(from: totalItems as NSNumber).map { "(\($0))" },
                                 color: color,
                                 isEnabled: totalItems > 0)
    }

    /// Creates a new `NestedFilterListItem`
    /// - Parameters:
    ///   - id: The ID for this filter list item.
    ///   - title: The item title to display.
    ///   - image: The item image to display.
    ///   - totalItems: The total matched items if the user will choose this filter item. In case of zero this item will be disabled.
    init(id: String, title: String, image: ImageSource, totalItems: Int) {
        self = SelectionListItem(id: id,
                                 title: title,
                                 subtitle: NumberFormatter.default.string(from: totalItems as NSNumber).map { "(\($0))" },
                                 image: image,
                                 isEnabled: totalItems > 0)
    }
}
