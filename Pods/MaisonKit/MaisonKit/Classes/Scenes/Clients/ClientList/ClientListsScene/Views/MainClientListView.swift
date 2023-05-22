// Copyright © 2020 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import Combine

public struct MainClientListView: View {

    @ObservedObject private var viewModel: MainClientListViewModel

    public init(viewModel: MainClientListViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        self.buildMainView()
            .alert(alertContext: self.$viewModel.alertContext)
    }

    @ViewBuilder
    private func buildMainView() -> some View {
        ResultStateViewBuilder(result: self.viewModel.clientLists)
            .setLoadingView {
                self.buildLists(with: ClientListSections.loadingStateDisplayable)
            }
            .buildContent { section in
                self.buildLists(with: section)
            }
    }

    // Builds both sections in the screen: the "carousel" and the "list".
    private func buildLists(with section: ClientListSections) -> some View {
        MKList {
            ForEach(section.allSections.filter { !$0.clientLists.isEmpty }) { section in
                SectionHeaderView(title: section.title) {
                    self.buildActionItems(actions: section.actions)
                }
                .padding(.horizontal)

                section.presenter.makeBody(clientLists: section.clientLists) { listId in
                    self.viewModel.presentMemberListScene(listId: listId, listType: section.listTypeIdentifier)
                }
                .eraseToAnyView()
            }

            PersonalClientListsView(clientLists: section.personal.clientLists,
                                    sectionTitle: section.personal.title,
                                    isEditing: self.$viewModel.isEditingPersonalLists,
                                    didTapCreateClientList: self.viewModel.didTapCreateClientList,
                                    didTapDeleteClientList: self.viewModel.deleteClientListConfirmPopup,
                                    presentMemberListScene: { listId in
                self.viewModel.presentMemberListScene(listId: listId, listType: section.personal.listTypeIdentifier)
            })
        }
    }

    private func buildActionItems(actions: [ClientListSectionAction]) -> some View {
        ForEach(0..<actions.count, id: \.self) { index in
            let action = actions[index]
            TertiaryButton(buttonData: ButtonData(
                label: action.localizedTitle,
                icon: action.imageIdentifier,
                action: { self.viewModel.handleActionType(action: action.type) }
            ))
        }
    }
}
