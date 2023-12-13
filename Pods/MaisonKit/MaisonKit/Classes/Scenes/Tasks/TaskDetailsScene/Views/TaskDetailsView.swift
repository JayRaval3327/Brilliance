//  Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct TaskDetailsView: View {

    @ObservedObject private var viewModel: TaskDetailsViewModel

    enum Labels {
        static let close = MKLocalizedString("task-details.button.close.title",
                                             comment: "The title of close task button in the task details scene")
        static let complete = MKLocalizedString("task-details.button.complete.title",
                                                comment: "The title of complete task button in the task details scene")
        static let closed = MKLocalizedString("task-details.button.closed.title",
                                              comment: "The title of the disabled button informing that the task is closed")
        static let completed = MKLocalizedString("task-details.button.completed.title",
                                                 comment: "The title of the disabled button informing that the task is completed")
    }

    init(viewModel: TaskDetailsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        GenericForm.FormView(viewModel: self.viewModel)
            .withFloatingActionView {
                VStack {
                    if let task = self.viewModel.taskActionsDisplayable {
                        self.buildActions(taskStatus: task.taskStatus)
                        Info(infoValue: task.bottomMessage)
                    }
                }
            }
            .accessibilityIdentifier("task_details_screen")
    }

    @ViewBuilder
    private func buildActions(taskStatus: TaskStatus) -> some View {
        VStack(alignment: .center, spacing: 10) {
            if taskStatus.isOngoing {
                HStack(spacing: 10) {
                    Button(title: Labels.close,
                           isLoading: self.viewModel.loading == .close,
                           expandHorizontally: true,
                           action: self.viewModel.closeTask)
                    .buttonStyle(.secondary)
                    Button(title: Labels.complete,
                           isLoading: self.viewModel.loading == .complete,
                           expandHorizontally: true,
                           action: self.viewModel.completeTask)
                    .buttonStyle(.primary)
                }
            } else if taskStatus.isArchived {
                Button(title: taskStatus.isCompleted ? Labels.completed : Labels.closed,
                       expandHorizontally: true,
                       action: {})
                .buttonStyle(.primary)
                .disabled(true)
            }
        }.padding(.horizontal)
    }
}

private extension TaskDetailsDisplayable {
    static var loading: TaskDetailsDisplayable {
        TaskDetailsDisplayable(id: UUID().uuidString,
                               date: Date(),
                               categoryIcon: .styledImage(identifier: "icon-cart"),
                               categoryTitle: "Inventory",
                               taskStatus: .ongoing(status: nil),
                               details: "Very long text bVery long text bVery long text bVery long text b",
                               note: "the note of the Task")
    }
}
