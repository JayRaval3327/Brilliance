// Copyright © 2020 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import Combine
import MaisonKitUI

public struct MainClientListView: View {

    @ObservedObject private var viewModel: MainClientListViewModel
    @State private var isMenuOpen: Bool = false

    public init(viewModel: MainClientListViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        self.buildMainView()
            .alert(alertContext: self.$viewModel.alertContext)
            .disableTap(if: self.$isMenuOpen)
    }

    @ViewBuilder
    private func buildMainView() -> some View {
        ResultStateViewBuilder(result: self.viewModel.clientLists)
            .setLoadingView { sections in
                self.buildLists(with: sections ?? .loadingStateDisplayable)
            }
            .buildContent { section in
                self.buildLists(with: section)
            }
    }

    private func getFilteredSections(for section: ClientListSections) -> [ClientListSectionPresentable] {
        return section.allSections
            .compactMap { section -> ClientListSectionPresentable? in
                if section.clientListSectionDisplayable.clientLists.isEmpty && section.clientListSectionDisplayable.actions.isEmpty {
                    return nil
                }
                return section
            }
    }

    // Builds both sections in the screen: the "carousel" and the "list".
    private func buildLists(with sections: ClientListSections) -> some View {
        MKList {
            ForEach(self.getFilteredSections(for: sections), id: \.clientListSectionDisplayable.id) { section in
                SectionHeaderView(title: section.clientListSectionDisplayable.title) {
                    self.buildActionItems(actions: section.clientListSectionDisplayable.actions)
                }
                .padding(.horizontal)

                section.builder.makeBody(clientLists: section.clientListSectionDisplayable.clientLists) { listId in
                    self.viewModel.presentMemberListScene(listId: listId,
                                                          sectionID: section.clientListSectionDisplayable.id,
                                                          listType: section.clientListSectionDisplayable.listTypeIdentifier)
                }
                .eraseToAnyView()
            }

            PersonalClientListsView(clientLists: sections.personal.clientLists,
                                    sectionTitle: sections.personal.title,
                                    isEditing: self.$viewModel.isEditingPersonalLists,
                                    didTapCreateClientList: self.viewModel.didTapCreateClientList,
                                    didTapDeleteClientList: self.viewModel.deleteClientListConfirmPopup,
                                    presentMemberListScene: { listId in
                self.viewModel.presentMemberListScene(listId: listId, sectionID: nil, listType: sections.personal.listTypeIdentifier)
            })
        }
    }

    private func buildActionItems(actions: [ClientListSectionAction]) -> some View {
        ForEach(0..<actions.count, id: \.self) { index in
            let actionType = actions[index]
            switch actionType {
            case .action(let action):
                TertiaryButton(buttonData: ButtonData(
                    label: action.localizedTitle,
                    icon: action.imageIdentifier,
                    action: { self.viewModel.handleActionType(action: action.type) }
                ))
            case .menuActions(let localizedTitle, let imageIdentifier, let actions):
                MenuActions(actions: actions,
                            performActionType: self.viewModel.handleActionType,
                            label: TertiaryButton(buttonData: ButtonData(
                                label: localizedTitle,
                                icon: imageIdentifier,
                                action: { }
                            )),
                            isMenuOpen: self.$isMenuOpen)
            }
        }
    }
}
