// Copyright © 2020 LVMH. All rights reserved.

import SwiftUI

/// A set of information to display when a client list is presented on-screen.
public struct ClientListDisplayable: Identifiable {

    /// The default list -> summary conversion. Displays only the list's title and background.
    public static let defaultSummaryClosure: SummaryClosure = { displayable in
        return SummaryDisplayable(id: displayable.id,
                                  title: displayable.listInfo.title,
                                  subtitle: nil,
                                  tag: nil,
                                  backgroundImage: displayable.listInfo.backgroundImage)
    }

    /// The list's ID; used when we want to edit or otherwise amend the list.
    public let id: ListID
    /// A set of information about this list.
    public let listInfo: ListInfo
    /// The closure to apply to this list to create a summary version of its data.
    public let summaryDisplayable: SummaryClosure
    /// A list of sorting items used to sort the list members.
    public let sortItems: [SortItem]?
    /// The selected sorting value
    public let selectedSortValue: SelectedSortValue?
    /// The mode this list is in. Will be `.classic` if the members list displays no tabs and should show just one list, or `.tabbed` if there are tabs.
    /// This value is set depending on the initializer that is used.
    public var mode: ClientListMode
    /// The selected filters for these members rows data.
    public let selectedFilters: SelectedFilters?
    /// The filters to show on the filters screen for these members.
    public let filters: [FilterData]
    /// Creates a new `ClientListDisplayable` with the given information
    /// - Parameters:
    ///   - id: the list's ID
    ///   - listInfo: a set of information about this list, including its title and subtitle.
    ///   - members: optional. A list of members that are part of this list. Defaults to `nil`.
    ///   - filters: The filters the user can filter by to show.
    ///   - selectedFilters: The selected filters for these members.
    ///   - totalNumberOfClients: optional. The total number of clients in the list.
    ///   If you implement pagination you should populate this value with the total number of clients. Defaults to `nil`.
    ///   - sortItems: optional. A list of sorting items used to sort the list members. Defaults to `nil`.
    ///   - selectedSortValue: optional. The initial selected sorting value. Defaults to `nil`.
    ///   - summaryDisplayable: a closure to apply to this list to create a summary display version of its data.
    ///   Defaults to `ClientListDisplayable.defaultSummaryClosure`
    ///   - currentListCursor: The cursor for the list. Cursors are used to aid in pagination. If the value here is non-nil, the client lists will assume there are more
    ///   pages to be loaded and will return this cursor when requesting the next page. To disable pagination, pass `nil` here. If you have reached the last page, pass `nil` here.
    public init(id: String,
                listInfo: ListInfo,
                members: [ClientMemberDisplayable]? = nil,
                filters: [FilterData] = [],
                selectedFilters: SelectedFilters? = nil,
                totalNumberOfClients: Int? = nil,
                sortItems: [SortItem]? = nil,
                selectedSortValue: SelectedSortValue? = nil,
                summaryDisplayable: @escaping SummaryClosure = ClientListDisplayable.defaultSummaryClosure,
                currentListCursor: String? = nil) {
        self.id = id
        self.listInfo = listInfo
        self.sortItems = sortItems
        self.selectedSortValue = selectedSortValue
        self.summaryDisplayable = summaryDisplayable
        self.mode = .classic(members: members, currentListCursor: currentListCursor, totalNumberOfClients: totalNumberOfClients)
        self.selectedFilters = selectedFilters
        self.filters = filters
    }

    /// Creates a new `ClientListDisplayable` with the given information
    /// - Parameters:
    ///   - id: the list's ID
    ///   - listInfo: a set of information about this list, including its title and subtitle.
    ///   - filters: The filters the user can filter by to show.
    ///   - selectedFilters: The selected filters for these members.
    ///   - tabs: An array of tabs with members that should be displayed on this list.
    ///   - sortItems: optional. A list of sorting items used to sort the list members. Defaults to `nil`.
    ///   - selectedSortValue: optional. The initial selected sorting value. Defaults to `nil`.
    ///   - summaryDisplayable: a closure to apply to this list to create a summary display version of its data.
    ///   Defaults to `ClientListDisplayable.defaultSummaryClosure`
    public init(id: String,
                listInfo: ListInfo,
                filters: [FilterData] = [],
                selectedFilters: SelectedFilters? = nil,
                tabs: [ClientMemberListTab]?,
                sortItems: [SortItem]? = nil,
                selectedSortValue: SelectedSortValue? = nil,
                summaryDisplayable: @escaping SummaryClosure = ClientListDisplayable.defaultSummaryClosure) {
        self.id = id
        self.listInfo = listInfo
        self.sortItems = sortItems
        self.selectedSortValue = selectedSortValue
        self.summaryDisplayable = summaryDisplayable
        self.selectedFilters = selectedFilters
        self.filters = filters
        self.mode = .tabbed(tabs: tabs)
    }

    /// The `ClientListDisplayable`'s information for controling display on-screen.
    public struct ListInfo {
        /// The list's title
        public let title: String
        /// The list's subtitle. If exists, will be shown in the main client lists page (in the personal lists section).
        public let subtitle: String?
        /// The subtitle of this list, to be used in the main client lists page.
        public let header: String?
        /// The list's variant for styling
        public let variant: String?
        /// The list's tag
        @available(*, deprecated, message: "Deprecated in MaisonKit 0.27.0")
        public let tag: String?
        /// Whether the list is editable or not
        public let isEditable: Bool
        /// A context to determine if the client list is dynamic or static
        public let context: ClientListFormContext
        /// An image to show as the background in the navigation bar
        public let backgroundImage: ImageSource?
        /// Creates a new `ListInfo` with the given properties of a list
        /// - Parameter title: The title of this list.
        /// - Parameter header: The lists's header. If exists, will be shown in the expandable view of the list members page.
        /// - Parameter subtitle: The subtitle of this list, to be used in the main client lists page.
        /// - Parameter backgroundImage: optional. If the background should be an image pass in an image source here.
        ///     If this is `nil` the background will be a the color of the theme.
        /// - Parameter context: the context of the client list (Dynamic or Static)
        /// - Parameter tag: optional. The tag to display on this list.
        /// - Parameter isEditable: whether the list is editable or not. Defaults to `false`.
        @available(*, deprecated, message: "Deprecated in MaisonKit 0.27.0 in favor of init(title:subtitle:backgroundImage:variant:isEditable)")
        public init(title: String,
                    header: String?,
                    subtitle: String?,
                    backgroundImage: ImageSource?,
                    context: ClientListFormContext = .static,
                    tag: String?,
                    isEditable: Bool = false) {
            self.title = title
            self.subtitle = subtitle
            self.header = header
            self.isEditable = isEditable
            self.variant = isEditable ? "mylist" : "featured"
            self.tag = tag
            self.context = context
            self.backgroundImage = backgroundImage
        }

        /// Creates a new `ListInfo` with the given properties of a list
        /// - Parameter title: The title of this list.
        /// - Parameter header: The lists's header. If exists, will be shown in the expandable view of the list members page.
        /// - Parameter subtitle: The subtitle of this list, to be used in the main client lists page.
        /// - Parameter backgroundImage: optional. If the background should be an image pass in an image source here.
        ///     If this is `nil` the background will be a the color of the theme.
        /// - Parameter context: the context of the client list (Dynamic or Static)
        /// - Parameter variant: optional. The variant of this list, used to determine the style of the members navigation view.
        /// - Parameter isEditable: whether the list is editable or not. Defaults to `false`.
        public init(title: String,
                    header: String?,
                    subtitle: String?,
                    backgroundImage: ImageSource?,
                    context: ClientListFormContext = .static,
                    variant: String?,
                    isEditable: Bool = false) {
            self.title = title
            self.subtitle = subtitle
            self.header = header
            self.isEditable = isEditable
            self.variant = variant
            self.tag = nil
            self.context = context
            self.backgroundImage = backgroundImage
        }
    }
}
