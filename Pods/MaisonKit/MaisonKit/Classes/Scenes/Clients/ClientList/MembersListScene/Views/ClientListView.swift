// Copyright © 2020 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

public struct ClientListView: View {

    enum Labels {
        static let sortTitle = MKLocalizedString("client-list.toolbar.sort.title",
                                                 comment: "The text to show for the sort button in client lists")
        static let filtersTitle = MKLocalizedString("client-list.toolbar.filters.title",
                                                    comment: "The text to show for the filter button in client lists")
        static let clientCount = MKLocalizedString("client-list.toolbar.matched-clients.title",
                                                   comment: "The text to show in the client list with the number of clients matching the criteria")
        static let moreButtonTitle = MKLocalizedString("client-lists.info.more-button.title",
                                                       comment: "Title of the 'More' button in client list info section")
    }

    private var members: ResultState<[ClientMemberDisplayable], Error>

    private let isEditable: Bool
    private let emptyMembersViewModel: AuxiliaryViewModel
    private let headerText: String?
    private let headerView: (any View)?
    private let totalNumberOfMembers: Int?
    private let filterBadge: String?

    private let onDelete: (IndexSet) -> Void
    private let onSortButtonTapped: (() -> Void)?
    private let onFilterButtonTapped: (() -> Void)?
    private let onSelect: ((ClientMemberDisplayable) -> Void)?
    private let onQuickActionTapped: ((ActionType) -> Void)?
    private let onEndReached: (() -> Void)?

    /// Initializes the client list view
    /// - Parameters:
    ///   - members: a `ResultState` of the array of members in this list
    ///   - totalNumberOfMembers: the total number of members in this list
    ///   - isEditable: whether this list is editable or not
    ///   - emptyMembersViewModel: a view model used for displaying the contents of an empty list
    ///   - headerText: the text to show on the header of the list
    ///   - filterBadge: the badge text to appear next to the filter button icon.
    ///   - headerView: A view to display above the list. This is usually used to show a utility view like a tab switcher.
    ///   - onSortButtonTapped: an action to execute when the sort button is tapped.
    ///   - onFilterButtonTapped: a closure to invoke when the filter button has been tapped.
    ///   - onDelete: an action to execute when a list row is asked to be deleted
    ///   - onSelect: an action to execute when a list row is selected. This will usually present the Client360 scene.
    ///   - onQuickActionTapped: Optional. A closure that takes an `ActionType` that represents a quick action selected from a context menu.
    ///   - onEndReached: Optional. A closure to invoke when the end of the client lists is reached.
    public init(members: ResultState<[ClientMemberDisplayable], Error>,
                totalNumberOfMembers: Int? = nil,
                isEditable: Bool,
                emptyMembersViewModel: AuxiliaryViewModel,
                headerText: String? = nil,
                filterBadge: String? = nil,
                headerView: (() -> (any View))? = nil,
                onSortButtonTapped: (() -> Void)?,
                onFilterButtonTapped: (() -> Void)?,
                onDelete: @escaping (IndexSet) -> Void,
                onSelect: ((ClientMemberDisplayable) -> Void)?,
                onQuickActionTapped: ((ActionType) -> Void)?,
                onEndReached: (() -> Void)? = nil) {
        self.members = members
        self.totalNumberOfMembers = totalNumberOfMembers
        self.isEditable = isEditable
        self.emptyMembersViewModel = emptyMembersViewModel
        self.headerText = headerText
        self.filterBadge = filterBadge
        self.onSortButtonTapped = onSortButtonTapped
        self.onFilterButtonTapped = onFilterButtonTapped
        self.onDelete = onDelete
        self.onSelect = onSelect
        self.onQuickActionTapped = onQuickActionTapped
        self.onEndReached = onEndReached
        self.headerView = headerView?()
    }

    /// The main body of the client list view. Displays the suitable data depending on the load status.
    /// When it appears it asks the viewmodel to fetch its clients.
    public var body: some View {
        ResultStateViewBuilder(result: self.members)
            .setLoadingView {
                self.buildMainView(members: ClientMemberDisplayable.loadingStateDisplayable)
            }
            .setEmptyView {
                VStack {
                    if let headerText {
                        Expandable(text: headerText, expandButtonTitle: Labels.moreButtonTitle)
                            .padding(.horizontal)
                    }
                    if let headerView {
                        headerView.eraseToAnyView()
                    }
                    self.buildHeader(memberCount: 0)
                        .addStyledRowDivider()
                    AuxiliaryView(viewModel: self.emptyMembersViewModel)
                }
            }.buildContent { members in
                return self.buildMainView(members: members)
            }
    }

    @ViewBuilder
    private func buildMainView(members: [ClientMemberDisplayable]) -> some View {
        MKList {
            if let headerText {
                Section {
                    Expandable(text: headerText, expandButtonTitle: Labels.moreButtonTitle)
                        .padding(.horizontal)
                }
            }
            Section {
                self.buildAllCells(members: members)
                    .onEndReached(self.onEndReached)
            } header: {
                VStack(spacing: 0) {
                    if let headerView {
                        headerView.eraseToAnyView()
                    }
                    self.buildHeader(memberCount: self.totalNumberOfMembers ?? members.count)
                        .addStyledRowDivider()
                }
            }
        }
    }

    @ViewBuilder
    private func buildAllCells(members: [ClientMemberDisplayable]) -> some View {
        ForEach(Array(zip(members.indices, members)), id: \.1.listMemberId) { index, member in
            self.buildCell(member: member, index: index)
        }
        .onDelete(perform: self.isEditable ? self.onDelete : nil)
    }

    @ViewBuilder
    private func buildCell(member: ClientMemberDisplayable, index: Int) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "client-row", variant: self.isEditable ? "swipe-left" : nil)) {
            Button(action: {
                self.onSelect?(member)
            }, label: {
                member.cellProvider.cellCreation().eraseToAnyView()
            })
            .buttonStyle(NoAnimationButtonStyle(if: false))
            .addStyledRowDivider()
            .padding(.horizontal)
            .style("background")
            .addSwipeToDelete(if: self.isEditable) {
                self.onDelete(IndexSet(integer: index))
            }
            .contextMenu(actions: member.cellProvider.quickActions) { actionType in
                self.onQuickActionTapped?(actionType)
            }
        }
    }

    @ViewBuilder
    private func buildHeader(memberCount: Int) -> some View {
        SearchToolbar(title: String(format: Labels.clientCount, memberCount),
                      content: {
            if let sortButtonTapped = self.onSortButtonTapped {
                ToolbarButton(title: Labels.sortTitle,
                              icon: .styledImage(identifier: "icon-sort"),
                              onTap: sortButtonTapped)
            }
            if let onFilterButtonTapped {
                ToolbarButton(title: Labels.filtersTitle,
                              icon: .styledImage(identifier: "icon-filters"),
                              badge: self.filterBadge,
                              onTap: onFilterButtonTapped)
            }
        }).clipped()
    }
}
