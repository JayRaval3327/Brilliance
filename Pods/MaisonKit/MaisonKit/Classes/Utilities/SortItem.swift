// Copyright © 2021 LVMH. All rights reserved.

import Foundation

/// Represents a sort criteria, with a title (localized) and an ID that will
/// be used to to return to the host app when a sort item is selected.
public struct SortItem {

    /// The sort direction
    public enum Direction {
        /// An ascending sort direction (i.e. from low-value to high-value)
        case ascending
        /// A descending sort direction (i.e. from high-value to low-value)
        case descending
    }

    /// The ID of the sort item, this is the ID that will be returned to the host app when this sort criteria is selected
    public let id: SortID
    /// The title of the sort criteria. This value is displayed to the user and should be localized.
    public let title: String
    /// The subtitle of the sort criteria. This value is displayed to the user and should be localized.
    public let subtitle: String?

    /// Creates a new `SortItem` instance
    /// - Parameters:
    ///   - id: The ID of the sort item, this is the ID that will be returned to the host app when this sort criteria is selected
    ///   - title: The title of the sort criteria. This value is displayed to the user and should be localized.
    ///   - sortDirection: The sort direction to be presented as the subtitle.
    public init(id: SortID, title: String, sortDirection: Direction) {
        self.id = id
        self.title = title
        self.subtitle = sortDirection.title
    }

    /// Creates a new `SortItem` instance
    /// - Parameters:
    ///   - id: The ID of the sort item, this is the ID that will be returned to the host app when this sort criteria is selected
    ///   - title: The title of the sort criteria. This value is displayed to the user and should be localized.
    ///   - subtitle: The subtitle of the sort criteria. This value is displayed to the user and should be localized.
    public init(id: SortID, title: String, subtitle: String? = nil) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
    }
}

/// The ID of a sort criteria
public typealias SortID = String
/// A selected sort criteria
public typealias SelectedSortValue = SortID

private extension SortItem.Direction {
    private enum Labels {
        static let ascending =  MKLocalizedString("sort-item.subtitle.ascending",
                                                  comment: "The ascending sort item subtitle")
        static let descending =  MKLocalizedString("sort-item.subtitle.descending",
                                                   comment: "The descending sort item subtitle")
    }

    var title: String {
        switch self {
        case .ascending:
            return Labels.ascending
        case .descending:
            return Labels.descending
        }
    }
}
