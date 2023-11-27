// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A dictionary to hold lists of attribute possible values items base on the product attribute ID.
public typealias ProductAttributeItems = [ProductAttributeID: [SelectionListItem]]

/// The product attribute possible value item.
/// To be in use in product details select attribute screen.
@available(*, unavailable, message: "Deprecated in MaisonKit 0.27.0 in favor of SelectionListItem")
public typealias ProductAttributeItem = SelectionListItem
