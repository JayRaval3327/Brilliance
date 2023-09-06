// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// Personal client lists view. Having an option to delete a list and navigate to personal client list members screen.
public struct PersonalClientListsView<EmptyListsView: View>: View {

    private let clientLists: [ClientListDisplayable]
    @Binding private var isEditing: Bool
    private let presentMemberListScene: (String) -> Void
    private let didTapDeleteClientList: ((String) -> Void)?
    private let emptyListsView: () -> EmptyListsView
    /// Creates a new `PersonalClientListsView`
    /// - Parameters:
    ///   - clientLists: The client lists.
    ///   - isEditing: Whether the view is in edit mode or not for deleting client lists.
    ///   - emptyListsView: A view to show when client lists are empty
    ///   - didTapDeleteClientList: Optional. A closure to perform on taping to delete a list.
    ///   - presentMemberListScene: A closure to perform to navigate to member list scene.
    public init(clientLists: [ClientListDisplayable],
                isEditing: Binding<Bool>,
                @ViewBuilder emptyListsView: @escaping () -> EmptyListsView,
                didTapDeleteClientList: ((String) -> Void)? = nil,
                presentMemberListScene: @escaping (String) -> Void) {
        self.clientLists = clientLists
        self._isEditing = isEditing
        self.didTapDeleteClientList = didTapDeleteClientList
        self.presentMemberListScene = presentMemberListScene
        self.emptyListsView = emptyListsView
    }

    public var body: some View {
        if self.clientLists.isEmpty {
            self.emptyListsView()
        } else {
            ForEach(self.clientLists) { personalList in
                self.buildPersonalListRow(for: personalList)
            }
        }
    }

    @ViewBuilder
    private func buildPersonalListRow(for clientList: ClientListDisplayable) -> some View {
        Button(action: {
            self.presentMemberListScene(clientList.id)
        }, label: {
            ListItemView(title: clientList.listInfo.title, subtitle: clientList.listInfo.subtitle)
                .stackWithDeleteButton(if: self.isEditing) {
                    self.didTapDeleteClientList?(clientList.id)
                }
                .contentShape(Rectangle())
        })
        .stackWithAccessory(if: !self.isEditing)
        .buttonStyle(PlainButtonStyle())
        .animation(.spring(), value: self.isEditing) // For animating the edit mode in or out
        .animation(.spring(), value: self.clientLists.count) // For animating deleting a client list
        .styleAsListRow(includeDivider: clientList.id != self.clientLists.last?.id)
    }
}
