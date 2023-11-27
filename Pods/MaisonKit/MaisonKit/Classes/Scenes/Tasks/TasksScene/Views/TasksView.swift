//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct TasksView: View {

    private enum Labels {
        static let emptyTitle = MKLocalizedString("tasks.empty.title",
                                                  comment: "The title for the empty view in the tasks scene")
        static let emptySubtitle = MKLocalizedString("tasks.empty.subtitle",
                                                     comment: "TThe subtitle for the empty view in the tasks scene")
    }

    @ObservedObject private var viewModel: TasksViewModel

    private let topScrollPoint = "topScrollPoint"

    init(viewModel: TasksViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        VStack(spacing: 0) {
            TabSwitch(selectedTabID: self.$viewModel.selectedTabID, tabs: self.viewModel.tabs)
                .padding(.top)
                .padding(.horizontal)
            ResultStateViewBuilder(result: self.viewModel.selectedTabTasks)
                .setLoadingView {
                    self.buildSections(sections: [TasksSection(id: "", title: nil, tasks: TaskRowDisplayable.loadingItems)])
                }.setEmptyView {
                    AuxiliaryView(viewModel: AuxiliaryViewModel.emptyDataModel(
                        title: Labels.emptyTitle,
                        subtitle: Labels.emptySubtitle,
                        buttonData: ButtonData(label: GeneralErrorLabel.retryButtonTitle,
                                               icon: "icon-retry",
                                               action: self.viewModel.fetchTasks)
                    ))
                }.setErroredAction(ButtonData(label: GeneralErrorLabel.retryButtonTitle,
                                              icon: "icon-retry",
                                              action: self.viewModel.fetchTasks))
                .buildContent(self.buildSections)
        }
    }

    private func buildSections(sections: [TasksSection]) -> some View {
        ScrollViewReader { scrollProxy in
            ScrollView {
                Spacer().frame(height: 1)
                    .id(self.topScrollPoint)
                LazyVStack(spacing: 8) {
                    ForEach(sections) { section in
                        LazyVStack(spacing: 16) {
                            if let sectionTitle = section.title {
                                Heading(title: sectionTitle)
                            } else {
                                Spacer(minLength: 1)
                            }
                            ForEach(section.tasks) { task in
                                Button {
                                    self.viewModel.presentTaskDetails(taskID: task.id)
                                } label: {
                                    task.cellCreation().eraseToAnyView()
                                }
                            }
                        }
                        .accessibilityIdentifier(section.title.map { "\($0)_section" } ?? "no_section")
                    }
                    .onEndReached(self.viewModel.didReachEndOfList)
                }
                .padding(.horizontal)
                .padding(.bottom)
                .accessibilityIdentifier("tasks_list_\(self.viewModel.selectedTabID)")
                .onChange(of: self.viewModel.selectedTabID) { _ in
                    scrollProxy.scrollTo(self.topScrollPoint)
                }
            }
        }
        .refreshable {
            await self.viewModel.refreshData()
        }
    }
}

private extension TaskRowDisplayable {
    static var loadingItems: [TaskRowDisplayable] {
        (0...20).map {
            TaskRowDisplayable(id: "\($0)",
                               date: Date(),
                               categoryIcon: .styledImage(identifier: "icon-birthday"),
                               categoryTitle: "Task title",
                               taskStatus: .ongoing(status: nil),
                               client: "client clientName")
        }
    }
}
