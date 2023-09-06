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
    ///   - content: The content that defines whether we will show an image or color in this filter list item.
    ///   - totalItems: The total matched items if the user will choose this filter item. In case of zero this item will be disabled.
    @available(*, deprecated, message: """
                Deprecated on version 0.27.0. has been deprecated in favor
                of init(id:title:totalItems:), or init(id:title:color:totalItems:), or init(id:title:image:totalItems:)
                """)
    init(id: String, title: String, content: Content? = nil, totalItems: Int) {
        self = SelectionListItem(id: id,
                                 title: title,
                                 subtitle: NumberFormatter.default.string(from: totalItems as NSNumber).map { "(\($0))" },
                                 content: content,
                                 isEnabled: totalItems > 0)
    }

    init(id: String, title: String, totalItems: Int) {
        self = SelectionListItem(id: id,
                                 title: title,
                                 subtitle: NumberFormatter.default.string(from: totalItems as NSNumber).map { "(\($0))" },
                                 color: nil,
                                 isEnabled: totalItems > 0)
    }

    init(id: String, title: String, color: Color, totalItems: Int) {
        self = SelectionListItem(id: id,
                                 title: title,
                                 subtitle: NumberFormatter.default.string(from: totalItems as NSNumber).map { "(\($0))" },
                                 color: color,
                                 isEnabled: totalItems > 0)
    }

    init(id: String, title: String, image: ImageSource, totalItems: Int) {
        self = SelectionListItem(id: id,
                                 title: title,
                                 subtitle: NumberFormatter.default.string(from: totalItems as NSNumber).map { "(\($0))" },
                                 image: image,
                                 isEnabled: totalItems > 0)
    }
}
