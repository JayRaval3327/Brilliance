// Copyright © 2020 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import Combine
import MaisonKitUI

public struct MainClientListView: View {

    private enum Labels {
        static let editingTitle = MKLocalizedString("button.edit.done.title", comment: "Title for done state in the edit button")
        static let doneTitle = MKLocalizedString("button.edit.edit.title", comment: "Title for edit state in the edit button")
        static let clientListEmptyTitle = MKLocalizedString("client-lists.empty.title",
                                                            comment: "Empty view title when there are no lists")
        static let clientListEmptySubtitle = MKLocalizedString("client-lists.empty.subtitle",
                                                               comment: "Empty view subtitle when there are no lists")
        static let clientListEmptyButtonTitle = MKLocalizedString("client-lists.empty.button.title",
                                                                  comment: "Empty view button title when there are no lists")
    }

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

    private var personalListsEditAction: ClientListSectionAction {
        return .action(ContextualAction(localizedTitle: self.viewModel.isEditingPersonalLists ? Labels.editingTitle : Labels.doneTitle,
                                        imageIdentifier: self.viewModel.isEditingPersonalLists ? "icon-done" : "icon-edit",
                                        isEnabled: true,
                                        action: {
            self.viewModel.isEditingPersonalLists.toggle()
        }))
    }

    private func getPersonalListsActions(for personal: ClientListSectionDisplayable) -> [ClientListSectionAction] {
        guard !personal.clientLists.isEmpty else { return [] }
        let defaultActions: [ClientListSectionAction] = [.createStaticListsAction()]
        let actions = personal.actions.isEmpty ? defaultActions : personal.actions
        return [self.personalListsEditAction] + actions
    }

    private func getActionsForEmptyState(personal: ClientListSectionDisplayable) -> [ClientListSectionAction] {
        guard personal.actions.isEmpty else { return personal.actions }
        return [.createStaticListsAction(title: Labels.clientListEmptyButtonTitle)]
    }

    // Builds both sections in the screen: the "carousel" and the "list".
    @ViewBuilder
    private func buildLists(with sections: ClientListSections) -> some View {
        MKList {
            ForEach(self.getFilteredSections(for: sections), id: \.clientListSectionDisplayable.id) { section in
                Heading(title: section.clientListSectionDisplayable.title,
                        showDivider: false,
                        accessory: {
                    self.buildActionItems(actions: section.clientListSectionDisplayable.actions)
                })
                .padding(.horizontal)

                section.builder.makeBody(clientLists: section.clientListSectionDisplayable.clientLists) { listId in
                    self.viewModel.presentMemberListScene(listId: listId,
                                                          sectionID: section.clientListSectionDisplayable.id,
                                                          listType: section.clientListSectionDisplayable.listTypeIdentifier)
                }
                .eraseToAnyView()
            }
            Heading(title: sections.personal.title, accessory: {
                self.buildActionItems(actions: self.getPersonalListsActions(for: sections.personal))
            })
            .padding(.horizontal)
            PersonalClientListsView(clientLists: sections.personal.clientLists,
                                    isEditing: self.$viewModel.isEditingPersonalLists,
                                    emptyListsView: { self.buildEmptyPersonalListsView(personal: sections.personal) },
                                    didTapDeleteClientList: self.viewModel.deleteClientListConfirmPopup,
                                    presentMemberListScene: { listId in
                self.viewModel.presentMemberListScene(listId: listId, sectionID: nil, listType: sections.personal.listTypeIdentifier)
            })
        }
    }

    @ViewBuilder
    private func buildEmptyPersonalListsView(personal: ClientListSectionDisplayable) -> some View {
        AuxiliaryView(viewModel: AuxiliaryViewModel.emptyDataModel(
            title: Labels.clientListEmptyTitle,
            subtitle: Labels.clientListEmptySubtitle))
        VStack {
            self.buildActionItems(actions: self.getActionsForEmptyState(personal: personal))
                .buttonStyle(.tertiary)
        }.frame(maxWidth: .infinity)
    }

    @ViewBuilder
    private func buildActionItems(actions: [ClientListSectionAction]) -> some View {
        ForEach(0..<actions.count, id: \.self) { index in
            let actionType = actions[index]
            switch actionType {
            case .action(let action):
                self.buildButton(title: action.localizedTitle,
                                 image: action.imageIdentifier,
                                 action: { self.viewModel.handleActionType(action: action.type) })
            case .menuActions(let localizedTitle, let imageIdentifier, let actions):
                MenuActions(actions: actions,
                            performActionType: self.viewModel.handleActionType,
                            label: self.buildButton(title: localizedTitle,
                                                    image: imageIdentifier,
                                                    action: { }),
                            isMenuOpen: self.$isMenuOpen)
            }
        }
    }

    @ViewBuilder
    private func buildButton(title: String, image: StylistIdentifier?, action: @escaping () -> Void) -> some View {
        if let image {
            Button(title: title,
                   icon: { MaisonKitImage(source: .styledImage(identifier: image)).frame(width: 12, height: 12) },
                   action: action)
        } else {
            Button(title: title,
                   action: action)
        }
    }
}
