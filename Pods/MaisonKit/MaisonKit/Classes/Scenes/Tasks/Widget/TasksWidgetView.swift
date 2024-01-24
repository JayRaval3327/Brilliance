// Copyright © 2023 LVMH. All rights reserved.

import MaisonKitUI
import SwiftUI

struct TasksWidgetView: View {
    private let dataHandler: WidgetDataHandler<TasksWidget>
    private let onViewAllTapped: () -> Void
    private let onItemTapped: (TaskItemData.ID) -> Void
    @State private var result: ResultState<TasksWidget, ErrorDisplayable> = .waiting
    @State private var shouldUpdate = true
    @Environment(\.isLoading) private var isRefreshing

    init(dataHandler: WidgetDataHandler<TasksWidget>,
         onViewAllTapped: @escaping () -> Void,
         onItemTapped: @escaping (TaskItemData.ID) -> Void) {
        self.onViewAllTapped = onViewAllTapped
        self.onItemTapped = onItemTapped
        self.dataHandler = dataHandler
    }

    private enum Labels {
        static let viewAllButtonTitle = MKLocalizedString("widgets.task.see-all.title",
                                                          comment: "The text for the see all button title in task widget")
        static let retryButtonText = MKLocalizedString("widgets.task.buttons.retry.text",
                                                       comment: "The retry button text for appointment widget")
        static let emptyTaskContentTitle = MKLocalizedString("widgets.task.empty-content.title",
                                                             comment: "The text to show in the widget when there are no tasks in the task widget")
    }

    var body: some View {
        ResultStateViewBuilder(result: self.result)
            .setLoadingView {
                self.buildContent(title: "Loading...", subtitle: "subtitle", tasks: .loading)
            }
            .setErroredAction(
                ButtonData(label: Labels.retryButtonText, action: self.retry)
            )
            .buildContent { widget in
                self.buildContent(title: widget.title, subtitle: widget.subtitle, tasks: widget.tasks)
            }
            .task(id: self.shouldUpdate) {
                guard self.shouldUpdate else { return }
                self.fetchTasksItems()
            }.onChange(of: self.isRefreshing) { isRefreshing in
                self.shouldUpdate = isRefreshing
            }.padding()
    }

    private func fetchTasksItems() {
        self.result = .loading(nil)
        self.dataHandler.fetchData(completion: { self.result = $0 })
        self.shouldUpdate = false
    }

    private var viewAllButton: some View {
        Button(action: self.onViewAllTapped) {
            Text.title(Labels.viewAllButtonTitle)
        }.buttonStyle(.tertiary)
        .frame(maxWidth: .infinity, alignment: .trailing)
    }

    private func retry() {
         self.shouldUpdate = true
    }

    private func buildContent(title: String, subtitle: String?, tasks: [TaskItemData]) -> some View {
        VStack {
            Widget {
                WidgetHeading(title: title, subtitle: subtitle) {
                    self.viewAllButton
                }
            } content: {
                VStack {
                    if tasks.isEmpty {
                        MessageView.widgetEmpty(image: .styledImage(identifier: "icon-task"),
                                                title: Labels.emptyTaskContentTitle)
                    } else {
                        TaskItemContainer(taskItems: tasks, onItemTapped: self.onItemTapped)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

extension Array where Element == TaskItemData {
    static var loading: Self {
        return [
            TaskItemData(id: "loading",
                         leadingIcon: .system(name: "star"),
                         title: "loading",
                         dateInfo: InfoData(value: "value"),
                         clientInfo: InfoData(label: "client", value: "value"))
        ]
    }
}
